// SPDX-License-Identifier: MIT
// Comb from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strips: i32 = 10i;

const glt_vertical: bool = false;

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
    var local: f32;
    var a: f32;
    var local_1: f32;
    var b: f32;
    var local_2: f32;
    var dir: f32;
    var t: f32;
    var fa: f32;
    var local_3: vec2<f32>;
    var ta: f32;
    var local_4: vec2<f32>;

    uv_1 = uv;
    if glt_vertical {
        let _e7 = uv_1;
        local = _e7.y;
    } else {
        let _e9 = uv_1;
        local = _e9.x;
    }
    let _e12 = local;
    a = _e12;
    if glt_vertical {
        let _e14 = uv_1;
        local_1 = _e14.x;
    } else {
        let _e16 = uv_1;
        local_1 = _e16.y;
    }
    let _e19 = local_1;
    b = _e19;
    let _e21 = b;
    let _e25 = floor((_e21 * 10f));
    if ((_e25 - (floor((_e25 / 2f)) * 2f)) < 0.5f) {
        local_2 = 1f;
    } else {
        local_2 = -1f;
    }
    let _e37 = local_2;
    dir = _e37;
    let _e39 = glt_progress;
    let _e40 = glt_progress;
    let _e41 = glt_progress;
    let _e45 = glt_progress;
    t = mix(_e39, ((_e40 * _e41) * (3f - (2f * _e45))), 0.6f);
    let _e52 = a;
    let _e53 = dir;
    let _e54 = t;
    fa = (_e52 - (_e53 * _e54));
    let _e58 = fa;
    let _e61 = fa;
    if ((_e58 >= 0f) && (_e61 <= 1f)) {
        {
            if glt_vertical {
                let _e65 = b;
                let _e66 = fa;
                local_3 = vec2<f32>(_e65, _e66);
            } else {
                let _e68 = fa;
                let _e69 = b;
                local_3 = vec2<f32>(_e68, _e69);
            }
            let _e72 = local_3;
            let _e73 = glt_getFromColor(_e72);
            return _e73;
        }
    }
    let _e74 = fa;
    let _e75 = dir;
    ta = (_e74 + _e75);
    if glt_vertical {
        let _e78 = b;
        let _e79 = ta;
        local_4 = vec2<f32>(_e78, _e79);
    } else {
        let _e81 = ta;
        let _e82 = b;
        local_4 = vec2<f32>(_e81, _e82);
    }
    let _e85 = local_4;
    let _e86 = glt_getToColor(_e85);
    return _e86;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
