// SPDX-License-Identifier: MIT
// Rolls from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Mark Craig; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_type_6: i32 = 0i;

const glt_RotDown: bool = false;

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
    var theta: f32;
    var c1_: f32;
    var s1_: f32;
    var iResolution: vec2<f32>;
    var uvi: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;
    var uv2_: vec2<f32>;

    uv_1 = uv;
    let _e10 = glt_ratio;
    iResolution = vec2<f32>(_e10, 1f);
    if true {
        {
            if glt_RotDown {
                local = 3.1415927f;
            } else {
                local = -3.1415927f;
            }
            let _e22 = local;
            let _e25 = glt_progress;
            theta = ((_e22 / 2f) * _e25);
            let _e29 = uv_1;
            uvi.x = (1f - _e29.x);
            let _e33 = uv_1;
            uvi.y = _e33.y;
        }
    } else {
        if false {
            {
                if glt_RotDown {
                    local_1 = 3.1415927f;
                } else {
                    local_1 = -3.1415927f;
                }
                let _e42 = local_1;
                let _e45 = glt_progress;
                theta = ((_e42 / 2f) * _e45);
                let _e47 = uv_1;
                uvi = _e47;
            }
        } else {
            if false {
                {
                    if glt_RotDown {
                        local_2 = -3.1415927f;
                    } else {
                        local_2 = 3.1415927f;
                    }
                    let _e55 = local_2;
                    let _e58 = glt_progress;
                    theta = ((_e55 / 2f) * _e58);
                    let _e61 = uv_1;
                    uvi.x = _e61.x;
                    let _e65 = uv_1;
                    uvi.y = (1f - _e65.y);
                }
            } else {
                if false {
                    {
                        if glt_RotDown {
                            local_3 = -3.1415927f;
                        } else {
                            local_3 = 3.1415927f;
                        }
                        let _e75 = local_3;
                        let _e78 = glt_progress;
                        theta = ((_e75 / 2f) * _e78);
                        let _e81 = uv_1;
                        uvi = (vec2(1f) - _e81);
                    }
                }
            }
        }
    }
    let _e84 = theta;
    c1_ = cos(_e84);
    let _e86 = theta;
    s1_ = sin(_e86);
    let _e90 = uvi;
    let _e92 = iResolution;
    let _e95 = c1_;
    let _e97 = uvi;
    let _e99 = iResolution;
    let _e102 = s1_;
    uv2_.x = (((_e90.x * _e92.x) * _e95) - ((_e97.y * _e99.y) * _e102));
    let _e106 = uvi;
    let _e108 = iResolution;
    let _e111 = s1_;
    let _e113 = uvi;
    let _e115 = iResolution;
    let _e118 = c1_;
    uv2_.y = (((_e106.x * _e108.x) * _e111) + ((_e113.y * _e115.y) * _e118));
    let _e121 = uv2_;
    let _e125 = uv2_;
    let _e127 = iResolution;
    let _e131 = uv2_;
    let _e136 = uv2_;
    let _e138 = iResolution;
    if ((((_e121.x >= 0f) && (_e125.x <= _e127.x)) && (_e131.y >= 0f)) && (_e136.y <= _e138.y)) {
        {
            let _e142 = uv2_;
            let _e143 = iResolution;
            uv2_ = (_e142 / _e143);
            if true {
                {
                    let _e150 = uv2_;
                    uv2_.x = (1f - _e150.x);
                }
            } else {
                if false {
                    {
                        let _e158 = uv2_;
                        uv2_.y = (1f - _e158.y);
                    }
                } else {
                    if false {
                        {
                            let _e165 = uv2_;
                            uv2_ = (vec2(1f) - _e165);
                        }
                    }
                }
            }
            let _e168 = uv2_;
            let _e169 = glt_getFromColor(_e168);
            return _e169;
        }
    }
    let _e170 = uv_1;
    let _e171 = glt_getToColor(_e170);
    return _e171;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
