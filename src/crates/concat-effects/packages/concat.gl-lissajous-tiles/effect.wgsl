// SPDX-License-Identifier: MIT
// LissajousTiles from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Boundless <info@boundless-beta.com>; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_speed: f32 = 0.5f;

const glt_freq: vec2<f32> = vec2<f32>(2f, 3f);

const glt_offset: f32 = 2f;

const glt_zoom: f32 = 0.8f;

const glt_fade: f32 = 3f;

const glt_grid: vec2<f32> = vec2<f32>(10f, 10f);

const glt_TAU: f32 = 6.2831855f;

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
    var p_4: f32;
    var jBig: f32 = 9f;
    var iBig: f32;
    var i: f32;
    var j: f32;
    var k: f32;
    var uv0_: vec2<f32>;
    var tileMix: f32;

    uv_1 = uv;
    let _e19 = glt_progress;
    p_4 = (1f - pow((1f - smoothstep(0f, 1f, (1f - abs((1f - (2f * _e19)))))), 3f));
    loop {
        let _e36 = jBig;
        if !((_e36 >= 0f)) {
            break;
        }
        {
            iBig = 9f;
            loop {
                let _e49 = iBig;
                if !((_e49 >= 0f)) {
                    break;
                }
                {
                    let _e56 = iBig;
                    i = (_e56 / 10f);
                    let _e62 = jBig;
                    j = (_e62 / 10f);
                    let _e68 = i;
                    let _e73 = j;
                    k = ((_e68 / 10f) + _e73);
                    let _e76 = uv_1;
                    let _e77 = i;
                    let _e78 = j;
                    let _e95 = k;
                    let _e101 = glt_progress;
                    let _e107 = k;
                    let _e113 = glt_progress;
                    uv0_ = ((((_e76 + vec2<f32>(_e77, _e78)) - vec2(0.5f)) + vec2<f32>(0.05f, 0.05f)) + ((vec2<f32>(cos((((_e95 * glt_TAU) * 2f) + ((_e101 * 6f) * glt_speed))), sin((((_e107 * glt_TAU) * 3f) + (((_e113 * 6f) * 3f) * glt_speed)))) * glt_zoom) / vec2(2f)));
                    let _e130 = uv_1;
                    let _e131 = uv0_;
                    let _e132 = p_4;
                    uv0_ = mix(_e130, _e131, vec2(_e132));
                    let _e135 = uv0_;
                    let _e137 = i;
                    let _e139 = uv0_;
                    let _e141 = i;
                    let _e150 = uv0_;
                    let _e152 = j;
                    let _e155 = uv0_;
                    let _e157 = j;
                    if ((((_e135.x >= _e137) && (_e139.x < (_e141 + 0.1f))) && (_e150.y >= _e152)) && (_e155.y < (_e157 + 0.1f))) {
                        {
                            let _e166 = glt_progress;
                            let _e172 = glt_progress;
                            let _e176 = k;
                            tileMix = clamp((((_e166 * (8f * _e172)) - glt_fade) + (_e176 * glt_fade)), 0f, 1f);
                            let _e183 = uv0_;
                            let _e184 = glt_getFromColor(_e183);
                            let _e185 = uv0_;
                            let _e186 = glt_getToColor(_e185);
                            let _e187 = tileMix;
                            return mix(_e184, _e186, vec4(_e187));
                        }
                    }
                }
                continuing {
                    let _e53 = iBig;
                    iBig = (_e53 - 1f);
                }
            }
        }
        continuing {
            let _e40 = jBig;
            jBig = (_e40 - 1f);
        }
    }
    return vec4(0f);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
