// SPDX-License-Identifier: MIT
// LeftRight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by zhmy; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_black: vec4<f32> = vec4(0f);

const glt_boundMin: vec2<f32> = vec2<f32>(0f, 0f);

const glt_boundMax: vec2<f32> = vec2<f32>(1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_inBounds(p_4: vec2<f32>) -> bool {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    let _e11 = p_5;
    return (all((glt_boundMin < _e8)) && all((_e11 < glt_boundMax)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var spfr: vec2<f32>;
    var spto: vec2<f32> = vec2(-1f);
    var size: f32;

    uv_1 = uv;
    let _e15 = glt_progress;
    size = mix(1f, 3f, (_e15 * 0.2f));
    let _e20 = uv_1;
    let _e27 = size;
    let _e28 = size;
    spto = (((_e20 + vec2<f32>(-0.5f, -0.5f)) * vec2<f32>(_e27, _e28)) + vec2<f32>(0.5f, 0.5f));
    let _e35 = uv_1;
    let _e37 = glt_progress;
    spfr = (_e35 - vec2<f32>((1f - _e37), 0f));
    let _e42 = spfr;
    let _e43 = glt_inBounds(_e42);
    if _e43 {
        {
            let _e44 = spfr;
            let _e45 = glt_getToColor(_e44);
            return _e45;
        }
    } else {
        let _e46 = spto;
        let _e47 = glt_inBounds(_e46);
        if _e47 {
            {
                let _e48 = spto;
                let _e49 = glt_getFromColor(_e48);
                let _e51 = glt_progress;
                return (_e49 * (1f - _e51));
            }
        } else {
            {
                return glt_black;
            }
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
