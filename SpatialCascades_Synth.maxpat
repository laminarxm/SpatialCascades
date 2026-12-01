{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 9,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 109.0, 92.0, 926.0, 638.0 ],
		"openinpresentation" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1002.75, 882.0, 193.0, 22.0 ],
					"text" : "mc.dac~ 1 2 3 4 5 6 7 8 9 10 11 12"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "lbl_title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 10.0, 564.0, 23.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 12.0, 564.0, 23.0 ],
					"text" : "SpatialCascades v5 — Live Ring Buffer + Binaural HRTF + 3-Zone mc.groove~",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_status",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 540.0, 14.0, 360.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 540.0, 16.0, 370.0, 19.0 ],
					"text" : "7.1.4 Atmos | Particles: 48 | Sinks: 4 | Basin: 79% | LIVE #1 1800ms",
					"textcolor" : [ 0.49, 0.83, 0.99, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_dropzone",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 48.0, 565.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 44.0, 620.0, 19.0 ],
					"text" : "TRANSIENT SAMPLE DROP ZONE (Drag & Drop .wav/.aif here — shared by Drop, Collect & Reverse Swell)",
					"textcolor" : [ 0.99, 0.88, 0.28, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.02, 0.05, 0.09, 1.0 ],
					"buffername" : "sc_live_1",
					"id" : "ui_waveform",
					"maxclass" : "waveform~",
					"numinlets" : 5,
					"numoutlets" : 6,
					"outlettype" : [ "float", "float", "float", "float", "list", "" ],
					"patching_rect" : [ 20.0, 72.0, 420.0, 78.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 66.0, 620.0, 78.0 ],
					"selectioncolor" : [ 0.98, 0.45, 0.09, 0.3 ],
					"waveformcolor" : [ 0.38, 0.85, 0.99, 0.92 ]
				}

			}
, 			{
				"box" : 				{
					"bordercolor" : [ 0.98, 0.65, 0.15, 0.55 ],
					"id" : "ui_dropfile",
					"maxclass" : "dropfile",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 450.0, 72.0, 120.0, 78.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 66.0, 620.0, 78.0 ],
					"rounded" : 6.0
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_load_btn",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 585.0, 72.0, 60.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 650.0, 66.0, 85.0, 22.0 ],
					"text" : "replace"
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_seed_btn",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 585.0, 102.0, 85.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 650.0, 94.0, 85.0, 22.0 ],
					"text" : "seed_default"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_init_seed",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 585.0, 130.0, 135.0, 22.0 ],
					"text" : "loadmess seed_default"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_replace",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 160.0, 105.0, 22.0 ],
					"text" : "prepend replace"
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_sample",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 450.0, 192.0, 155.0, 22.0 ],
					"text" : "buffer~ sc_sample 650 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "trig_rebind",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "bang", "bang" ],
					"patching_rect" : [ 615.0, 192.0, 40.0, 22.0 ],
					"text" : "t b b"
				}

			}
, 			{
				"box" : 				{
					"id" : "msg_set_buf",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 665.0, 192.0, 85.0, 22.0 ],
					"text" : "set sc_sample"
				}

			}
, 			{
				"box" : 				{
					"id" : "info_sample",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 10,
					"outlettype" : [ "float", "list", "float", "float", "float", "float", "float", "", "int", "" ],
					"patching_rect" : [ 450.0, 224.0, 135.0, 22.0 ],
					"text" : "info~ sc_sample"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_ms",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 256.0, 117.0, 22.0 ],
					"text" : "prepend sample_ms"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_zones",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 158.0, 410.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 148.0, 460.0, 18.0 ],
					"text" : "Drop: 0-792ms  |  Collect: 792-1134ms  |  Swell (Rev): 1800->306ms",
					"textcolor" : [ 0.75, 0.95, 0.39, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_drop_pct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 770.0, 48.0, 110.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 750.0, 66.0, 108.0, 18.0 ],
					"text" : "Drop End %",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_drop_pct",
					"maxclass" : "number",
					"maximum" : 45,
					"minimum" : 4,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 770.0, 70.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 858.0, 66.0, 46.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_drop_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 770.0, 22.0, 77.0, 22.0 ],
					"text" : "loadmess 14"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_drop_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 770.0, 100.0, 115.0, 22.0 ],
					"text" : "prepend drop_pct"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_collect_pct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 885.0, 48.0, 110.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 750.0, 92.0, 108.0, 18.0 ],
					"text" : "Collect End %",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_collect_pct",
					"maxclass" : "number",
					"maximum" : 90,
					"minimum" : 15,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 885.0, 70.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 858.0, 92.0, 46.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_collect_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 885.0, 22.0, 77.0, 22.0 ],
					"text" : "loadmess 42"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_collect_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 885.0, 100.0, 115.0, 22.0 ],
					"text" : "prepend collect_pct"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_swell_pct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1000.0, 48.0, 110.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 750.0, 118.0, 108.0, 18.0 ],
					"text" : "Swell Rev Floor %",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_swell_pct",
					"maxclass" : "number",
					"maximum" : 85,
					"minimum" : 5,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1000.0, 70.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 858.0, 118.0, 46.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_swell_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1000.0, 22.0, 77.0, 22.0 ],
					"text" : "loadmess 32"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_swell_pct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1000.0, 100.0, 115.0, 22.0 ],
					"text" : "prepend swell_pct"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_ptrk",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 770.0, 152.0, 80.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 650.0, 122.0, 80.0, 18.0 ],
					"text" : "Pitch Sample",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_ptrk",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 855.0, 150.0, 22.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 728.0, 120.0, 20.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_ptrk",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 855.0, 124.0, 70.0, 22.0 ],
					"text" : "loadmess 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_ptrk",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 855.0, 178.0, 115.0, 22.0 ],
					"text" : "prepend pitch_track"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_pitch_hdr",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1130.0, 18.0, 410.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 172.0, 420.0, 19.0 ],
					"text" : "PER-ZONE PITCH, OCTAVE & SCALE (0 st = Sample's Native Pitch)",
					"textcolor" : [ 0.99, 0.73, 0.45, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_root",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1130.0, 46.0, 65.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 198.0, 58.0, 18.0 ],
					"text" : "Root (st)",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_root",
					"maxclass" : "number",
					"maximum" : 12,
					"minimum" : -12,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1130.0, 68.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 76.0, 196.0, 46.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_root",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1130.0, 96.0, 70.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_root",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1130.0, 124.0, 115.0, 22.0 ],
					"text" : "prepend root_semi"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 10.5,
					"id" : "lbl_drop_p",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1260.0, 46.0, 65.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 138.0, 198.0, 58.0, 18.0 ],
					"text" : "DROP",
					"textcolor" : [ 0.98, 0.65, 0.15, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_drop_scale",
					"items" : [ "Pent Minor", ",", "Pent Major", ",", "Nat Minor", ",", "Major", ",", "Dorian", ",", "Lydian", ",", "Phrygian", ",", "Whole Tone", ",", "Chromatic", ",", "Fifths/Oct", ",", "Unison" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1260.0, 68.0, 105.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 196.0, 196.0, 102.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_drop_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1260.0, 20.0, 72.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_drop_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1260.0, 100.0, 115.0, 22.0 ],
					"text" : "prepend drop_scale"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_drop_oct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1372.0, 46.0, 32.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 302.0, 198.0, 28.0, 18.0 ],
					"text" : "Oct",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_drop_oct",
					"maxclass" : "number",
					"maximum" : 3,
					"minimum" : -3,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1372.0, 68.0, 45.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 333.0, 196.0, 44.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_drop_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1372.0, 20.0, 72.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_drop_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1372.0, 128.0, 105.0, 22.0 ],
					"text" : "prepend drop_oct"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 10.5,
					"id" : "lbl_collect_p",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1470.0, 46.0, 65.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 400.0, 198.0, 58.0, 18.0 ],
					"text" : "COLLECT",
					"textcolor" : [ 0.99, 0.88, 0.28, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_collect_scale",
					"items" : [ "Pent Minor", ",", "Pent Major", ",", "Nat Minor", ",", "Major", ",", "Dorian", ",", "Lydian", ",", "Phrygian", ",", "Whole Tone", ",", "Chromatic", ",", "Fifths/Oct", ",", "Unison" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1470.0, 68.0, 105.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 458.0, 196.0, 102.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_collect_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1470.0, 20.0, 72.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_collect_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1470.0, 100.0, 125.0, 22.0 ],
					"text" : "prepend collect_scale"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_collect_oct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1582.0, 46.0, 32.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 564.0, 198.0, 28.0, 18.0 ],
					"text" : "Oct",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_collect_oct",
					"maxclass" : "number",
					"maximum" : 3,
					"minimum" : -3,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1582.0, 68.0, 45.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 592.0, 196.0, 44.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_collect_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1582.0, 20.0, 72.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_collect_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1582.0, 128.0, 113.0, 22.0 ],
					"text" : "prepend collect_oct"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 10.5,
					"id" : "lbl_swell_p",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1680.0, 46.0, 65.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 668.0, 198.0, 58.0, 18.0 ],
					"text" : "SWELL",
					"textcolor" : [ 0.75, 0.95, 0.39, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_swell_scale",
					"items" : [ "Pent Minor", ",", "Pent Major", ",", "Nat Minor", ",", "Major", ",", "Dorian", ",", "Lydian", ",", "Phrygian", ",", "Whole Tone", ",", "Chromatic", ",", "Fifths/Oct", ",", "Unison" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1680.0, 68.0, 105.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 726.0, 196.0, 102.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_swell_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1680.0, 20.0, 72.0, 22.0 ],
					"text" : "loadmess 9"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_swell_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1680.0, 100.0, 117.0, 22.0 ],
					"text" : "prepend swell_scale"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_swell_oct",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1792.0, 46.0, 32.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 832.0, 198.0, 28.0, 18.0 ],
					"text" : "Oct",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_swell_oct",
					"maxclass" : "number",
					"maximum" : 3,
					"minimum" : -3,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1792.0, 68.0, 45.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 860.0, 196.0, 44.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_swell_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1792.0, 20.0, 74.0, 22.0 ],
					"text" : "loadmess -1"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_swell_oct",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1792.0, 128.0, 105.0, 22.0 ],
					"text" : "prepend swell_oct"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_xy",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 195.0, 240.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 232.0, 245.0, 19.0 ],
					"text" : "2D Summit XY Pad (drag to shift summit)",
					"textcolor" : [ 0.98, 0.57, 0.24, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.02, 0.05, 0.09, 1.0 ],
					"bottomvalue" : 95,
					"id" : "ui_summit_xy",
					"leftvalue" : -95,
					"maxclass" : "pictslider",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 20.0, 218.0, 175.0, 175.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 254.0, 225.0, 202.0 ],
					"rightvalue" : 95,
					"topvalue" : -95
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_pack_xy",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 20.0, 400.0, 85.0, 22.0 ],
					"text" : "pak -32 -62"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_scale_xy",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 20.0, 428.0, 180.0, 22.0 ],
					"text" : "vexpr $f1 * 0.01 @scalarmode 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_summit",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 20.0, 456.0, 100.0, 22.0 ],
					"text" : "prepend summit"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_fmt",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 220.0, 195.0, 55.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 232.0, 55.0, 19.0 ],
					"text" : "Format",
					"textcolor" : [ 0.65, 0.75, 0.88, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_format",
					"items" : [ "7.1.4 Atmos", ",", "7.4.1 Custom", ",", "7.1 Surround", ",", "5.1 Surround", ",", "Stereo (2.0)" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 220.0, 218.0, 120.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 252.0, 130.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_fmt",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 220.0, 248.0, 95.0, 22.0 ],
					"text" : "prepend format"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_sinks",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 350.0, 195.0, 45.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 232.0, 45.0, 19.0 ],
					"text" : "Sinks",
					"textcolor" : [ 0.43, 0.91, 0.72, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_sinks",
					"maxclass" : "number",
					"maximum" : 4,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 350.0, 218.0, 45.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 252.0, 46.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_init_sinks",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 170.0, 70.0, 22.0 ],
					"text" : "loadmess 3"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_sinks",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 248.0, 88.0, 22.0 ],
					"text" : "prepend sinks"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_burst",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 410.0, 195.0, 40.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 470.0, 232.0, 40.0, 19.0 ],
					"text" : "Burst",
					"textcolor" : [ 0.99, 0.73, 0.45, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_burst",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 410.0, 218.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 470.0, 252.0, 26.0, 26.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "msg_burst",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 410.0, 248.0, 55.0, 22.0 ],
					"text" : "burst 16"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_flow",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 475.0, 195.0, 40.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 520.0, 232.0, 40.0, 19.0 ],
					"text" : "Flow",
					"textcolor" : [ 0.53, 0.94, 0.67, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_flow",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 475.0, 218.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 520.0, 252.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_init_flow",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 475.0, 170.0, 70.0, 22.0 ],
					"text" : "loadmess 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_flow",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 475.0, 248.0, 80.0, 22.0 ],
					"text" : "prepend flow"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_gl",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 540.0, 195.0, 45.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 570.0, 232.0, 48.0, 19.0 ],
					"text" : "3D GL",
					"textcolor" : [ 0.49, 0.83, 0.99, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_gl_on",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 540.0, 218.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 570.0, 252.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_init_gl",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 540.0, 170.0, 70.0, 22.0 ],
					"text" : "loadmess 1"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_midi_out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 605.0, 195.0, 62.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 635.0, 232.0, 62.0, 19.0 ],
					"text" : "MIDI Out",
					"textcolor" : [ 0.96, 0.45, 0.71, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_midi_out",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 605.0, 218.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 645.0, 252.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_midi_out",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 605.0, 170.0, 70.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_midi_out",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 605.0, 248.0, 105.0, 22.0 ],
					"text" : "prepend midi_out"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_gravity",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 220.0, 290.0, 100.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 296.0, 140.0, 19.0 ],
					"text" : "Gravity (0.5-3.0)",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_gravity",
					"maxclass" : "flonum",
					"maximum" : 3.0,
					"minimum" : 0.5,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 220.0, 312.0, 56.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 296.0, 58.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_gravity",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 220.0, 265.0, 87.0, 22.0 ],
					"text" : "loadmess 1.45"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_gravity",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 220.0, 340.0, 92.0, 22.0 ],
					"text" : "prepend gravity"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_kappa",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 325.0, 290.0, 100.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 326.0, 140.0, 19.0 ],
					"text" : "Poisson k (0-0.8)",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_kappa",
					"maxclass" : "flonum",
					"maximum" : 0.8,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 325.0, 312.0, 56.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 326.0, 58.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_kappa",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 325.0, 265.0, 87.0, 22.0 ],
					"text" : "loadmess 0.22"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_kappa",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 325.0, 340.0, 92.0, 22.0 ],
					"text" : "prepend kappa"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_height",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 430.0, 290.0, 101.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 356.0, 140.0, 19.0 ],
					"text" : "Summit H (0.1-1.0)",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_height",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 430.0, 312.0, 56.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 356.0, 58.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_height",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.0, 265.0, 87.0, 22.0 ],
					"text" : "loadmess 0.85"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_height",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 430.0, 340.0, 92.0, 22.0 ],
					"text" : "prepend height"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_depth",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 535.0, 290.0, 113.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 386.0, 140.0, 19.0 ],
					"text" : "Basin Depth (0.2-1.2)",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_depth",
					"maxclass" : "flonum",
					"maximum" : 1.2,
					"minimum" : 0.2,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 535.0, 312.0, 56.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 386.0, 58.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_depth",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 535.0, 265.0, 80.0, 22.0 ],
					"text" : "loadmess 0.5"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_depth",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 535.0, 340.0, 92.0, 22.0 ],
					"text" : "prepend depth"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "lbl_blur",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 640.0, 290.0, 118.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 265.0, 416.0, 140.0, 19.0 ],
					"text" : "DBAP Blur (0.08-0.65)",
					"textcolor" : [ 0.85, 0.91, 0.98, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_blur",
					"maxclass" : "flonum",
					"maximum" : 0.65,
					"minimum" : 0.08,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 640.0, 312.0, 56.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 416.0, 58.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_blur",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 640.0, 265.0, 87.0, 22.0 ],
					"text" : "loadmess 0.28"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_blur",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 640.0, 340.0, 92.0, 22.0 ],
					"text" : "prepend blur"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_env",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 750.0, 235.0, 230.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 510.0, 292.0, 250.0, 19.0 ],
					"text" : "Reverse Swell Env Follower (4 Steps)",
					"textcolor" : [ 0.75, 0.95, 0.39, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.02, 0.05, 0.09, 1.0 ],
					"id" : "ui_env_y",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 750.0, 260.0, 180.0, 75.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 510.0, 314.0, 260.0, 88.0 ],
					"setminmax" : [ 0.0, 1.0 ],
					"setstyle" : 1,
					"size" : 4,
					"slidercolor" : [ 0.64, 0.9, 0.21, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_env_y",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 750.0, 210.0, 175.0, 22.0 ],
					"text" : "loadmess 0.16 0.84 0.54 0.24"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_env_y",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 750.0, 342.0, 95.0, 22.0 ],
					"text" : "prepend env_y"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_stepped",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 950.0, 260.0, 55.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 510.0, 410.0, 55.0, 18.0 ],
					"text" : "Stepped",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_stepped",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1010.0, 258.0, 22.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 568.0, 408.0, 20.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_stepped",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1010.0, 232.0, 70.0, 22.0 ],
					"text" : "loadmess 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_stepped",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 950.0, 286.0, 125.0, 22.0 ],
					"text" : "prepend env_stepped"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_ph",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 950.0, 315.0, 85.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 598.0, 410.0, 88.0, 18.0 ],
					"text" : "Swell Pitch<-H",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_ph",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1040.0, 313.0, 22.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 688.0, 408.0, 20.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_ph",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1040.0, 232.0, 70.0, 22.0 ],
					"text" : "loadmess 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_ph",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 950.0, 342.0, 121.0, 22.0 ],
					"text" : "prepend pitch_height"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_rel",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1080.0, 260.0, 80.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 720.0, 410.0, 78.0, 18.0 ],
					"text" : "Swell Rel (s)",
					"textcolor" : [ 0.99, 0.88, 0.28, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_rel",
					"maxclass" : "flonum",
					"maximum" : 4.5,
					"minimum" : 0.2,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1080.0, 282.0, 52.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 800.0, 408.0, 54.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_rel",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1080.0, 232.0, 80.0, 22.0 ],
					"text" : "loadmess 1.8"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_rel",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1080.0, 312.0, 95.0, 22.0 ],
					"text" : "prepend release"
				}

			}
, 			{
				"box" : 				{
					"filename" : "sc_synth_engine.js",
					"id" : "v8_engine",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 10,
					"outlettype" : [ "", "", "", "", "", "", "", "", "", "" ],
					"patching_rect" : [ 260.0, 420.0, 520.0, 22.0 ],
					"saved_object_attributes" : 					{
						"parameter_enable" : 0
					}
,
					"text" : "v8 sc_synth_engine.js",
					"textfile" : 					{
						"filename" : "sc_synth_engine.js",
						"flags" : 0,
						"embed" : 0,
						"autowatch" : 1
					}

				}

			}
, 			{
				"box" : 				{
					"id" : "init_sync_bin",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 790.0, 420.0, 138.0, 22.0 ],
					"text" : "loadmess sync_binaural"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_notein",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "int", "int" ],
					"patching_rect" : [ 40.0, 495.0, 60.0, 22.0 ],
					"text" : "notein"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_pack_midi",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 40.0, 522.0, 65.0, 22.0 ],
					"text" : "pack 0 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_prep_midi",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 40.0, 550.0, 95.0, 22.0 ],
					"text" : "prepend midi_in"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_world",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "jit_matrix", "bang", "" ],
					"patching_rect" : [ 20.0, 595.0, 522.0, 22.0 ],
					"text" : "jit.world spatial_ctx @enable 1 @fps 60 @fsaa 1 @size 720 520 @erase_color 0.02 0.05 0.09 1."
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_cam",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_gl_texture", "" ],
					"patching_rect" : [ 20.0, 628.0, 445.0, 22.0 ],
					"text" : "jit.gl.camera spatial_ctx @position 0. 1.7 2.55 @lookat 0. 0.15 0. @lens_angle 45."
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_handle",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 20.0, 660.0, 290.0, 22.0 ],
					"text" : "jit.gl.handle spatial_ctx @radius 1.4 @auto_rotate 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_node",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "jit_gl_texture", "", "" ],
					"patching_rect" : [ 20.0, 692.0, 230.0, 22.0 ],
					"text" : "jit.gl.node spatial_ctx @name sc_scene"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_mesh",
					"maxclass" : "newobj",
					"numinlets" : 9,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 20.0, 735.0, 667.0, 22.0 ],
					"text" : "jit.gl.mesh sc_scene @draw_mode quad_grid @auto_normals 1 @lighting_enable 1 @smooth_shading 1 @blend_enable 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_part",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 20.0, 775.0, 140.0, 22.0 ],
					"text" : "route pos scale col"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_mult_part",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 20.0, 805.0, 310.0, 22.0 ],
					"text" : "jit.gl.multiple sc_scene 3 @glparams position scale color"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_sphere_part",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 20.0, 835.0, 500.0, 22.0 ],
					"text" : "jit.gl.gridshape sc_scene @shape sphere @dim 12 12 @lighting_enable 1 @blend_enable 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_node",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 350.0, 775.0, 140.0, 22.0 ],
					"text" : "route pos scale col"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_mult_node",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 350.0, 805.0, 310.0, 22.0 ],
					"text" : "jit.gl.multiple sc_scene 3 @glparams position scale color"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_sphere_node",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 350.0, 835.0, 403.0, 22.0 ],
					"text" : "jit.gl.gridshape sc_scene @shape sphere @dim 16 16 @lighting_enable 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "gl_sketch",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 540.0, 735.0, 326.0, 22.0 ],
					"text" : "jit.gl.sketch sc_scene @lighting_enable 0 @blend_enable 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_drop",
					"maxclass" : "newobj",
					"numinlets" : 6,
					"numoutlets" : 6,
					"outlettype" : [ "", "", "", "", "", "" ],
					"patching_rect" : [ 600.0, 480.0, 165.0, 22.0 ],
					"text" : "route rate trig amp dbap buf"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_drop_rate",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 600.0, 515.0, 130.0, 22.0 ],
					"text" : "mc.sig~ 1. @chans 16"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_drop_grv",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "multichannelsignal", "multichannelsignal" ],
					"patching_rect" : [ 600.0, 550.0, 245.0, 22.0 ],
					"text" : "mc.groove~ sc_sample @chans 16 @loop 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_drop_env",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "multichannelsignal", "", "" ],
					"patching_rect" : [ 850.0, 550.0, 140.0, 22.0 ],
					"text" : "mc.line~ 0. @chans 16"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_drop_mul",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 600.0, 588.0, 55.0, 22.0 ],
					"text" : "mc.*~"
				}

			}
, 			{
				"box" : 				{
					"id" : "mcs_drop_dbap",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "multichannelsignal", "" ],
					"patching_rect" : [ 600.0, 622.0, 185.0, 22.0 ],
					"text" : "mcs.matrix~ 16 12 0. @ramp 15"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_coll",
					"maxclass" : "newobj",
					"numinlets" : 6,
					"numoutlets" : 6,
					"outlettype" : [ "", "", "", "", "", "" ],
					"patching_rect" : [ 1005.0, 480.0, 165.0, 22.0 ],
					"text" : "route rate trig amp dbap buf"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_coll_rate",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 1005.0, 515.0, 130.0, 22.0 ],
					"text" : "mc.sig~ 1. @chans 16"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_coll_grv",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "multichannelsignal", "multichannelsignal" ],
					"patching_rect" : [ 1005.0, 550.0, 245.0, 22.0 ],
					"text" : "mc.groove~ sc_sample @chans 16 @loop 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_coll_env",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "multichannelsignal", "", "" ],
					"patching_rect" : [ 1255.0, 550.0, 140.0, 22.0 ],
					"text" : "mc.line~ 0. @chans 16"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_coll_mul",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 1005.0, 588.0, 55.0, 22.0 ],
					"text" : "mc.*~"
				}

			}
, 			{
				"box" : 				{
					"id" : "mcs_coll_dbap",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "multichannelsignal", "" ],
					"patching_rect" : [ 1005.0, 622.0, 185.0, 22.0 ],
					"text" : "mcs.matrix~ 16 12 0. @ramp 15"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_swell",
					"maxclass" : "newobj",
					"numinlets" : 8,
					"numoutlets" : 8,
					"outlettype" : [ "", "", "", "", "", "", "", "" ],
					"patching_rect" : [ 1410.0, 480.0, 250.0, 22.0 ],
					"text" : "route rate trig loop_min loop_max amp lpf buf"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_swell_rate",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 1410.0, 515.0, 145.0, 22.0 ],
					"text" : "mc.sig~ -0.5 @chans 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_swell_grv",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "multichannelsignal", "multichannelsignal" ],
					"patching_rect" : [ 1410.0, 550.0, 323.0, 22.0 ],
					"text" : "mc.groove~ sc_sample @chans 12 @loop 1 @loopinterp 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_swell_lpf",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 1410.0, 588.0, 175.0, 22.0 ],
					"text" : "mc.onepole~ 1200. @chans 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_swell_env",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "multichannelsignal", "", "" ],
					"patching_rect" : [ 1605.0, 588.0, 140.0, 22.0 ],
					"text" : "mc.line~ 0. @chans 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_swell_mul",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 1410.0, 622.0, 55.0, 22.0 ],
					"text" : "mc.*~"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_sum_dc",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 880.0, 675.0, 55.0, 22.0 ],
					"text" : "mc.+~"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_sum_all",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 980.0, 710.0, 55.0, 22.0 ],
					"text" : "mc.+~"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_clip",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 980.0, 745.0, 125.0, 22.0 ],
					"text" : "mc.clip~ -0.95 0.95"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_outmode",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1130.0, 745.0, 110.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 466.0, 110.0, 19.0 ],
					"text" : "Monitor Output",
					"textcolor" : [ 0.49, 0.83, 0.99, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_outmode",
					"items" : [ "Binaural (HRTF)", ",", "Stereo Downmix", ",", "12-ch Studio" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1130.0, 770.0, 125.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 488.0, 130.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_outmode",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1265.0, 770.0, 70.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_out_plus1",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 1130.0, 800.0, 32.0, 22.0 ],
					"text" : "+ 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_out_gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
					"patching_rect" : [ 980.0, 785.0, 95.0, 22.0 ],
					"text" : "mc.gate~ 3 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_bin_unpack",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 12,
					"outlettype" : [ "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal" ],
					"patching_rect" : [ 610.0, 825.0, 180.0, 22.0 ],
					"text" : "mc.unpack~ 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "gen_binaural",
					"maxclass" : "newobj",
					"numinlets" : 12,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patching_rect" : [ 610.0, 862.0, 180.0, 22.0 ],
					"text" : "gen~ sc_binaural_hrtf"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_bin_pack",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 610.0, 898.0, 75.0, 22.0 ],
					"text" : "mc.pack~ 2"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_yaw",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 450.0, 830.0, 85.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 215.0, 466.0, 80.0, 18.0 ],
					"text" : "Head Yaw (°)",
					"textcolor" : [ 0.49, 0.83, 0.99, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_yaw",
					"maxclass" : "flonum",
					"maximum" : 180.0,
					"minimum" : -180.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 450.0, 852.0, 52.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 215.0, 488.0, 56.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_yaw",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 802.0, 73.0, 22.0 ],
					"text" : "loadmess 0."
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_yaw",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 882.0, 111.0, 22.0 ],
					"text" : "prepend head_yaw"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_ext",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 530.0, 830.0, 68.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 298.0, 466.0, 68.0, 18.0 ],
					"text" : "Room Ext",
					"textcolor" : [ 0.49, 0.83, 0.99, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_ext",
					"maxclass" : "flonum",
					"maximum" : 0.45,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 530.0, 852.0, 52.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 298.0, 488.0, 56.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_ext",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 530.0, 802.0, 87.0, 22.0 ],
					"text" : "loadmess 0.14"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_ext",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 530.0, 882.0, 110.0, 22.0 ],
					"text" : "prepend room_ext"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_downmix",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "multichannelsignal" ],
					"patching_rect" : [ 870.0, 840.0, 100.0, 22.0 ],
					"text" : "mc.mixdown~ 2"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_dac_stereo",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 830.0, 935.0, 85.0, 22.0 ],
					"text" : "mc.dac~ 1 2"
				}

			}
, 			{
				"box" : 				{
					"id" : "mc_dac_12ch",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1041.0, 848.0, 210.0, 22.0 ],
					"text" : "mc.dac~ 1 2 3 4 5 6 7 8 9 10 11 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_ezdac",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 790.0, 900.0, 45.0, 45.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 158.0, 482.0, 44.0, 44.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_midi",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 1340.0, 680.0, 95.0, 22.0 ],
					"text" : "route note cc"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_unpack_note",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "int", "int", "int", "int" ],
					"patching_rect" : [ 1320.0, 715.0, 130.0, 22.0 ],
					"text" : "unpack 1 60 100 250"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_makenote",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "float", "float" ],
					"patching_rect" : [ 1320.0, 750.0, 110.0, 22.0 ],
					"text" : "makenote 100 250"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_noteout",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 0,
					"patching_rect" : [ 1320.0, 785.0, 60.0, 22.0 ],
					"text" : "noteout"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_unpack_cc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "int", "int" ],
					"patching_rect" : [ 1470.0, 715.0, 95.0, 22.0 ],
					"text" : "unpack 3 11 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_ctlout",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 0,
					"patching_rect" : [ 1470.0, 785.0, 50.0, 22.0 ],
					"text" : "ctlout"
				}

			}
, 			{
				"box" : 				{
					"id" : "rt_telem",
					"maxclass" : "newobj",
					"numinlets" : 5,
					"numoutlets" : 5,
					"outlettype" : [ "", "", "", "", "" ],
					"patching_rect" : [ 1340.0, 825.0, 202.0, 22.0 ],
					"text" : "route meters status zones waveform"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_meters",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1340.0, 860.0, 210.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 385.0, 466.0, 240.0, 19.0 ],
					"text" : "DBAP Output Bus Activity (12 ch)",
					"textcolor" : [ 0.58, 0.64, 0.72, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.02, 0.05, 0.09, 1.0 ],
					"id" : "ui_meters",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1340.0, 882.0, 220.0, 65.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 385.0, 486.0, 519.0, 68.0 ],
					"setminmax" : [ 0.0, 1.0 ],
					"setstyle" : 1,
					"size" : 12,
					"slidercolor" : [ 0.22, 0.74, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_ring",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 1580.0, 20.0, 145.0, 22.0 ],
					"text" : "buffer~ sc_ring 2000 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_live_0",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 1580.0, 48.0, 155.0, 22.0 ],
					"text" : "buffer~ sc_live_0 2000 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_live_1",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 1580.0, 76.0, 155.0, 22.0 ],
					"text" : "buffer~ sc_live_1 2000 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_live_2",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 1580.0, 104.0, 155.0, 22.0 ],
					"text" : "buffer~ sc_live_2 2000 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "buf_live_3",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 1580.0, 132.0, 155.0, 22.0 ],
					"text" : "buffer~ sc_live_3 2000 1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 11.0,
					"id" : "lbl_live_hdr",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1580.0, 175.0, 430.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 566.0, 440.0, 19.0 ],
					"text" : "LIVE RING BUFFER CAPTURE (Hit a note on Ch 1/2 to capture & cascade)",
					"textcolor" : [ 0.96, 0.45, 0.71, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_src_mode",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1580.0, 205.0, 82.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 592.0, 80.0, 18.0 ],
					"text" : "Source Mode",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_src_mode",
					"items" : [ "File Drop", ",", "Live Ring Input" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1580.0, 228.0, 130.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 100.0, 590.0, 135.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_src_mode",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1580.0, 256.0, 70.0, 22.0 ],
					"text" : "loadmess 0"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_src_mode",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1580.0, 284.0, 129.0, 22.0 ],
					"text" : "prepend source_mode"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_live_en",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1715.0, 284.0, 120.0, 22.0 ],
					"text" : "prepend live_enable"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_thresh",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1850.0, 205.0, 75.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 252.0, 592.0, 75.0, 18.0 ],
					"text" : "Thresh (dB)",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "ui_thresh",
					"maxclass" : "flonum",
					"maximum" : -3.0,
					"minimum" : -60.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1850.0, 228.0, 55.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 328.0, 590.0, 54.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_thresh",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1850.0, 256.0, 84.0, 22.0 ],
					"text" : "loadmess -26."
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_thresh",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1850.0, 284.0, 110.0, 22.0 ],
					"text" : "prepend thresh_db"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_capms",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1970.0, 205.0, 82.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 398.0, 592.0, 82.0, 18.0 ],
					"text" : "Capture (ms)",
					"textcolor" : [ 0.95, 0.97, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_capms",
					"maxclass" : "number",
					"maximum" : 1800,
					"minimum" : 150,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1970.0, 228.0, 55.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 480.0, 590.0, 54.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "init_capms",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1970.0, 256.0, 83.0, 22.0 ],
					"text" : "loadmess 650"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_capms",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1970.0, 284.0, 119.0, 22.0 ],
					"text" : "prepend capture_ms"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_onset_led",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 2100.0, 205.0, 45.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 550.0, 592.0, 42.0, 18.0 ],
					"text" : "Onset",
					"textcolor" : [ 0.98, 0.65, 0.15, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_onset_led",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 2100.0, 228.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 594.0, 589.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.5,
					"id" : "lbl_in_meter",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 2155.0, 205.0, 48.0, 18.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 634.0, 592.0, 48.0, 18.0 ],
					"text" : "Live In",
					"textcolor" : [ 0.43, 0.91, 0.72, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "ui_in_meter",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 2155.0, 228.0, 160.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 684.0, 591.0, 220.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_adc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patching_rect" : [ 1580.0, 330.0, 62.0, 22.0 ],
					"text" : "adc~ 1 2"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_adc_sum",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 1580.0, 360.0, 32.0, 22.0 ],
					"text" : "+~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_adc_half",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 1580.0, 388.0, 45.0, 22.0 ],
					"text" : "*~ 0.5"
				}

			}
, 			{
				"box" : 				{
					"id" : "gen_live_cap",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "signal", "signal", "signal", "signal" ],
					"patching_rect" : [ 1580.0, 422.0, 160.0, 22.0 ],
					"text" : "gen~ sc_live_capture"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj_edge",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "bang", "bang" ],
					"patching_rect" : [ 1580.0, 458.0, 45.0, 22.0 ],
					"text" : "edge~"
				}

			}
, 			{
				"box" : 				{
					"id" : "trig_onset",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "bang", "bang" ],
					"patching_rect" : [ 1580.0, 488.0, 55.0, 22.0 ],
					"text" : "t b b b"
				}

			}
, 			{
				"box" : 				{
					"id" : "snap_vel",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 1650.0, 488.0, 68.0, 22.0 ],
					"text" : "snapshot~"
				}

			}
, 			{
				"box" : 				{
					"id" : "snap_slot",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 1730.0, 488.0, 68.0, 22.0 ],
					"text" : "snapshot~"
				}

			}
, 			{
				"box" : 				{
					"id" : "pack_onset",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1650.0, 522.0, 75.0, 22.0 ],
					"text" : "pack 0 0.5"
				}

			}
, 			{
				"box" : 				{
					"id" : "prep_onset",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1650.0, 552.0, 118.0, 22.0 ],
					"text" : "prepend live_onset"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "trig_rebind", 0 ],
					"source" : [ "buf_sample", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_bin_pack", 1 ],
					"source" : [ "gen_binaural", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_bin_pack", 0 ],
					"source" : [ "gen_binaural", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_edge", 0 ],
					"source" : [ "gen_live_cap", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "snap_slot", 0 ],
					"source" : [ "gen_live_cap", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "snap_vel", 0 ],
					"source" : [ "gen_live_cap", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_node", 0 ],
					"source" : [ "gl_handle", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_sphere_node", 0 ],
					"source" : [ "gl_mult_node", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_sphere_part", 0 ],
					"source" : [ "gl_mult_part", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "gl_world", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_ms", 0 ],
					"source" : [ "info_sample", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_blur", 0 ],
					"source" : [ "init_blur", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_capms", 0 ],
					"source" : [ "init_capms", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_collect_oct", 0 ],
					"source" : [ "init_collect_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_collect_pct", 0 ],
					"source" : [ "init_collect_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_collect_scale", 0 ],
					"source" : [ "init_collect_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_depth", 0 ],
					"source" : [ "init_depth", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_drop_oct", 0 ],
					"source" : [ "init_drop_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_drop_pct", 0 ],
					"source" : [ "init_drop_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_drop_scale", 0 ],
					"source" : [ "init_drop_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_env_y", 0 ],
					"source" : [ "init_env_y", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_ext", 0 ],
					"source" : [ "init_ext", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_gravity", 0 ],
					"source" : [ "init_gravity", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_height", 0 ],
					"source" : [ "init_height", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_kappa", 0 ],
					"source" : [ "init_kappa", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_midi_out", 0 ],
					"source" : [ "init_midi_out", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_outmode", 0 ],
					"source" : [ "init_outmode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_ph", 0 ],
					"source" : [ "init_ph", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_ptrk", 0 ],
					"source" : [ "init_ptrk", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_rel", 0 ],
					"source" : [ "init_rel", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_root", 0 ],
					"source" : [ "init_root", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_src_mode", 0 ],
					"source" : [ "init_src_mode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_stepped", 0 ],
					"source" : [ "init_stepped", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_swell_oct", 0 ],
					"source" : [ "init_swell_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_swell_pct", 0 ],
					"source" : [ "init_swell_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_swell_scale", 0 ],
					"source" : [ "init_swell_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "init_sync_bin", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_thresh", 0 ],
					"source" : [ "init_thresh", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_yaw", 0 ],
					"source" : [ "init_yaw", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_dac_stereo", 0 ],
					"source" : [ "mc_bin_pack", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 11 ],
					"source" : [ "mc_bin_unpack", 11 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 10 ],
					"source" : [ "mc_bin_unpack", 10 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 9 ],
					"source" : [ "mc_bin_unpack", 9 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 8 ],
					"source" : [ "mc_bin_unpack", 8 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 7 ],
					"source" : [ "mc_bin_unpack", 7 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 6 ],
					"source" : [ "mc_bin_unpack", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 5 ],
					"source" : [ "mc_bin_unpack", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 4 ],
					"source" : [ "mc_bin_unpack", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 3 ],
					"source" : [ "mc_bin_unpack", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 2 ],
					"source" : [ "mc_bin_unpack", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 1 ],
					"source" : [ "mc_bin_unpack", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 0 ],
					"source" : [ "mc_bin_unpack", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_out_gate", 1 ],
					"source" : [ "mc_clip", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_mul", 1 ],
					"source" : [ "mc_coll_env", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_mul", 0 ],
					"source" : [ "mc_coll_grv", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mcs_coll_dbap", 0 ],
					"source" : [ "mc_coll_mul", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_grv", 0 ],
					"source" : [ "mc_coll_rate", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_dac_stereo", 0 ],
					"source" : [ "mc_downmix", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_mul", 1 ],
					"source" : [ "mc_drop_env", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_mul", 0 ],
					"source" : [ "mc_drop_grv", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mcs_drop_dbap", 0 ],
					"source" : [ "mc_drop_mul", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_grv", 0 ],
					"source" : [ "mc_drop_rate", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_bin_unpack", 0 ],
					"source" : [ "mc_out_gate", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_downmix", 0 ],
					"source" : [ "mc_out_gate", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "mc_out_gate", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_clip", 0 ],
					"source" : [ "mc_sum_all", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_sum_all", 0 ],
					"source" : [ "mc_sum_dc", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_mul", 1 ],
					"source" : [ "mc_swell_env", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_lpf", 0 ],
					"source" : [ "mc_swell_grv", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_mul", 0 ],
					"source" : [ "mc_swell_lpf", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_sum_all", 1 ],
					"source" : [ "mc_swell_mul", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 0 ],
					"source" : [ "mc_swell_rate", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_sum_dc", 1 ],
					"source" : [ "mcs_coll_dbap", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_sum_dc", 0 ],
					"source" : [ "mcs_drop_dbap", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "msg_burst", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_grv", 0 ],
					"order" : 1,
					"source" : [ "msg_set_buf", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_grv", 0 ],
					"order" : 2,
					"source" : [ "msg_set_buf", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 0 ],
					"order" : 0,
					"source" : [ "msg_set_buf", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_adc_sum", 1 ],
					"source" : [ "obj_adc", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_adc_sum", 0 ],
					"source" : [ "obj_adc", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_live_cap", 0 ],
					"order" : 1,
					"source" : [ "obj_adc_half", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_in_meter", 0 ],
					"order" : 0,
					"source" : [ "obj_adc_half", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_adc_half", 0 ],
					"source" : [ "obj_adc_sum", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "trig_onset", 0 ],
					"source" : [ "obj_edge", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_flow", 0 ],
					"source" : [ "obj_init_flow", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_gl_on", 0 ],
					"source" : [ "obj_init_gl", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_init_seed", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_sinks", 0 ],
					"source" : [ "obj_init_sinks", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_noteout", 1 ],
					"source" : [ "obj_makenote", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_noteout", 0 ],
					"source" : [ "obj_makenote", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_pack_midi", 1 ],
					"source" : [ "obj_notein", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_pack_midi", 0 ],
					"source" : [ "obj_notein", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_out_gate", 0 ],
					"source" : [ "obj_out_plus1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_midi", 0 ],
					"source" : [ "obj_pack_midi", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_scale_xy", 0 ],
					"source" : [ "obj_pack_xy", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_flow", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_fmt", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_midi", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_ms", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "buf_sample", 0 ],
					"source" : [ "obj_prep_replace", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_sinks", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "obj_prep_summit", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_summit", 0 ],
					"source" : [ "obj_scale_xy", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_ctlout", 0 ],
					"source" : [ "obj_unpack_cc", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_ctlout", 1 ],
					"source" : [ "obj_unpack_cc", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_ctlout", 2 ],
					"source" : [ "obj_unpack_cc", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_makenote", 2 ],
					"source" : [ "obj_unpack_note", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_makenote", 1 ],
					"source" : [ "obj_unpack_note", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_makenote", 0 ],
					"source" : [ "obj_unpack_note", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_noteout", 2 ],
					"source" : [ "obj_unpack_note", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_onset", 0 ],
					"source" : [ "pack_onset", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_blur", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_live_cap", 0 ],
					"order" : 0,
					"source" : [ "prep_capms", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"order" : 1,
					"source" : [ "prep_capms", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_collect_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_collect_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_collect_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_depth", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_drop_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_drop_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_drop_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_env_y", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 0 ],
					"source" : [ "prep_ext", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_gravity", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_height", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_kappa", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_live_cap", 0 ],
					"source" : [ "prep_live_en", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_midi_out", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_onset", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_ph", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_ptrk", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_rel", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_root", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_src_mode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_stepped", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_swell_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_swell_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "prep_swell_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_live_cap", 0 ],
					"source" : [ "prep_thresh", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 0 ],
					"source" : [ "prep_yaw", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_env", 0 ],
					"source" : [ "rt_coll", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_grv", 0 ],
					"source" : [ "rt_coll", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_grv", 0 ],
					"source" : [ "rt_coll", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_coll_rate", 0 ],
					"source" : [ "rt_coll", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mcs_coll_dbap", 0 ],
					"source" : [ "rt_coll", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_env", 0 ],
					"source" : [ "rt_drop", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_grv", 0 ],
					"source" : [ "rt_drop", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_grv", 0 ],
					"source" : [ "rt_drop", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_drop_rate", 0 ],
					"source" : [ "rt_drop", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mcs_drop_dbap", 0 ],
					"source" : [ "rt_drop", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_unpack_cc", 0 ],
					"source" : [ "rt_midi", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_unpack_note", 0 ],
					"source" : [ "rt_midi", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_node", 2 ],
					"source" : [ "rt_node", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_node", 1 ],
					"source" : [ "rt_node", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_node", 0 ],
					"source" : [ "rt_node", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_part", 2 ],
					"source" : [ "rt_part", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_part", 1 ],
					"source" : [ "rt_part", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mult_part", 0 ],
					"source" : [ "rt_part", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_env", 0 ],
					"source" : [ "rt_swell", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 0 ],
					"source" : [ "rt_swell", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 2 ],
					"source" : [ "rt_swell", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 1 ],
					"source" : [ "rt_swell", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_grv", 0 ],
					"source" : [ "rt_swell", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_lpf", 1 ],
					"source" : [ "rt_swell", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mc_swell_rate", 0 ],
					"source" : [ "rt_swell", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "lbl_status", 0 ],
					"source" : [ "rt_telem", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "lbl_zones", 0 ],
					"source" : [ "rt_telem", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_meters", 0 ],
					"source" : [ "rt_telem", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_waveform", 0 ],
					"source" : [ "rt_telem", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "pack_onset", 0 ],
					"source" : [ "snap_slot", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "pack_onset", 1 ],
					"source" : [ "snap_vel", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "snap_slot", 0 ],
					"source" : [ "trig_onset", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "snap_vel", 0 ],
					"source" : [ "trig_onset", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ui_onset_led", 0 ],
					"source" : [ "trig_onset", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "info_sample", 0 ],
					"source" : [ "trig_rebind", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "msg_set_buf", 0 ],
					"source" : [ "trig_rebind", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_blur", 0 ],
					"source" : [ "ui_blur", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "msg_burst", 0 ],
					"source" : [ "ui_burst", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_capms", 0 ],
					"source" : [ "ui_capms", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_collect_oct", 0 ],
					"source" : [ "ui_collect_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_collect_pct", 0 ],
					"source" : [ "ui_collect_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_collect_scale", 0 ],
					"source" : [ "ui_collect_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_depth", 0 ],
					"source" : [ "ui_depth", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_drop_oct", 0 ],
					"source" : [ "ui_drop_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_drop_pct", 0 ],
					"source" : [ "ui_drop_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_drop_scale", 0 ],
					"source" : [ "ui_drop_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_replace", 0 ],
					"source" : [ "ui_dropfile", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_env_y", 0 ],
					"source" : [ "ui_env_y", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_ext", 0 ],
					"source" : [ "ui_ext", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_flow", 0 ],
					"source" : [ "ui_flow", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_fmt", 0 ],
					"source" : [ "ui_format", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_world", 0 ],
					"source" : [ "ui_gl_on", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_gravity", 0 ],
					"source" : [ "ui_gravity", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_height", 0 ],
					"source" : [ "ui_height", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_kappa", 0 ],
					"source" : [ "ui_kappa", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "buf_sample", 0 ],
					"source" : [ "ui_load_btn", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_midi_out", 0 ],
					"source" : [ "ui_midi_out", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_out_plus1", 0 ],
					"source" : [ "ui_outmode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_ph", 0 ],
					"source" : [ "ui_ph", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_ptrk", 0 ],
					"source" : [ "ui_ptrk", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_rel", 0 ],
					"source" : [ "ui_rel", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_root", 0 ],
					"source" : [ "ui_root", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "v8_engine", 0 ],
					"source" : [ "ui_seed_btn", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_prep_sinks", 0 ],
					"source" : [ "ui_sinks", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_live_en", 0 ],
					"order" : 0,
					"source" : [ "ui_src_mode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_src_mode", 0 ],
					"order" : 1,
					"source" : [ "ui_src_mode", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_stepped", 0 ],
					"source" : [ "ui_stepped", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_pack_xy", 1 ],
					"source" : [ "ui_summit_xy", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj_pack_xy", 0 ],
					"source" : [ "ui_summit_xy", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_swell_oct", 0 ],
					"source" : [ "ui_swell_oct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_swell_pct", 0 ],
					"source" : [ "ui_swell_pct", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_swell_scale", 0 ],
					"source" : [ "ui_swell_scale", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_thresh", 0 ],
					"source" : [ "ui_thresh", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "prep_yaw", 0 ],
					"source" : [ "ui_yaw", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gen_binaural", 0 ],
					"source" : [ "v8_engine", 9 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_mesh", 0 ],
					"source" : [ "v8_engine", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "gl_sketch", 0 ],
					"source" : [ "v8_engine", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_coll", 0 ],
					"source" : [ "v8_engine", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_drop", 0 ],
					"source" : [ "v8_engine", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_midi", 0 ],
					"source" : [ "v8_engine", 7 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_node", 0 ],
					"source" : [ "v8_engine", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_part", 0 ],
					"source" : [ "v8_engine", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_swell", 0 ],
					"source" : [ "v8_engine", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rt_telem", 0 ],
					"source" : [ "v8_engine", 8 ]
				}

			}
 ],
		"dependency_cache" : [ 			{
				"name" : "sc_binaural_hrtf.gendsp",
				"bootpath" : "~/SpatialCascades_Synth_Max9-v5",
				"patcherrelativepath" : ".",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "sc_live_capture.gendsp",
				"bootpath" : "~/SpatialCascades_Synth_Max9-v5",
				"patcherrelativepath" : ".",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "sc_synth_engine.js",
				"bootpath" : "~/SpatialCascades_Synth_Max9-v5",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
 ],
		"autosave" : 0,
		"bgcolor" : [ 0.03, 0.07, 0.12, 1.0 ],
		"editing_bgcolor" : [ 0.05, 0.09, 0.15, 1.0 ]
	}

}
