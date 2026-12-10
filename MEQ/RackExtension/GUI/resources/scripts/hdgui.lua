-- Boo Hoo GUI Script
-- Copyright 2019 Blamsoft, Inc.
format_version = "1.0"

front = jbox.panel{
	graphics= { main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/gui/Device_Name",
			},
		},
		-- Patch Browser
		jbox.patch_browse_group{
			graphics={
				main_node="/root/gui/Main_Panel/Patch_Browse_Group",
			},
		},
		jbox.patch_name{
			graphics={
				main_node="/root/gui/Main_Panel/Patch_Display",
				boundaries={left=-32, right=32, bottom=-4, top=4}
			},
			text_style = "Small LCD font",
			fg_color = {0.9*255, 0.9*50, 0.9*25, 255},
			loader_alt_color = {0,0,0},
			center = true,
		},
		-- Bypass
		jbox.sequence_fader{
			graphics={
				main_node="/root/gui/Bypass/Bypass/Fader_Bypass/Handle",
			},
			value="/custom_properties/builtin_onoffbypass",
			-- ui_selector_text = "Off"
			-- ui_selector_text = "On"
			-- ui_selector_text = "Bypass"
			-- crossfade = 200 ms
		},
		-- Knobs
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/LF_Frequency_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/lf_frequency",
			-- ui_name = "Low Frequency Select"
			-- short_ui_name = "LFSel"
			-- shortest_ui_name = "LFS"
			-- ui_selector_text = "200 Hz"
			-- ui_selector_text = "300 Hz"
			-- ui_selector_text = "500 Hz"
			-- ui_selector_text = "700 Hz"
			-- ui_selector_text = "1000 Hz"
			-- default = 2
			-- midi_cc = remote_only
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/LF_Peak_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/lf_peak",
			-- ui_name = "Low Frequency Peak"
			-- short_ui_name = "LFPeak"
			-- shortest_ui_name = "LFP"
			-- min = 0
			-- max = 10
			-- default = 0
			-- decimals = 1
			-- midi_cc = remote_only
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/MF_Frequency_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/mf_frequency",
			-- ui_name = "Mid Frequency Select"
			-- short_ui_name = "MFSel"
			-- shortest_ui_name = "MFS"
			-- ui_selector_text = "200 Hz"
			-- ui_selector_text = "300 Hz"
			-- ui_selector_text = "500 Hz"
			-- ui_selector_text = "700 Hz"
			-- ui_selector_text = "1 kHz"
			-- ui_selector_text = "1.5 kHz"
			-- ui_selector_text = "2 kHz"
			-- ui_selector_text = "3 kHz"
			-- ui_selector_text = "4 kHz"
			-- ui_selector_text = "5 kHz"
			-- ui_selector_text = "7 kHz"
			-- default = 5
			-- midi_cc = remote_only
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/MF_Dip_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/mf_dip",
			-- ui_name = "Mid Frequency Dip"
			-- short_ui_name = "MFDip"
			-- shortest_ui_name = "MFD"
			-- min = 0
			-- max = 10
			-- default = 0
			-- decimals = 1
			-- midi_cc = remote_only
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/HF_Frequency_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/hf_frequency",
			-- ui_name = "High Frequency Select"
			-- short_ui_name = "HFSel"
			-- shortest_ui_name = "HFS"
			-- ui_selector_text = "1.5 kHz"
			-- ui_selector_text = "2 kHz"
			-- ui_selector_text = "3 kHz"
			-- ui_selector_text = "4 kHz"
			-- ui_selector_text = "5 kHz"
			-- default = 2
			-- midi_cc = remote_only
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/HF_Peak_Knob",
				boundaries={left=-20, right=20, bottom=-25, top=20},
				hit_boundaries={left=-20, right=20, bottom=-20, top=20},
			},
			value="/custom_properties/hf_peak",
			-- ui_name = "High Frequency Peak"
			-- short_ui_name = "HFPeak"
			-- shortest_ui_name = "HFP"
			-- min = 0
			-- max = 10
			-- default = 0
			-- decimals = 1
			-- midi_cc = remote_only
		},
		-- Drive
		jbox.sequence_fader{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/Drive_Pre_Switch",
				boundaries={left=-6, right=6, bottom=-10, top=10},
				hit_boundaries={left=-6, right=6, bottom=-10, top=10},
			},
			value = "/custom_properties/drive_pre",
			-- ui_name = "Drive Pre-EQ"
			-- short_ui_name = "Drv Pre"
			-- shortest_ui_name = "DrvP"
			-- ui_selector_text = "Post"
			-- ui_selector_text = "Pre"
			-- default = 0
			-- crossfade = 200 ms
		},
		jbox.analog_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/Drive_Knob",
				boundaries={left=-12, right=12, bottom=-16, top=12},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value = "/custom_properties/drive",
			-- ui_name = "Drive"
			-- short_ui_name = "Drive"
			-- shortest_ui_name = "Driv"
			-- min = 0
			-- max = 10
			-- default = 0
			-- decimals = 1
			-- iir = 0.01
		},
		jbox.zero_snap_knob{
			graphics={
				main_node="/root/gui/Main_Panel/Knobs/Gain_Knob",
				boundaries={left=-12, right=12, bottom=-16, top=12},
				hit_boundaries={left=-12, right=12, bottom=-12, top=12},
			},
			value="/custom_properties/gain",
			-- ui_name = "Gain"
			-- short_ui_name = "Gain"
			-- shortest_ui_name = "Gain"
			-- min = -12
			-- max = 12
			-- default = 0
			-- decimals = 1
			-- iir = 0.01
			-- units = "dB"
		},
		-- Lamp
		jbox.sequence_meter{
			graphics={
				main_node="/root/gui/Main_Panel/Lamp",
			},
			value="/custom_properties/lamp",
			-- ui_name = "Lamp"
			-- min = 0
			-- max = 15
			-- decimals = 0
			-- rt_owner = true
		},
		-- ui_group = "none"
        --jbox.native_object{
			-- value="/custom_properties/native_object",
		--},
	},
}

back = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/Device_Name",
			},
		},
		-- Connections
		jbox.audio_input_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_In_L",
			},
			socket = "/audio_inputs/audio_in_l",
			-- ui_name = "Audio Input Left"
		},
		jbox.audio_input_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_In_R",
			},
			socket = "/audio_inputs/audio_in_r",
			-- ui_name = "Audio Input Right"
		},
		jbox.audio_output_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_Out_L",
			},
			socket = "/audio_outputs/audio_out_l",
			-- ui_name = "Audio Output Left"
		},
		jbox.audio_output_socket{
			graphics={
				main_node="/root/Sockets/Audio_Sockets/Audio_Out_R",
			},
			socket = "/audio_outputs/audio_out_r",
			-- ui_name = "Audio Output Right"
		},
		-- Placeholder
		jbox.placeholder{
			graphics={
				main_node="/root/Placeholder",
			},
		},
	}
}

folded_front = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/gui/Device_Name",
			},
		},
		-- Patch Browser
		jbox.patch_browse_group{
			graphics={
				main_node="/root/gui/Patch_Browse_Group",
			},
		},
		jbox.patch_name{
			graphics={
				main_node="/root/gui/Patch_Display",
				boundaries={left=-32, right=32, bottom=-4, top=4}
			},
			text_style = "Small LCD font",
			fg_color = {0.9*255, 0.9*50, 0.9*25, 255},
			loader_alt_color = {0,0,0},
			center = true,
		},
		-- Bypass
		jbox.sequence_fader{
			graphics={
				main_node="/root/gui/Bypass/Bypass/Fader_Bypass/Handle",
			},
			value="/custom_properties/builtin_onoffbypass",
		},
	}
}

folded_back = jbox.panel{
	graphics={ main_node="/root/Panel" },
	widgets = {
		-- Device Name
		jbox.device_name{
			graphics={
				main_node="/root/Device_Name",
			},
		},
	},
	cable_origin = { main_node="/root/Cable_Origin" }
}


































































