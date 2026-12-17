// SPDX-License-Identifier: MIT
// Recast from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reach: f32 = 0.75f;

const glt_strictness: f32 = 24f;

const glt_TAPS: i32 = 31i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e10 = c_1;
    let _e12 = (_e8.xyz * _e10.w);
    let _e13 = c_1;
    return vec4<f32>(_e12.x, _e12.y, _e12.z, _e13.w);
}

fn glt_tone(c_2: vec3<f32>) -> vec3<f32> {
    var c_3: vec3<f32>;
    var y: f32;

    c_3 = c_2;
    let _e8 = c_3;
    y = dot(_e8, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e15 = y;
    let _e17 = c_3;
    let _e19 = y;
    let _e23 = c_3;
    let _e25 = y;
    return vec3<f32>(_e15, (0.6f * (_e17.x - _e19)), (0.6f * (_e23.z - _e25)));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var grow: f32;
    var r: f32;
    var b: vec4<f32>;
    var goal: vec3<f32>;
    var k: f32;
    var sum: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var f: f32;
    var a: f32;
    var o: vec2<f32>;
    var c_4: vec4<f32>;
    var w: f32;
    var col: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    grow = smoothstep(0f, 0.8f, _e10);
    let _e16 = grow;
    r = (0.67499995f * pow(_e16, 1.4f));
    let _e21 = uv_1;
    let _e22 = glt_getToColor(_e21);
    let _e23 = glt_pm(_e22);
    b = _e23;
    let _e25 = b;
    let _e27 = glt_tone(_e25.xyz);
    goal = _e27;
    let _e34 = glt_progress;
    k = (38.4f * smoothstep(0f, 0.25f, _e34));
    loop {
        let _e45 = i;
        if !((_e45 < glt_TAPS)) {
            break;
        }
        {
            let _e51 = i;
            f = f32(_e51);
            let _e54 = f;
            a = (_e54 * 2.399963f);
            let _e58 = r;
            let _e59 = f;
            let _e68 = a;
            let _e70 = a;
            o = ((_e58 * pow((_e59 / 30f), 0.7f)) * vec2<f32>(cos(_e68), sin(_e70)));
            let _e75 = uv_1;
            let _e76 = o;
            let _e77 = glt_ratio;
            let _e82 = glt_fold((_e75 + (_e76 / vec2<f32>(_e77, 1f))));
            let _e83 = glt_getFromColor(_e82);
            let _e84 = glt_pm(_e83);
            c_4 = _e84;
            let _e86 = k;
            let _e88 = c_4;
            let _e90 = glt_tone(_e88.xyz);
            let _e91 = goal;
            let _e95 = o;
            w = (exp((-(_e86) * (length((_e90 - _e91)) + (0.2f * length(_e95))))) + 0.0000001f);
            let _e104 = sum;
            let _e105 = c_4;
            let _e106 = w;
            sum = (_e104 + (_e105 * _e106));
            let _e109 = total;
            let _e110 = w;
            total = (_e109 + _e110);
        }
        continuing {
            let _e48 = i;
            i = (_e48 + 1i);
        }
    }
    let _e112 = sum;
    let _e113 = total;
    let _e116 = b;
    let _e119 = glt_progress;
    col = mix((_e112 / vec4(_e113)), _e116, vec4(smoothstep(0.6f, 1f, _e119)));
    let _e124 = col;
    if (_e124.w > 0f) {
        let _e128 = col;
        let _e130 = col;
        let _e133 = (_e128.xyz / vec3(_e130.w));
        let _e134 = col;
        local = vec4<f32>(_e133.x, _e133.y, _e133.z, _e134.w);
    } else {
        local = vec4(0f);
    }
    let _e143 = local;
    return _e143;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
