// sc_synth_engine.js (v5 — Live Ring Buffer + 4-Slot Capture Pool + gen~ Binaural HRTF + Per-Zone Octave/Scale)
// Max 9 [v8] Engine for SpatialCascades (Synth Mode)
//
// Zones sliced from ONE transient sample in [buffer~ sc_sample]:
//   - DROP    : First part of the transient (0% -> dropEndPct, forward, sharp impact)
//   - COLLECT : Just after the transient (dropEndPct -> collectEndPct, forward, sharp attack)
//   - SWELL   : Reverse from the end of the sample (100% -> swellFloorPct, negative rate)
//
// Outlets:
//   0: jit.gl.mesh messages ("vertex_matrix ...", "color_matrix ...")
//   1: particle matrices    ("pos/scale/col jit_matrix ...")
//   2: node matrices        ("pos/scale/col jit_matrix ...")
//   3: jit.gl.sketch cmds   (topology graph edges)
//   4: DROP mc.groove~      ("rate setvalue ...", "trig setvalue ...", "amp setvalue ...", "dbap ...")
//   5: COLLECT mc.groove~   ("rate setvalue ...", "trig setvalue ...", "amp setvalue ...", "dbap ...")
//   6: SWELL mc.groove~     ("rate setvalue ...", "trig setvalue ...", "loop_min ...", "loop_max ...", "amp ...", "lpf ...")
//   7: MIDI out             ("note <ch> <pitch> <vel> <dur>", "cc <ch> 11 <val>")
//   8: UI telemetry         ("meters <12 floats>", "status set <string>", "zones set <string>")
//   9: Binaural gen~ params ("az0..11 <rad>", "el0..11 <rad>", "lfe0..11 <0|1>")

autowatch = 1;
inlets = 1;
outlets = 10;

const MAX_SPEAKERS = 12;
const MAX_PARTICLES = 64;
const NUM_VOICES = 16;
const MAX_NODES_VIS = 20;
const MESH_RES = 21;

// ==============================================================================
// SCALES (Semitone intervals relative to sample's native root + rootTranspose)
// ==============================================================================
const SCALES = [
    { name: "Pent Minor",  intervals: [0, 3, 5, 7, 10] },
    { name: "Pent Major",  intervals: [0, 2, 4, 7, 9] },
    { name: "Nat Minor",   intervals: [0, 2, 3, 5, 7, 8, 10] },
    { name: "Major",       intervals: [0, 2, 4, 5, 7, 9, 11] },
    { name: "Dorian",      intervals: [0, 2, 3, 5, 7, 9, 10] },
    { name: "Lydian",      intervals: [0, 2, 4, 6, 7, 9, 11] },
    { name: "Phrygian",    intervals: [0, 1, 3, 5, 7, 8, 10] },
    { name: "Whole Tone",  intervals: [0, 2, 4, 6, 8, 10] },
    { name: "Chromatic",   intervals: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] },
    { name: "Fifths/Oct",  intervals: [0, 7] },
    { name: "Unison",      intervals: [0] }
];

// ==============================================================================
// JITTER MATRICES
// ==============================================================================
const matMeshPos = new JitterMatrix(3, "float32", MESH_RES, MESH_RES);
matMeshPos.name = "sc_mesh_pos";
const matMeshCol = new JitterMatrix(4, "float32", MESH_RES, MESH_RES);
matMeshCol.name = "sc_mesh_col";

const matPartPos = new JitterMatrix(3, "float32", MAX_PARTICLES, 1);
matPartPos.name = "sc_part_pos";
const matPartScale = new JitterMatrix(3, "float32", MAX_PARTICLES, 1);
matPartScale.name = "sc_part_scale";
const matPartCol = new JitterMatrix(4, "float32", MAX_PARTICLES, 1);
matPartCol.name = "sc_part_col";

const matNodePos = new JitterMatrix(3, "float32", MAX_NODES_VIS, 1);
matNodePos.name = "sc_node_pos";
const matNodeScale = new JitterMatrix(3, "float32", MAX_NODES_VIS, 1);
matNodeScale.name = "sc_node_scale";
const matNodeCol = new JitterMatrix(4, "float32", MAX_NODES_VIS, 1);
matNodeCol.name = "sc_node_col";

const arrMeshPos = new Float32Array(MESH_RES * MESH_RES * 3);
const arrMeshCol = new Float32Array(MESH_RES * MESH_RES * 4);
const arrPartPos = new Float32Array(MAX_PARTICLES * 3);
const arrPartScale = new Float32Array(MAX_PARTICLES * 3);
const arrPartCol = new Float32Array(MAX_PARTICLES * 4);
const arrNodePos = new Float32Array(MAX_NODES_VIS * 3);
const arrNodeScale = new Float32Array(MAX_NODES_VIS * 3);
const arrNodeCol = new Float32Array(MAX_NODES_VIS * 4);

// ==============================================================================
// SPEAKER FORMATS (Exact 7.1.4 Studio / Logic Channel Order + 7.4.1 / 7.1 / 5.1 / 2.0)
// ==============================================================================
const FORMAT_LIST = [
    {
        name: "7.1.4 Atmos",
        speakers: [
            { id: "L",   x: -0.60, y: -0.78, z: 0.00, layer: "ear" },
            { id: "R",   x:  0.60, y: -0.78, z: 0.00, layer: "ear" },
            { id: "C",   x:  0.00, y: -0.90, z: 0.00, layer: "ear" },
            { id: "LFE", x:  0.25, y: -0.85, z: 0.00, layer: "sub" },
            { id: "Ls",  x: -0.92, y:  0.00, z: 0.00, layer: "ear" },
            { id: "Rs",  x:  0.92, y:  0.00, z: 0.00, layer: "ear" },
            { id: "Ltf", x: -0.42, y: -0.42, z: 0.48, layer: "top" },
            { id: "Rtf", x:  0.42, y: -0.42, z: 0.48, layer: "top" },
            { id: "Ltr", x: -0.42, y:  0.42, z: 0.48, layer: "top" },
            { id: "Rtr", x:  0.42, y:  0.42, z: 0.48, layer: "top" },
            { id: "Lrs", x: -0.58, y:  0.82, z: 0.00, layer: "ear" },
            { id: "Rrs", x:  0.58, y:  0.82, z: 0.00, layer: "ear" }
        ]
    },
    {
        name: "7.4.1 Custom",
        speakers: [
            { id: "C",   x:  0.00, y: -0.90, z: 0.00, layer: "ear" },
            { id: "FL",  x: -0.60, y: -0.78, z: 0.00, layer: "ear" },
            { id: "FR",  x:  0.60, y: -0.78, z: 0.00, layer: "ear" },
            { id: "SL",  x: -0.92, y:  0.00, z: 0.00, layer: "ear" },
            { id: "SR",  x:  0.92, y:  0.00, z: 0.00, layer: "ear" },
            { id: "RL",  x: -0.58, y:  0.82, z: 0.00, layer: "ear" },
            { id: "RR",  x:  0.58, y:  0.82, z: 0.00, layer: "ear" },
            { id: "TFL", x: -0.45, y: -0.45, z: 0.50, layer: "top" },
            { id: "TFR", x:  0.45, y: -0.45, z: 0.50, layer: "top" },
            { id: "TRL", x: -0.45, y:  0.45, z: 0.50, layer: "top" },
            { id: "TRR", x:  0.45, y:  0.45, z: 0.50, layer: "top" },
            { id: "SUB", x:  0.25, y: -0.85, z: 0.00, layer: "sub" }
        ]
    },
    {
        name: "7.1 Surround",
        speakers: [
            { id: "L",   x: -0.62, y: -0.78, z: 0.0, layer: "ear" },
            { id: "R",   x:  0.62, y: -0.78, z: 0.0, layer: "ear" },
            { id: "C",   x:  0.00, y: -0.90, z: 0.0, layer: "ear" },
            { id: "LFE", x:  0.26, y: -0.84, z: 0.0, layer: "sub" },
            { id: "SL",  x: -0.92, y:  0.00, z: 0.0, layer: "ear" },
            { id: "SR",  x:  0.92, y:  0.00, z: 0.0, layer: "ear" },
            { id: "RL",  x: -0.58, y:  0.82, z: 0.0, layer: "ear" },
            { id: "RR",  x:  0.58, y:  0.82, z: 0.0, layer: "ear" }
        ]
    },
    {
        name: "5.1 Surround",
        speakers: [
            { id: "L",   x: -0.68, y: -0.74, z: 0.0, layer: "ear" },
            { id: "R",   x:  0.68, y: -0.74, z: 0.0, layer: "ear" },
            { id: "C",   x:  0.00, y: -0.90, z: 0.0, layer: "ear" },
            { id: "LFE", x:  0.26, y: -0.84, z: 0.0, layer: "sub" },
            { id: "Ls",  x: -0.86, y:  0.58, z: 0.0, layer: "ear" },
            { id: "Rs",  x:  0.86, y:  0.58, z: 0.0, layer: "ear" }
        ]
    },
    {
        name: "Stereo (2.0)",
        speakers: [
            { id: "L", x: -0.82, y: -0.55, z: 0.0, layer: "ear" },
            { id: "R", x:  0.82, y: -0.55, z: 0.0, layer: "ear" }
        ]
    }
];

const SPECTRUM_STOPS = [
    { t: 0.00, r: 0.118, g: 0.227, b: 0.541 },
    { t: 0.18, r: 0.145, g: 0.388, b: 0.922 },
    { t: 0.35, r: 0.024, g: 0.714, b: 0.831 },
    { t: 0.52, r: 0.133, g: 0.773, b: 0.369 },
    { t: 0.68, r: 0.980, g: 0.800, b: 0.082 },
    { t: 0.84, r: 0.976, g: 0.451, b: 0.086 },
    { t: 1.00, r: 0.863, g: 0.149, b: 0.149 }
];

function sampleSpectrum(norm) {
    const x = Math.max(0.0, Math.min(1.0, norm));
    for (let i = 0; i < SPECTRUM_STOPS.length - 1; i++) {
        const a = SPECTRUM_STOPS[i], b = SPECTRUM_STOPS[i + 1];
        if (x >= a.t && x <= b.t) {
            const f = (x - a.t) / (b.t - a.t);
            return [a.r + (b.r - a.r) * f, a.g + (b.g - a.g) * f, a.b + (b.b - a.b) * f];
        }
    }
    return [0.863, 0.149, 0.149];
}

// ==============================================================================
// SIMULATION, SAMPLE ZONE & PER-ZONE PITCH/OCTAVE/SCALE STATE
// ==============================================================================
const state = {
    formatIdx: 0,
    numSpeakers: 12,
    numSinks: 3,
    srcIdx: 12,
    firstSinkIdx: 13,

    gravity: 1.45,
    poissonKappa: 0.22,
    summitHeight: 0.85,
    basinDepth: 0.50,
    dbapBlur: 0.28,
    continuousFlow: true,

    sourceMode: 0, // 0 = File Drop (sc_sample), 1 = Live Ring Input (sc_live_0..3)
    liveCaptureMs: 650.0,
    latestLiveSlot: 0,
    speakerLiveSlot: new Int32Array(MAX_SPEAKERS),
    sampleMs: 650.0,
    dropEndPct: 0.14,
    collectEndPct: 0.42,
    swellFloorPct: 0.32,
    pitchTrackSample: true,

    rootTranspose: 0,
    dropScaleIdx: 0,
    dropOctave: 0,
    collectScaleIdx: 0,
    collectOctave: 0,
    swellScaleIdx: 9,
    swellOctave: -1,

    midiOutEnabled: false,

    sourcePos: { x: -0.32, y: -0.62 },
    nodes: [],
    edges: [],
    downhillAdj: [],
    particles: [],

    envX: [0.06, 0.28, 0.56, 0.88],
    envY: [0.16, 0.84, 0.54, 0.24],
    envStepped: true,
    pitchFromHeight: true,
    filterTrack: true,
    releaseTailSec: 1.80,
    swellSmoothed: new Float32Array(MAX_SPEAKERS),
    swellWasActive: new Uint8Array(MAX_SPEAKERS),

    swellNoteActive: false,
    lastSwellCC: -1,
    nextDropVoice: 0,
    nextCollectVoice: 0,

    lastTimeMs: Date.now(),
    topologyDirty: true,
    frameCount: 0,
    subSwell: 0.0,
    peakBasinFill: 0.0
};

function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }

function evaluateEnvFollower(phase) {
    const p = clamp(phase, 0.0, 1.0);
    if (p <= state.envX[0]) return state.envY[0];
    for (let i = 0; i < 3; i++) {
        if (p >= state.envX[i] && p <= state.envX[i + 1]) {
            if (state.envStepped) return state.envY[i];
            const t = (p - state.envX[i]) / Math.max(0.001, state.envX[i + 1] - state.envX[i]);
            return state.envY[i] + (state.envY[i + 1] - state.envY[i]) * t;
        }
    }
    return state.envY[3];
}

function resolveZonePitch(zTopo, scaleIdx, zoneOctave, trackTopo, customMidi) {
    const baseShift = state.rootTranspose + zoneOctave * 12;

    if (customMidi >= 0) {
        const semi = (customMidi - 60) + baseShift;
        const rate = clamp(Math.pow(2.0, semi / 12.0), 0.125, 4.0);
        return { semiOffset: semi, midiNote: clamp(Math.round(60 + semi), 0, 127), rate };
    }

    if (!trackTopo) {
        const rate = clamp(Math.pow(2.0, baseShift / 12.0), 0.125, 4.0);
        return { semiOffset: baseShift, midiNote: clamp(Math.round(60 + baseShift), 0, 127), rate };
    }

    const sc = SCALES[clamp(scaleIdx, 0, SCALES.length - 1)];
    const iv = sc.intervals;
    let degreeSemi = 0;

    if (iv.length > 1) {
        const totalSteps = iv.length * 2 + 1;
        const stepIdx = clamp(Math.floor(clamp(zTopo, 0.0, 0.9999) * totalSteps), 0, totalSteps - 1);
        if (stepIdx === totalSteps - 1) {
            degreeSemi = 24;
        } else {
            const octAdd = Math.floor(stepIdx / iv.length) * 12;
            degreeSemi = iv[stepIdx % iv.length] + octAdd;
        }
    }

    const semi = baseShift + degreeSemi;
    const rate = clamp(Math.pow(2.0, semi / 12.0), 0.125, 4.0);
    return { semiOffset: semi, midiNote: clamp(Math.round(60 + semi), 0, 127), rate };
}


function getBufNameForSlot(slotIdx) {
    if (state.sourceMode === 1 && slotIdx >= 0 && slotIdx < 4) {
        return "sc_live_" + slotIdx;
    }
    return "sc_sample";
}

function getActiveDurationMs() {
    return (state.sourceMode === 1) ? state.liveCaptureMs : state.sampleMs;
}

function getZoneBoundsMs() {
    const total = Math.max(40.0, getActiveDurationMs());
    const dropEnd = clamp(total * state.dropEndPct, 12.0, total * 0.45);
    const collectStart = dropEnd;
    const collectEnd = clamp(total * state.collectEndPct, collectStart + 18.0, total * 0.90);
    const swellFloor = clamp(total * state.swellFloorPct, 10.0, total * 0.85);
    return { total, dropEnd, collectStart, collectEnd, swellFloor };
}

function syncSwellLoopBounds() {
    const z = getZoneBoundsMs();
    outlet(6, "loop_min", z.swellFloor);
    outlet(6, "loop_max", z.total);
    outlet(8, "zones", "set",
        "Drop: 0-" + Math.round(z.dropEnd) + "ms  |  " +
        "Collect: " + Math.round(z.collectStart) + "-" + Math.round(z.collectEnd) + "ms  |  " +
        "Swell (Rev): " + Math.round(z.total) + "->" + Math.round(z.swellFloor) + "ms"
    );
}

function pushBinauralSpeakerCoords() {
    for (let i = 0; i < MAX_SPEAKERS; i++) {
        if (i < state.numSpeakers && state.nodes[i]) {
            const n = state.nodes[i];
            const rXy = Math.hypot(n.x, n.y);
            // UI coords: -y is Front (az=0), -x is Left (+az), +x is Right (-az)
            const az = Math.atan2(-n.x, -n.y);
            const el = Math.atan2(n.zPhys, Math.max(1e-4, rXy));
            const isLfe = (n.layer === "sub") ? 1.0 : 0.0;
            outlet(9, "az" + i, az);
            outlet(9, "el" + i, el);
            outlet(9, "lfe" + i, isLfe);
        } else {
            outlet(9, "az" + i, 0.0);
            outlet(9, "el" + i, 0.0);
            outlet(9, "lfe" + i, 0.0);
        }
    }
}

function seedDefaultTransient() {
    try {
        if (typeof Buffer === "undefined") return;
        const buf = new Buffer("sc_sample");
        const sr = 48000;
        const lenSamps = Math.floor(sr * 0.65);
        buf.send("sizeinsamps", lenSamps);
        const data = new Array(lenSamps);
        for (let i = 0; i < lenSamps; i++) {
            const t = i / sr;
            const click = (Math.random() * 2 - 1) * Math.exp(-t * 95.0) * 0.55;
            const strike = Math.sin(2 * Math.PI * 1420 * t) * Math.exp(-t * 38.0) * 0.35;
            const body = (Math.sin(2 * Math.PI * 330 * t) * 0.5 + Math.sin(2 * Math.PI * 660 * t) * 0.25) * Math.exp(-t * 9.5);
            const tail = (Math.sin(2 * Math.PI * 220 * t) * 0.45 + Math.sin(2 * Math.PI * 440.5 * t) * 0.25 + Math.sin(2 * Math.PI * 659.2 * t) * 0.15) * Math.exp(-t * 4.2);
            data[i] = clamp((click + strike + body + tail) * 0.72, -0.95, 0.95);
        }
        buf.poke(1, 0, data);
        state.sampleMs = 650.0;
        syncSwellLoopBounds();
    } catch (e) {}
}

// ==============================================================================
// TOPOLOGY GRAPH & SCREENED-POISSON SOLVER
// ==============================================================================
function loadFormat(idx) {
    state.formatIdx = clamp(parseInt(idx, 10) || 0, 0, FORMAT_LIST.length - 1);
    const spec = FORMAT_LIST[state.formatIdx];
    state.numSpeakers = spec.speakers.length;
    state.srcIdx = state.numSpeakers;
    state.firstSinkIdx = state.srcIdx + 1;
    state.particles = [];
    rebuildNodesAndSolve();
    pushBinauralSpeakerCoords();
    triggerBurst(10);
}

function rebuildNodesAndSolve() {
    const spec = FORMAT_LIST[state.formatIdx];
    state.nodes = spec.speakers.map((s, idx) => ({
        idx, id: s.id, x: s.x, y: s.y, zPhys: s.z, layer: s.layer,
        zTopo: 0.45, reservoir: 0.0, energy: 0.0, pulse: 0.0, isLocalMin: false
    }));

    state.nodes.push({
        idx: state.srcIdx, id: "SRC",
        x: state.sourcePos.x, y: state.sourcePos.y, zPhys: 0.15, layer: "src",
        zTopo: state.summitHeight, reservoir: 0, energy: 0, pulse: 0, isLocalMin: false
    });

    for (let s = 0; s < state.numSinks; s++) {
        state.nodes.push({
            idx: state.firstSinkIdx + s, id: "S" + (s + 1),
            x: 0.5, y: 0.5, zPhys: 0.0, layer: "sink",
            zTopo: 0.0, reservoir: 0, energy: 0, pulse: 0, isLocalMin: true
        });
    }

    updateVirtualPositionsAndSolve();
}

function updateVirtualPositionsAndSolve() {
    const src = state.nodes[state.srcIdx];
    src.x = state.sourcePos.x;
    src.y = state.sourcePos.y;
    src.zTopo = state.summitHeight;

    const r = Math.hypot(src.x, src.y);
    const baseAng = r > 0.03 ? Math.atan2(-src.y, -src.x) : Math.PI * 0.5;
    const spreadMap = { 1: [0], 2: [-0.62, 0.62], 3: [-0.82, 0, 0.82], 4: [-1.05, -0.35, 0.35, 1.05] };
    const offsets = spreadMap[state.numSinks] || spreadMap[3];
    const sinkRadius = clamp(r + 0.15, 0.84, 0.95);

    for (let s = 0; s < state.numSinks; s++) {
        const sn = state.nodes[state.firstSinkIdx + s];
        const ang = baseAng + offsets[s];
        sn.x = Math.cos(ang) * sinkRadius;
        sn.y = Math.sin(ang) * sinkRadius;
        sn.zTopo = 0.0;
    }

    solveScreenedPoisson();
}

function solveScreenedPoisson() {
    const total = state.nodes.length;
    const adjSet = new Set();
    state.edges = [];

    function addEdge(u, v) {
        if (u === v) return;
        const key = u < v ? (u + "-" + v) : (v + "-" + u);
        if (adjSet.has(key)) return;
        adjSet.add(key);
        const a = state.nodes[u], b = state.nodes[v];
        const dist = Math.max(0.08, Math.hypot(a.x - b.x, a.y - b.y, a.zPhys - b.zPhys));
        state.edges.push({ u, v, a, b, dist, activeDir: 0, slope: 0 });
    }

    function findNearest(pos, k, exclude) {
        const list = [];
        for (let i = 0; i < state.numSpeakers; i++) {
            if (i === exclude || state.nodes[i].layer === "sub") continue;
            const n = state.nodes[i];
            list.push({ i, d: Math.hypot(pos.x - n.x, pos.y - n.y, pos.zPhys - n.zPhys) });
        }
        list.sort((a, b) => a.d - b.d);
        return list.slice(0, k).map(o => o.i);
    }

    const kSpk = Math.min(4, Math.max(1, state.numSpeakers - 1));
    for (let i = 0; i < state.numSpeakers; i++) {
        if (state.nodes[i].layer === "sub") continue;
        for (const nb of findNearest(state.nodes[i], kSpk, i)) addEdge(i, nb);
    }
    for (const nb of findNearest(state.nodes[state.srcIdx], Math.min(4, state.numSpeakers), -1)) {
        addEdge(state.srcIdx, nb);
    }
    for (let s = 0; s < state.numSinks; s++) {
        const sIdx = state.firstSinkIdx + s;
        for (const nb of findNearest(state.nodes[sIdx], Math.min(3, state.numSpeakers), -1)) {
            addEdge(sIdx, nb);
        }
    }

    const adj = Array.from({ length: total }, () => []);
    for (const e of state.edges) {
        const w = 1.0 / e.dist;
        adj[e.u].push({ peer: e.v, w });
        adj[e.v].push({ peer: e.u, w });
    }

    state.nodes[state.srcIdx].zTopo = state.summitHeight;
    for (let s = 0; s < state.numSinks; s++) state.nodes[state.firstSinkIdx + s].zTopo = 0.0;

    for (let iter = 0; iter < 24; iter++) {
        for (let i = 0; i < state.numSpeakers; i++) {
            if (state.nodes[i].layer === "sub") continue;
            let sw = 0, swz = 0;
            for (const nb of adj[i]) {
                sw += nb.w;
                swz += nb.w * state.nodes[nb.peer].zTopo;
            }
            if (sw > 0) state.nodes[i].zTopo = swz / (sw + state.poissonKappa);
        }
    }

    state.downhillAdj = Array.from({ length: total }, () => []);
    for (const e of state.edges) {
        const dz = e.a.zTopo - e.b.zTopo;
        e.slope = Math.abs(dz) / e.dist;
        if (dz > 0.002) {
            e.activeDir = 1;
            state.downhillAdj[e.u].push({ target: e.v, dist: e.dist, slope: e.slope });
        } else if (dz < -0.002) {
            e.activeDir = -1;
            state.downhillAdj[e.v].push({ target: e.u, dist: e.dist, slope: e.slope });
        } else {
            e.activeDir = 0;
        }
    }

    for (let i = 0; i < state.numSpeakers; i++) {
        if (state.nodes[i].layer === "sub") {
            state.nodes[i].zTopo = sampleHeight(state.nodes[i].x, state.nodes[i].y);
        } else {
            state.nodes[i].isLocalMin = state.downhillAdj[i].length === 0;
        }
    }

    state.topologyDirty = true;
}

function sampleHeight(x, y) {
    let num = 0, den = 0;
    for (let i = 0; i < state.nodes.length; i++) {
        const n = state.nodes[i];
        if (n.layer === "sub") continue;
        const dx = x - n.x, dy = y - n.y;
        const d2 = dx * dx + dy * dy;
        if (d2 < 0.0004) return n.zTopo;
        const w = 1.0 / Math.pow(d2, 1.35);
        num += w * n.zTopo;
        den += w;
    }
    return den > 0 ? num / den : 0.2;
}

// ==============================================================================
// 3-ZONE MC.GROOVE~ VOICE TRIGGERS (DROP / COLLECT / SWELL)
// ==============================================================================
function chooseDownhill(uIdx) {
    const cands = state.downhillAdj[uIdx];
    if (!cands || cands.length === 0) return null;
    let sum = 0;
    const ws = cands.map(c => { const w = Math.pow(c.slope + 0.01, 1.4); sum += w; return w; });
    let r = Math.random() * sum;
    for (let i = 0; i < cands.length; i++) { r -= ws[i]; if (r <= 0) return cands[i]; }
    return cands[0];
}

function computeDBAP(px, py, pz, envScale) {
    const gains = new Float32Array(MAX_SPEAKERS);
    const blurSq = state.dbapBlur * state.dbapBlur;
    let sumSq = 0.0;
    for (let i = 0; i < state.numSpeakers; i++) {
        const spk = state.nodes[i];
        if (spk.layer === "sub") { gains[i] = 0.0; continue; }
        const dx = px - spk.x, dy = py - spk.y, dz = pz - spk.zPhys;
        const v = 1.0 / Math.sqrt(dx * dx + dy * dy + dz * dz + blurSq);
        gains[i] = v;
        sumSq += v * v;
    }
    const norm = sumSq > 1e-9 ? (envScale / Math.sqrt(sumSq)) : 0.0;
    for (let i = 0; i < state.numSpeakers; i++) gains[i] *= norm;
    return gains;
}

function triggerDropZone(voiceIdx, nodeIdx, customMidi, vel, px, py, pz, bufSlot) {
    const z = getZoneBoundsMs();
    const ch1 = (voiceIdx % NUM_VOICES) + 1;
    const zTopo = state.nodes[nodeIdx] ? state.nodes[nodeIdx].zTopo : 0.5;
    const pInfo = resolveZonePitch(zTopo, state.dropScaleIdx, state.dropOctave, state.pitchTrackSample, customMidi);

    const durMs = clamp(z.dropEnd / pInfo.rate, 18.0, 320.0);
    const amp = clamp(vel * 0.55, 0.08, 0.72);

    outlet(4, "buf",  "setvalue", ch1, "set", getBufNameForSlot(bufSlot));
    outlet(4, "rate", "setvalue", ch1, pInfo.rate);
    outlet(4, "trig", "setvalue", ch1, 0.0);
    outlet(4, "amp",  "setvalue", ch1, 0.0, 0.5, amp, 1.0, amp * 0.75, Math.max(8, durMs * 0.65), 0.0, Math.max(10, durMs * 0.35));

    const gains = computeDBAP(px, py, pz, 1.0);
    const inIdx = voiceIdx % NUM_VOICES;
    for (let spk = 0; spk < MAX_SPEAKERS; spk++) {
        outlet(4, "dbap", inIdx, spk, spk < state.numSpeakers ? gains[spk] : 0.0);
    }

    if (state.midiOutEnabled) {
        outlet(7, "note", 1, pInfo.midiNote, clamp(Math.round(vel * 127), 1, 127), Math.round(durMs));
    }
}

function triggerCollectZone(nodeIdx, customMidi, vel, px, py, pz, bufSlot) {
    const z = getZoneBoundsMs();
    const vIdx = state.nextCollectVoice;
    state.nextCollectVoice = (state.nextCollectVoice + 1) % NUM_VOICES;
    const ch1 = vIdx + 1;

    const zTopo = state.nodes[nodeIdx] ? state.nodes[nodeIdx].zTopo : 0.5;
    const pInfo = resolveZonePitch(zTopo, state.collectScaleIdx, state.collectOctave, state.pitchTrackSample, customMidi);

    const spanMs = Math.max(20.0, z.collectEnd - z.collectStart);
    const durMs = clamp(spanMs / pInfo.rate, 30.0, 480.0);
    const amp = clamp(vel * 0.50, 0.08, 0.68);

    outlet(5, "buf",  "setvalue", ch1, "set", getBufNameForSlot(bufSlot));
    outlet(5, "rate", "setvalue", ch1, pInfo.rate);
    outlet(5, "trig", "setvalue", ch1, z.collectStart);
    outlet(5, "amp",  "setvalue", ch1, 0.0, 0.5, amp, 2.0, 0.0, durMs);

    const gains = computeDBAP(px, py, pz, 1.0);
    for (let spk = 0; spk < MAX_SPEAKERS; spk++) {
        outlet(5, "dbap", vIdx, spk, spk < state.numSpeakers ? gains[spk] : 0.0);
    }

    if (state.midiOutEnabled) {
        outlet(7, "note", 2, pInfo.midiNote, clamp(Math.round(vel * 115), 1, 127), Math.round(durMs));
    }
}

function spawnParticle(uIdx, mass, delay, customMidi, bufSlot) {
    if (state.particles.length >= MAX_PARTICLES) return;
    const edge = chooseDownhill(uIdx);
    if (!edge) return;
    const na = state.nodes[uIdx];
    const vId = state.nextDropVoice;
    state.nextDropVoice = (state.nextDropVoice + 1) % NUM_VOICES;

    const p = {
        voiceId: vId,
        voidFade: false,
        u: uIdx,
        v: edge.target,
        len: edge.dist,
        slope: edge.slope,
        prog: -delay,
        speed: 0.28 + Math.random() * 0.14,
        mass: mass,
        midiNote: customMidi,
        bufSlot: (bufSlot !== undefined) ? bufSlot : (state.sourceMode === 1 ? state.latestLiveSlot : -1),
        x: na.x, y: na.y, z: na.zTopo, zPhys: na.zPhys,
        vx: 0, vy: 0, vz: 0,
        life: 1.0,
        launched: delay <= 0,
        alive: true
    };
    state.particles.push(p);

    if (delay <= 0) {
        triggerDropZone(vId, uIdx, customMidi, clamp(mass * 2.5, 0.15, 1.0), na.x, na.y, na.zPhys, p.bufSlot);
    }
}

function triggerBurst(count) {
    const n = clamp(parseInt(count, 10) || 14, 1, 32);
    for (let i = 0; i < n; i++) spawnParticle(state.srcIdx, 0.23, i * 0.035, -1);
}

// ==============================================================================
// SIMULATION STEP (60 Hz from jit.world)
// ==============================================================================
function stepSimulation(dt) {
    state.frameCount++;
    const zBounds = getZoneBoundsMs();

    if (state.continuousFlow && state.particles.length < 48 && Math.random() < clamp(dt * 12.0, 0.02, 0.35)) {
        spawnParticle(state.srcIdx, 0.21, 0.0, -1);
    }

    const resDecay = Math.pow(0.80, dt);
    const pulseDecay = Math.pow(0.05, dt);
    for (let i = 0; i < state.numSpeakers; i++) {
        state.nodes[i].reservoir *= resDecay;
        state.nodes[i].pulse *= pulseDecay;
    }

    const damping = Math.pow(0.88, dt * 15.0);

    for (let idx = 0; idx < state.particles.length; idx++) {
        const p = state.particles[idx];
        if (!p.alive) continue;

        if (p.voidFade) {
            p.x += p.vx * dt; p.y += p.vy * dt; p.z += p.vz * dt;
            p.vz -= state.gravity * 0.7 * dt;
            p.life -= dt * 2.4;
            if (p.life <= 0) p.alive = false;
            continue;
        }

        if (p.prog < 0) {
            p.prog += dt * 0.85;
            if (p.prog >= 0 && !p.launched) {
                p.launched = true;
                const na = state.nodes[p.u];
                triggerDropZone(p.voiceId, p.u, p.midiNote, clamp(p.mass * 2.5, 0.15, 1.0), na.x, na.y, na.zPhys, p.bufSlot);
            }
            continue;
        }

        p.speed = clamp((p.speed + state.gravity * p.slope * dt) * damping, 0.16, 2.4);
        p.prog += p.speed * dt;
        const na = state.nodes[p.u], nb = state.nodes[p.v];
        if (!na || !nb) { p.alive = false; continue; }

        const t = clamp(p.prog / p.len, 0.0, 1.0);
        p.x = na.x + (nb.x - na.x) * t;
        p.y = na.y + (nb.y - na.y) * t;
        p.z = na.zTopo + (nb.zTopo - na.zTopo) * t;
        p.zPhys = na.zPhys + (nb.zPhys - na.zPhys) * t;

        if (state.frameCount % 2 === 0) {
            const gains = computeDBAP(p.x, p.y, p.zPhys, 1.0);
            const inIdx = p.voiceId % NUM_VOICES;
            for (let spk = 0; spk < state.numSpeakers; spk++) {
                outlet(4, "dbap", inIdx, spk, gains[spk]);
            }
        }

        if (p.prog >= p.len) {
            const arrived = p.v;
            if (arrived >= state.firstSinkIdx || state.nodes[arrived].isLocalMin) {
                p.voidFade = true;
                p.life = 1.0;
                const ang = Math.atan2(p.y, p.x) + (Math.random() - 0.5) * 0.5;
                p.vx = Math.cos(ang) * 0.35; p.vy = Math.sin(ang) * 0.35; p.vz = -0.22;
                continue;
            }

            p.alive = false;
            const spk = state.nodes[arrived];
            spk.reservoir = Math.min(1.5, spk.reservoir + p.mass);

            if (p.bufSlot >= 0) state.speakerLiveSlot[arrived] = p.bufSlot;
            triggerCollectZone(arrived, p.midiNote, clamp(p.mass * 2.2, 0.15, 0.90), spk.x, spk.y, spk.zPhys, p.bufSlot);

            if (spk.reservoir >= state.basinDepth) {
                const overflow = spk.reservoir;
                spk.reservoir = 0.06;
                spk.pulse = 1.0;
                const opts = state.downhillAdj[arrived] || [];
                const children = Math.min(2, opts.length);
                for (let c = 0; c < children; c++) {
                    spawnParticle(arrived, (overflow * 0.85) / children, c * 0.04, p.midiNote, p.bufSlot);
                }
            }
        }
    }

    state.particles = state.particles.filter(p => p.alive);

    const blurSq = state.dbapBlur * state.dbapBlur;
    let maxFill = 0.0;
    const meters = new Array(MAX_SPEAKERS).fill(0.0);

    for (let i = 0; i < MAX_SPEAKERS; i++) {
        if (i >= state.numSpeakers) {
            outlet(6, "amp", "setvalue", i + 1, 0.0, 45);
            continue;
        }
        const spk = state.nodes[i];
        if (spk.layer === "sub") continue;

        let sum = 0;
        for (let j = 0; j < state.particles.length; j++) {
            const p = state.particles[j];
            if (p.prog < 0) continue;
            const dx = p.x - spk.x, dy = p.y - spk.y;
            sum += (1.0 / Math.sqrt(dx * dx + dy * dy + blurSq)) * p.mass * (p.voidFade ? p.life : 1.0);
        }
        const fill = clamp(spk.reservoir / Math.max(0.15, state.basinDepth), 0.0, 1.0);
        const targetE = Math.min(1.0, sum * 0.22 + fill * 0.35);
        spk.energy = spk.energy * 0.78 + targetE * 0.22;
        meters[i] = spk.energy;
        if (fill > maxFill) maxFill = fill;

        const shaped = evaluateEnvFollower(fill);
        const relRate = clamp(dt / Math.max(0.15, state.releaseTailSec), 0.005, 0.25);
        const coeff = shaped > state.swellSmoothed[i] ? 0.16 : relRate;
        state.swellSmoothed[i] += coeff * (shaped - state.swellSmoothed[i]);

        const isActiveNow = state.swellSmoothed[i] > 0.06;
        if (isActiveNow && !state.swellWasActive[i]) {
            outlet(6, "buf",  "setvalue", i + 1, "set", getBufNameForSlot(state.speakerLiveSlot[i]));
            outlet(6, "trig", "setvalue", i + 1, zBounds.total - 2.0);
            state.swellWasActive[i] = 1;
        } else if (!isActiveNow && state.swellSmoothed[i] < 0.02) {
            state.swellWasActive[i] = 0;
        }

        const swellPitch = resolveZonePitch(spk.zTopo, state.swellScaleIdx, state.swellOctave, state.pitchFromHeight, -1);
        const revRate = -swellPitch.rate;
        const swellAmp = state.swellSmoothed[i] * 0.38;
        const lpfHz = state.filterTrack ? (280.0 + state.swellSmoothed[i] * 4800.0) : 6000.0;

        if (state.frameCount % 2 === 0) {
            outlet(6, "rate", "setvalue", i + 1, revRate);
            outlet(6, "amp",  "setvalue", i + 1, swellAmp, 45);
            outlet(6, "lpf",  "setvalue", i + 1, lpfHz);
        }
    }

    state.peakBasinFill = state.peakBasinFill * 0.82 + maxFill * 0.18;

    if (state.midiOutEnabled) {
        const swellBaseNote = clamp(60 + state.rootTranspose + state.swellOctave * 12, 0, 127);
        if (state.peakBasinFill > 0.12) {
            if (!state.swellNoteActive) {
                outlet(7, "note", 3, swellBaseNote, 96, 0);
                state.swellNoteActive = true;
            }
            const ccVal = clamp(Math.round(evaluateEnvFollower(state.peakBasinFill) * 127), 0, 127);
            if (ccVal !== state.lastSwellCC) {
                outlet(7, "cc", 3, 11, ccVal);
                state.lastSwellCC = ccVal;
            }
        } else if (state.swellNoteActive && state.peakBasinFill < 0.05) {
            outlet(7, "note", 3, swellBaseNote, 0, 0);
            state.swellNoteActive = false;
            state.lastSwellCC = -1;
        }
    } else if (state.swellNoteActive) {
        state.swellNoteActive = false;
        state.lastSwellCC = -1;
    }

    let upwind = 0;
    const src = state.nodes[state.srcIdx];
    for (let j = 0; j < state.particles.length; j++) {
        const p = state.particles[j];
        if (p.prog < 0) continue;
        const d = Math.hypot(p.x - src.x, p.y - src.y);
        upwind += p.mass * Math.exp(-(d * d) / 0.38);
    }
    state.subSwell = state.subSwell * 0.85 + Math.min(1.0, upwind / 2.2) * 0.15;
    for (let i = 0; i < state.numSpeakers; i++) {
        if (state.nodes[i].layer === "sub") {
            state.nodes[i].energy = state.subSwell;
            meters[i] = state.subSwell;
            if (state.frameCount % 2 === 0) {
                const subRate = -clamp(Math.pow(2.0, (state.rootTranspose + (state.swellOctave - 1) * 12) / 12.0), 0.125, 1.0);
                outlet(6, "rate", "setvalue", i + 1, subRate);
                outlet(6, "amp",  "setvalue", i + 1, state.subSwell * 0.32, 50);
                outlet(6, "lpf",  "setvalue", i + 1, 125.0);
            }
        }
    }

    if (state.frameCount % 3 === 0) outlet(8, "meters", ...meters);
    if (state.frameCount % 12 === 0) {
        outlet(8, "status", "set",
            FORMAT_LIST[state.formatIdx].name +
            " | Particles: " + state.particles.length +
            " | Sinks: " + state.numSinks +
            " | Basin: " + Math.round(state.peakBasinFill * 100) + "%" +
            " | " + (state.sourceMode === 1 ? ("LIVE #" + state.latestLiveSlot + " " + Math.round(state.liveCaptureMs) + "ms") : ("File " + Math.round(state.sampleMs) + "ms"))
        );
    }
}

// ==============================================================================
// JITTER OPENGL MATRIX UPDATES
// ==============================================================================
function pushTopologyMeshAndSketch() {
    let pIdx = 0, cIdx = 0;
    for (let iy = 0; iy < MESH_RES; iy++) {
        const y = -1.0 + (2.0 * iy) / (MESH_RES - 1);
        for (let ix = 0; ix < MESH_RES; ix++) {
            const x = -1.0 + (2.0 * ix) / (MESH_RES - 1);
            const z = sampleHeight(x, y);
            const col = sampleSpectrum(z);
            arrMeshPos[pIdx++] = x;
            arrMeshPos[pIdx++] = z * 0.9 - 0.15;
            arrMeshPos[pIdx++] = y;
            arrMeshCol[cIdx++] = col[0];
            arrMeshCol[cIdx++] = col[1];
            arrMeshCol[cIdx++] = col[2];
            arrMeshCol[cIdx++] = 0.88;
        }
    }
    matMeshPos.copyarraytomatrix(arrMeshPos);
    matMeshCol.copyarraytomatrix(arrMeshCol);
    outlet(0, "vertex_matrix", matMeshPos.name);
    outlet(0, "color_matrix", matMeshCol.name);

    outlet(3, "reset");
    outlet(3, "gllinewidth", 2.0);
    for (let i = 0; i < state.edges.length; i++) {
        const e = state.edges[i];
        const isSrc = (e.u === state.srcIdx || e.v === state.srcIdx);
        const isSink = (e.u >= state.firstSinkIdx || e.v >= state.firstSinkIdx);
        if (isSrc)       outlet(3, "glcolor", 0.98, 0.45, 0.09, 0.85);
        else if (isSink) outlet(3, "glcolor", 0.06, 0.73, 0.51, 0.75);
        else             outlet(3, "glcolor", 0.85, 0.94, 1.00, 0.45);
        outlet(3, "moveto", e.a.x, e.a.zTopo * 0.9 - 0.12, e.a.y);
        outlet(3, "lineto", e.b.x, e.b.zTopo * 0.9 - 0.12, e.b.y);
    }
}

function pushParticlesAndNodes() {
    for (let i = 0; i < MAX_PARTICLES; i++) {
        const p3 = i * 3, p4 = i * 4;
        if (i < state.particles.length && state.particles[i].prog >= 0) {
            const p = state.particles[i];
            const pz = p.voidFade ? p.z : sampleHeight(p.x, p.y) + 0.035;
            const sc = p.voidFade ? (0.022 * p.life) : 0.032;
            arrPartPos[p3] = p.x; arrPartPos[p3 + 1] = pz * 0.9 - 0.15; arrPartPos[p3 + 2] = p.y;
            arrPartScale[p3] = sc; arrPartScale[p3 + 1] = sc; arrPartScale[p3 + 2] = sc;
            if (p.voidFade) {
                arrPartCol[p4] = 0.06; arrPartCol[p4 + 1] = 0.78; arrPartCol[p4 + 2] = 0.51; arrPartCol[p4 + 3] = p.life;
            } else {
                arrPartCol[p4] = 0.95; arrPartCol[p4 + 1] = 0.98; arrPartCol[p4 + 2] = 1.00; arrPartCol[p4 + 3] = 1.0;
            }
        } else {
            arrPartPos[p3] = 0; arrPartPos[p3 + 1] = -99; arrPartPos[p3 + 2] = 0;
            arrPartScale[p3] = 0; arrPartScale[p3 + 1] = 0; arrPartScale[p3 + 2] = 0;
            arrPartCol[p4] = 0; arrPartCol[p4 + 1] = 0; arrPartCol[p4 + 2] = 0; arrPartCol[p4 + 3] = 0;
        }
    }
    matPartPos.copyarraytomatrix(arrPartPos);
    matPartScale.copyarraytomatrix(arrPartScale);
    matPartCol.copyarraytomatrix(arrPartCol);
    outlet(1, "pos", "jit_matrix", matPartPos.name);
    outlet(1, "scale", "jit_matrix", matPartScale.name);
    outlet(1, "col", "jit_matrix", matPartCol.name);

    for (let i = 0; i < MAX_NODES_VIS; i++) {
        const p3 = i * 3, p4 = i * 4;
        if (i < state.nodes.length) {
            const n = state.nodes[i];
            let sc = 0.045 + n.energy * 0.032 + n.pulse * 0.025;
            let r = 0.22, g = 0.74, b = 0.97;
            if (n.layer === "src")       { sc = 0.072; r = 0.98; g = 0.45; b = 0.09; }
            else if (n.layer === "sink") { sc = 0.058; r = 0.06; g = 0.73; b = 0.51; }
            else if (n.layer === "top")  { r = 0.75; g = 0.52; b = 0.99; }
            else if (n.layer === "sub")  { r = 0.96; g = 0.25; b = 0.37; }
            arrNodePos[p3] = n.x; arrNodePos[p3 + 1] = n.zTopo * 0.9 - 0.11; arrNodePos[p3 + 2] = n.y;
            arrNodeScale[p3] = sc; arrNodeScale[p3 + 1] = sc; arrNodeScale[p3 + 2] = sc;
            arrNodeCol[p4] = r; arrNodeCol[p4 + 1] = g; arrNodeCol[p4 + 2] = b; arrNodeCol[p4 + 3] = 1.0;
        } else {
            arrNodePos[p3] = 0; arrNodePos[p3 + 1] = -99; arrNodePos[p3 + 2] = 0;
            arrNodeScale[p3] = 0; arrNodeScale[p3 + 1] = 0; arrNodeScale[p3 + 2] = 0;
            arrNodeCol[p4] = 0; arrNodeCol[p4 + 1] = 0; arrNodeCol[p4 + 2] = 0; arrNodeCol[p4 + 3] = 0;
        }
    }
    matNodePos.copyarraytomatrix(arrNodePos);
    matNodeScale.copyarraytomatrix(arrNodeScale);
    matNodeCol.copyarraytomatrix(arrNodeCol);
    outlet(2, "pos", "jit_matrix", matNodePos.name);
    outlet(2, "scale", "jit_matrix", matNodeScale.name);
    outlet(2, "col", "jit_matrix", matNodeCol.name);
}

// ==============================================================================
// MAX MESSAGE HANDLERS
// ==============================================================================
function bang() {
    const now = Date.now();
    const dt = clamp((now - state.lastTimeMs) / 1000.0, 0.005, 0.05);
    state.lastTimeMs = now;

    if (state.topologyDirty) {
        pushTopologyMeshAndSketch();
        state.topologyDirty = false;
    }

    stepSimulation(dt);
    pushParticlesAndNodes();
}

function summit(nx, ny) {
    let x = parseFloat(nx), y = parseFloat(ny);
    if (isNaN(x) || isNaN(y)) return;
    const r = Math.hypot(x, y);
    if (r > 0.96) { x = (x / r) * 0.96; y = (y / r) * 0.96; }
    state.sourcePos.x = x; state.sourcePos.y = y;
    updateVirtualPositionsAndSolve();
}

function sample_ms(ms) {
    const d = parseFloat(ms);
    if (!isNaN(d) && d > 15.0) {
        state.sampleMs = d;
        syncSwellLoopBounds();
    }
}

function root_semi(st)     { state.rootTranspose = clamp(parseInt(st, 10) || 0, -12, 12); }
function drop_scale(idx)   { state.dropScaleIdx = clamp(parseInt(idx, 10) || 0, 0, SCALES.length - 1); }
function drop_oct(o)       { state.dropOctave = clamp(parseInt(o, 10) || 0, -3, 3); }
function collect_scale(i)  { state.collectScaleIdx = clamp(parseInt(i, 10) || 0, 0, SCALES.length - 1); }
function collect_oct(o)    { state.collectOctave = clamp(parseInt(o, 10) || 0, -3, 3); }
function swell_scale(idx)  { state.swellScaleIdx = clamp(parseInt(idx, 10) || 0, 0, SCALES.length - 1); }
function swell_oct(o)      { state.swellOctave = clamp(parseInt(o, 10) || 0, -3, 3); }
function midi_out(v)       { state.midiOutEnabled = (parseInt(v, 10) !== 0); }

function drop_pct(p)     { state.dropEndPct = clamp(parseFloat(p) * 0.01, 0.03, 0.45); syncSwellLoopBounds(); }
function collect_pct(p)  { state.collectEndPct = clamp(parseFloat(p) * 0.01, state.dropEndPct + 0.05, 0.92); syncSwellLoopBounds(); }
function swell_pct(p)    { state.swellFloorPct = clamp(parseFloat(p) * 0.01, 0.05, 0.85); syncSwellLoopBounds(); }
function pitch_track(v)  { state.pitchTrackSample = (parseInt(v, 10) !== 0); }
function seed_default()  { seedDefaultTransient(); }
function sync_binaural() { pushBinauralSpeakerCoords(); }

function source_mode(m) {
    state.sourceMode = (parseInt(m, 10) !== 0) ? 1 : 0;
    if (state.sourceMode === 0) {
        outlet(4, "buf", "set", "sc_sample");
        outlet(5, "buf", "set", "sc_sample");
        outlet(6, "buf", "set", "sc_sample");
        outlet(8, "waveform", "set", "sc_sample");
    } else {
        const bname = "sc_live_" + state.latestLiveSlot;
        outlet(8, "waveform", "set", bname);
    }
    syncSwellLoopBounds();
}

function capture_ms(ms) {
    const d = parseFloat(ms);
    if (!isNaN(d)) {
        state.liveCaptureMs = clamp(d, 150.0, 1800.0);
        syncSwellLoopBounds();
    }
}

function live_onset(slot, vel) {
    if (state.sourceMode !== 1) return;
    const s = clamp(Math.round(parseFloat(slot) || 0), 0, 3);
    const v = clamp(parseFloat(vel) || 0.5, 0.15, 1.0);
    state.latestLiveSlot = s;
    const bname = "sc_live_" + s;
    outlet(8, "waveform", "set", bname);

    // Spawn 1..3 droplets based on hit velocity, with 22ms headstart so pre-roll + transient is written
    const count = (v > 0.72) ? 3 : ((v > 0.45) ? 2 : 1);
    const mass = 0.16 + v * 0.24;
    for (let i = 0; i < count; i++) {
        spawnParticle(state.srcIdx, mass, 0.022 + i * 0.03, -1, s);
    }
}


function format(idx)       { loadFormat(idx); }
function sinks(n)          { state.numSinks = clamp(parseInt(n, 10) || 3, 1, 4); rebuildNodesAndSolve(); }
function burst(n)          { triggerBurst(n || 16); }
function flow(v)           { state.continuousFlow = (parseInt(v, 10) !== 0); }
function gravity(v)        { state.gravity = clamp(parseFloat(v) || 1.45, 0.5, 3.0); }
function kappa(v)          { state.poissonKappa = clamp(parseFloat(v), 0.0, 0.8); solveScreenedPoisson(); }
function height(v)         { state.summitHeight = clamp(parseFloat(v) || 0.85, 0.1, 1.0); updateVirtualPositionsAndSolve(); }
function depth(v)          { state.basinDepth = clamp(parseFloat(v) || 0.50, 0.2, 1.2); }
function blur(v)           { state.dbapBlur = clamp(parseFloat(v) || 0.28, 0.08, 0.65); }
function env_stepped(v)    { state.envStepped = (parseInt(v, 10) !== 0); }
function env_y(a, b, c, d) { state.envY = [clamp(a,0,1), clamp(b,0,1), clamp(c,0,1), clamp(d,0,1)]; }
function pitch_height(v)   { state.pitchFromHeight = (parseInt(v, 10) !== 0); }
function filter_track(v)   { state.filterTrack = (parseInt(v, 10) !== 0); }
function release(v)        { state.releaseTailSec = clamp(parseFloat(v) || 1.8, 0.2, 4.5); }

function midi_in(note, vel) {
    if (vel > 0) spawnParticle(state.srcIdx, 0.16 + (vel / 127.0) * 0.24, 0.0, note);
}

loadFormat(0);
syncSwellLoopBounds();
