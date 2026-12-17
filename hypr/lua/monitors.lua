hl.monitor({
    output            = "",
    mode              = "2560x1440@240",
    position          = "auto",
    scale             = "auto",
    vrr               = 0,
    bitdepth          = 10,
    cm                = "hdr",
    sdr_min_luminance = 0,
    sdrbrightness     = 1.2,
    sdrsaturation     = 1.0,
})

hl.config({
    render = {
        cm_sdr_eotf = "gamma22"
    }
})
