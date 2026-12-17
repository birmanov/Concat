// SPDX-License-Identifier: MIT
// ZoomWipeRight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Handk; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_zoom_quickness: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zoom(uv: vec2<f32>, amount: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var amount_1: f32;

    uv_1 = uv;
    amount_1 = amount;
    let _e8 = amount_1;
    if (_e8 < 0.5f) {
        let _e12 = uv_1;
        let _e17 = amount_1;
        return (vec2(0.5f) + ((_e12 - vec2(0.5f)) * (1f - _e17)));
    } else {
        let _e23 = uv_1;
        let _e27 = amount_1;
        return (vec2(0.5f) + ((_e23 - vec2(0.5f)) * _e27));
    }
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var nQuick: f32 = 0.5f;
    var c: vec4<f32>;
    var p_4: vec2<f32>;
    var d: vec4<f32>;
    var e: vec4<f32>;
    var f: vec4<f32>;

    uv_3 = uv_2;
    let _e11 = glt_progress;
    if (_e11 < 0.5f) {
        {
            let _e14 = uv_3;
            let _e16 = nQuick;
            let _e17 = glt_progress;
            let _e19 = glt_zoom(_e14, smoothstep(0f, _e16, _e17));
            let _e20 = glt_getFromColor(_e19);
            let _e21 = uv_3;
            let _e22 = glt_getToColor(_e21);
            let _e24 = glt_progress;
            c = mix(_e20, _e22, vec4(step(0.5f, _e24)));
            let _e29 = c;
            return _e29;
        }
    } else {
        {
            let _e30 = uv_3;
            p_4 = (_e30.xy / vec2(1f));
            let _e37 = p_4;
            let _e38 = glt_getFromColor(_e37);
            d = _e38;
            let _e40 = p_4;
            let _e41 = glt_getToColor(_e40);
            e = _e41;
            let _e43 = d;
            let _e44 = e;
            let _e46 = p_4;
            let _e49 = glt_progress;
            f = mix(_e43, _e44, vec4(step((0f + _e46.x), ((_e49 - 0.5f) * 2f))));
            let _e58 = f;
            return _e58;
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
