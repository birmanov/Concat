// SPDX-License-Identifier: MIT
// Slides from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Mark Craig; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_type_5: i32 = 0i;

const glt_In: bool = false;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var uv0_: vec2<f32>;
    var local: f32;
    var rad: f32;
    var xc1_: f32;
    var yc1_: f32;
    var uv2_: vec2<f32>;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    uv0_ = _e7;
    if glt_In {
        let _e9 = glt_progress;
        local = _e9;
    } else {
        let _e11 = glt_progress;
        local = (1f - _e11);
    }
    let _e14 = local;
    rad = _e14;
    if true {
        {
            let _e22 = rad;
            xc1_ = (0.5f - (_e22 / 2f));
            yc1_ = 0f;
        }
    } else {
        if false {
            {
                let _e31 = rad;
                xc1_ = (1f - _e31);
                let _e34 = rad;
                yc1_ = (0.5f - (_e34 / 2f));
            }
        } else {
            if false {
                {
                    let _e42 = rad;
                    xc1_ = (0.5f - (_e42 / 2f));
                    let _e47 = rad;
                    yc1_ = (1f - _e47);
                }
            } else {
                if false {
                    {
                        xc1_ = 0f;
                        let _e54 = rad;
                        yc1_ = (0.5f - (_e54 / 2f));
                    }
                } else {
                    if false {
                        {
                            let _e62 = rad;
                            xc1_ = (1f - _e62);
                            yc1_ = 0f;
                        }
                    } else {
                        if false {
                            {
                                let _e69 = rad;
                                xc1_ = (1f - _e69);
                                let _e72 = rad;
                                yc1_ = (1f - _e72);
                            }
                        } else {
                            if false {
                                {
                                    xc1_ = 0f;
                                    let _e79 = rad;
                                    yc1_ = (1f - _e79);
                                }
                            } else {
                                if false {
                                    {
                                        xc1_ = 0f;
                                        yc1_ = 0f;
                                    }
                                } else {
                                    if false {
                                        {
                                            let _e90 = rad;
                                            xc1_ = (0.5f - (_e90 / 2f));
                                            let _e95 = rad;
                                            yc1_ = (0.5f - (_e95 / 2f));
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    let _e101 = uv_1;
    uv_1.y = (1f - _e101.y);
    let _e105 = uv_1;
    let _e107 = xc1_;
    let _e109 = uv_1;
    let _e111 = xc1_;
    let _e112 = rad;
    let _e116 = uv_1;
    let _e118 = yc1_;
    let _e121 = uv_1;
    let _e123 = yc1_;
    let _e124 = rad;
    if ((((_e105.x >= _e107) && (_e109.x <= (_e111 + _e112))) && (_e116.y >= _e118)) && (_e121.y <= (_e123 + _e124))) {
        {
            let _e128 = uv_1;
            let _e130 = xc1_;
            let _e132 = rad;
            let _e135 = uv_1;
            let _e137 = yc1_;
            let _e139 = rad;
            uv2_ = vec2<f32>(((_e128.x - _e130) / _e132), (1f - ((_e135.y - _e137) / _e139)));
            if glt_In {
                let _e143 = uv2_;
                let _e144 = glt_getToColor(_e143);
                local_1 = _e144;
            } else {
                let _e145 = uv2_;
                let _e146 = glt_getFromColor(_e145);
                local_1 = _e146;
            }
            let _e148 = local_1;
            return _e148;
        }
    }
    if glt_In {
        let _e149 = uv0_;
        let _e150 = glt_getFromColor(_e149);
        local_2 = _e150;
    } else {
        let _e151 = uv0_;
        let _e152 = glt_getToColor(_e151);
        local_2 = _e152;
    }
    let _e154 = local_2;
    return _e154;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
