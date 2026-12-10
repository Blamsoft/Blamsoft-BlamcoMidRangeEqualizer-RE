-- Blamco Mid-Range Equalizer Properties Script
-- Copyright 2019 Blamsoft, Inc.
format_version = "1.0"

custom_properties = jbox.property_set{
    document_owner = {
        properties = {
            lf_frequency = jbox.number{
                property_tag = 0,
                default = 2,
                steps = 5,
                ui_name = jbox.ui_text("Low Frequency Select"),
                ui_type = jbox.ui_selector{
                    jbox.ui_text("200 Hz"),
                    jbox.ui_text("300 Hz"),
                    jbox.ui_text("500 Hz"),
                    jbox.ui_text("700 Hz"),
                    jbox.ui_text("1000 Hz"),
                },
            },
            lf_peak = jbox.number{
                property_tag = 1,
                default = 0,
                ui_name = jbox.ui_text("Low Frequency Peak"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 10,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            mf_frequency = jbox.number{
                property_tag = 2,
                default = 5,
                steps = 11,
                ui_name = jbox.ui_text("Mid Frequency Select"),
                ui_type = jbox.ui_selector{
                    jbox.ui_text("200 Hz"),
                    jbox.ui_text("300 Hz"),
                    jbox.ui_text("500 Hz"),
                    jbox.ui_text("700 Hz"),
                    jbox.ui_text("1 kHz"),
                    jbox.ui_text("1.5 kHz"),
                    jbox.ui_text("2 kHz"),
                    jbox.ui_text("3 kHz"),
                    jbox.ui_text("4 kHz"),
                    jbox.ui_text("5 kHz"),
                    jbox.ui_text("7 kHz"),
                },
            },
            mf_dip = jbox.number{
                property_tag = 3,
                default = 0,
                ui_name = jbox.ui_text("Mid Frequency Dip"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 10,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            hf_frequency = jbox.number{
                property_tag = 4,
                default = 2,
                steps = 5,
                ui_name = jbox.ui_text("High Frequency Select"),
                ui_type = jbox.ui_selector{
                    jbox.ui_text("1.5 kHz"),
                    jbox.ui_text("2 kHz"),
                    jbox.ui_text("3 kHz"),
                    jbox.ui_text("4 kHz"),
                    jbox.ui_text("5 kHz"),
                },
            },
            hf_peak = jbox.number{
                property_tag = 5,
                default = 0,
                ui_name = jbox.ui_text("High Frequency Peak"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 10,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            drive_pre = jbox.number{
                property_tag = 6,
                default = 0,
                steps = 2,
                ui_name = jbox.ui_text("Drive Pre-EQ"),
                ui_type = jbox.ui_selector{
                    jbox.ui_text("Post"),
                    jbox.ui_text("Pre"),
                },
            },
            drive = jbox.number{
                property_tag = 7,
                default = 0,
                ui_name = jbox.ui_text("Drive"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 10,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=1},
                    },
                },
            },
            gain = jbox.number{
                property_tag = 8,
                default = 0.5,
                ui_name = jbox.ui_text("Gain"),
                ui_type = jbox.ui_linear{
                    min = -12,
                    max = 12,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0 dB"), base=1, default=true}, decimals=1},
                    },
                },
            },
        },
    },
    rtc_owner = {
        properties = {
            instance = jbox.native_object{
                property_tag = 9,
                default = {"Instance", {}}
            },
            native_object = jbox.native_object{
                property_tag = 10,
            },
        }
    },
    rt_owner = {
        properties = {
            lamp = jbox.number{
                property_tag = 11,
                default = 0,
                ui_name = jbox.ui_text("Lamp"),
                ui_type = jbox.ui_linear{
                    min = 0,
                    max = 15,
                    units = {
                        {min_value=0, unit = {template=jbox.ui_text("^0"), base=1, default=true}, decimals=0},
                    },
                },
            },
        }
    }
}

midi_implementation_chart = {
    midi_cc_chart = {
        [4] = "/custom_properties/drive_pre",
        [5] = "/custom_properties/drive",
        [7] = "/custom_properties/gain",
    }
}

remote_implementation_chart = {
    ["/custom_properties/lf_frequency"] = { internal_name = "Low Frequency Select", short_ui_name = jbox.ui_text("LFSel"), shortest_ui_name = jbox.ui_text("LFS")},
    ["/custom_properties/lf_peak"] = { internal_name = "Low Frequency Peak", short_ui_name = jbox.ui_text("LFPeak"), shortest_ui_name = jbox.ui_text("LFP")},
    ["/custom_properties/mf_frequency"] = { internal_name = "Mid Frequency Select", short_ui_name = jbox.ui_text("MFSel"), shortest_ui_name = jbox.ui_text("MFS")},
    ["/custom_properties/mf_dip"] = { internal_name = "Mid Frequency Dip", short_ui_name = jbox.ui_text("MFDip"), shortest_ui_name = jbox.ui_text("MFD")},
    ["/custom_properties/hf_frequency"] = { internal_name = "High Frequency Select", short_ui_name = jbox.ui_text("HFSel"), shortest_ui_name = jbox.ui_text("HFS")},
    ["/custom_properties/hf_peak"] = { internal_name = "High Frequency Peak", short_ui_name = jbox.ui_text("HFPeak"), shortest_ui_name = jbox.ui_text("HFP")},
    ["/custom_properties/drive_pre"] = { internal_name = "Drive Pre-EQ", short_ui_name = jbox.ui_text("Drv Pre"), shortest_ui_name = jbox.ui_text("DrvP")},
    ["/custom_properties/drive"] = { internal_name = "Drive", short_ui_name = jbox.ui_text("Drive"), shortest_ui_name = jbox.ui_text("Driv")},
    ["/custom_properties/gain"] = { internal_name = "Gain", short_ui_name = jbox.ui_text("Gain"), shortest_ui_name = jbox.ui_text("Gain")},
}

ui_groups = {
}

audio_inputs = {
    audio_in_l = jbox.audio_input{
        ui_name = jbox.ui_text("Audio Input Left")
    },
    audio_in_r = jbox.audio_input{
        ui_name = jbox.ui_text("Audio Input Right")
    },
}

audio_outputs = {
    audio_out_l = jbox.audio_output{
        ui_name = jbox.ui_text("Audio Output Left")
    },
    audio_out_r = jbox.audio_output{
        ui_name = jbox.ui_text("Audio Output Right")
    },
}

cv_inputs = {
}

cv_outputs = {
}

jbox.add_stereo_audio_routing_pair{
    left = "/audio_inputs/audio_in_l",
    right = "/audio_inputs/audio_in_r",
}

jbox.add_stereo_audio_routing_pair{
    left = "/audio_outputs/audio_out_l",
    right = "/audio_outputs/audio_out_r",
}

jbox.add_stereo_effect_routing_hint{
    type = "true_stereo",
    left_input = "/audio_inputs/audio_in_l",
    right_input = "/audio_inputs/audio_in_r",
    left_output = "/audio_outputs/audio_out_l",
    right_output = "/audio_outputs/audio_out_r",
}

jbox.add_stereo_audio_routing_target{
    signal_type = "normal",
    left = "/audio_inputs/audio_in_l",
    right = "/audio_inputs/audio_in_r",
    auto_route_enable = true,
}

jbox.add_stereo_audio_routing_target{
    signal_type = "normal",
    left = "/audio_outputs/audio_out_l",
    right = "/audio_outputs/audio_out_r",
    auto_route_enable = true,
}

jbox.set_effect_auto_bypass_routing {
    {"/audio_inputs/audio_in_l", "/audio_outputs/audio_out_l"},
    {"/audio_inputs/audio_in_r", "/audio_outputs/audio_out_r"},
}


