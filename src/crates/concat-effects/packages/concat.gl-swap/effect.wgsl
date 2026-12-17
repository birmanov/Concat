// SPDX-License-Identifier: MIT
// Swap from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reflection: f32 = 0.4f;

const glt_perspective: f32 = 0.2f;

const glt_depth: f32 = 3f;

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
    let _e11 = p_5;
    let _e14 = p_5;
    return (all((glt_boundMin < _e11)) && all((_e14 < glt_boundMax)));
}

fn glt_project(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    return ((_e11 * vec2<f32>(1f, -1.2f)) + vec2<f32>(0f, -0.02f));
}

fn glt_bgColor(p_8: vec2<f32>, pfr: vec2<f32>, pto: vec2<f32>) -> vec4<f32> {
    var p_9: vec2<f32>;
    var pfr_1: vec2<f32>;
    var pto_1: vec2<f32>;
    var c: vec4<f32> = glt_black;

    p_9 = p_8;
    pfr_1 = pfr;
    pto_1 = pto;
    let _e16 = pfr_1;
    let _e17 = glt_project(_e16);
    pfr_1 = _e17;
    let _e18 = pfr_1;
    let _e19 = glt_inBounds(_e18);
    if _e19 {
        {
            let _e20 = c;
            let _e21 = pfr_1;
            let _e22 = glt_getFromColor(_e21);
            let _e25 = pfr_1;
            c = (_e20 + mix(glt_black, _e22, vec4((glt_reflection * mix(1f, 0f, _e25.y)))));
        }
    }
    let _e32 = pto_1;
    let _e33 = glt_project(_e32);
    pto_1 = _e33;
    let _e34 = pto_1;
    let _e35 = glt_inBounds(_e34);
    if _e35 {
        {
            let _e36 = c;
            let _e37 = pto_1;
            let _e38 = glt_getToColor(_e37);
            let _e41 = pto_1;
            c = (_e36 + mix(glt_black, _e38, vec4((glt_reflection * mix(1f, 0f, _e41.y)))));
        }
    }
    let _e48 = c;
    return _e48;
}

fn glt_transition(p_10: vec2<f32>) -> vec4<f32> {
    var p_11: vec2<f32>;
    var pfr_2: vec2<f32>;
    var pto_2: vec2<f32> = vec2(-1f);
    var size: f32;
    var persp: f32;

    p_11 = p_10;
    let _e17 = glt_progress;
    size = mix(1f, glt_depth, _e17);
    let _e20 = glt_progress;
    persp = (glt_perspective * _e20);
    let _e23 = p_11;
    let _e30 = size;
    let _e32 = glt_progress;
    let _e36 = size;
    let _e38 = size;
    let _e39 = persp;
    let _e41 = p_11;
    pfr_2 = (((_e23 + vec2<f32>(-0f, -0.5f)) * vec2<f32>((_e30 / (1f - (glt_perspective * _e32))), (_e36 / (1f - ((_e38 * _e39) * _e41.x))))) + vec2<f32>(0f, 0.5f));
    let _e54 = glt_progress;
    size = mix(1f, glt_depth, (1f - _e54));
    let _e58 = glt_progress;
    persp = (glt_perspective * (1f - _e58));
    let _e61 = p_11;
    let _e68 = size;
    let _e71 = glt_progress;
    let _e76 = size;
    let _e78 = size;
    let _e79 = persp;
    let _e82 = p_11;
    pto_2 = (((_e61 + vec2<f32>(-1f, -0.5f)) * vec2<f32>((_e68 / (1f - (glt_perspective * (1f - _e71)))), (_e76 / (1f - ((_e78 * _e79) * (0.5f - _e82.x)))))) + vec2<f32>(1f, 0.5f));
    let _e94 = glt_progress;
    if (_e94 < 0.5f) {
        {
            let _e97 = pfr_2;
            let _e98 = glt_inBounds(_e97);
            if _e98 {
                {
                    let _e99 = pfr_2;
                    let _e100 = glt_getFromColor(_e99);
                    return _e100;
                }
            }
            let _e101 = pto_2;
            let _e102 = glt_inBounds(_e101);
            if _e102 {
                {
                    let _e103 = pto_2;
                    let _e104 = glt_getToColor(_e103);
                    return _e104;
                }
            }
        }
    }
    let _e105 = pto_2;
    let _e106 = glt_inBounds(_e105);
    if _e106 {
        {
            let _e107 = pto_2;
            let _e108 = glt_getToColor(_e107);
            return _e108;
        }
    }
    let _e109 = pfr_2;
    let _e110 = glt_inBounds(_e109);
    if _e110 {
        {
            let _e111 = pfr_2;
            let _e112 = glt_getFromColor(_e111);
            return _e112;
        }
    }
    let _e113 = p_11;
    let _e114 = pfr_2;
    let _e115 = pto_2;
    let _e116 = glt_bgColor(_e113, _e114, _e115);
    return _e116;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
