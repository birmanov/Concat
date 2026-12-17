// SPDX-License-Identifier: MIT
// Undulate from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swing: f32 = 0.1f;

const glt_waves: f32 = 18f;

const glt_TAPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_tone(uv: vec2<f32>, incoming: bool) -> f32 {
    var uv_1: vec2<f32>;
    var incoming_1: bool;
    var n: vec2<f32>;
    var p_6: vec2<f32>;
    var c: vec2<f32>;
    var s: f32 = 0f;
    var j: i32 = -1i;
    var i: i32;
    var o: vec2<f32>;
    var a: vec2<f32>;
    var w: vec2<f32>;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var t: vec4<f32>;

    uv_1 = uv;
    incoming_1 = incoming;
    let _e11 = glt_ratio;
    let _e15 = glt_ratio;
    n = ((6f * vec2<f32>(_e11, 1f)) / vec2(min(_e15, 1f)));
    let _e21 = uv_1;
    let _e22 = n;
    p_6 = (_e21 * _e22);
    let _e25 = p_6;
    c = (floor(_e25) + vec2(0.5f));
    loop {
        let _e36 = j;
        if !((_e36 <= 1i)) {
            break;
        }
        i = -1i;
        loop {
            let _e46 = i;
            if !((_e46 <= 1i)) {
                break;
            }
            {
                let _e53 = c;
                let _e54 = i;
                let _e56 = j;
                o = (_e53 + vec2<f32>(f32(_e54), f32(_e56)));
                let _e61 = p_6;
                let _e62 = o;
                a = abs((_e61 - _e62));
                let _e67 = a;
                let _e68 = a;
                let _e74 = a;
                let _e79 = a;
                let _e84 = a;
                w = mix((vec2(0.75f) - (_e67 * _e68)), ((0.5f * (vec2(1.5f) - _e74)) * (vec2(1.5f) - _e79)), step(vec2(0.5f), _e84));
                let _e89 = o;
                let _e90 = n;
                let _e92 = glt_fold((_e89 / _e90));
                q = _e92;
                let _e94 = incoming_1;
                if _e94 {
                    let _e95 = q;
                    let _e96 = glt_getToColor(_e95);
                    local = _e96;
                } else {
                    let _e97 = q;
                    let _e98 = glt_getFromColor(_e97);
                    local = _e98;
                }
                let _e100 = local;
                t = _e100;
                let _e102 = s;
                let _e103 = t;
                let _e110 = t;
                let _e113 = w;
                let _e116 = w;
                s = (_e102 + (((dot(_e103.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)) * _e110.w) * _e113.x) * _e116.y));
            }
            continuing {
                let _e50 = i;
                i = (_e50 + 1i);
            }
        }
        continuing {
            let _e40 = j;
            j = (_e40 + 1i);
        }
    }
    let _e120 = s;
    return _e120;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var asp: vec2<f32>;
    var f: f32;
    var ph: f32;
    var amp: f32;
    var q_1: vec2<f32>;
    var level: f32;
    var sum: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var n_1: f32;
    var an: f32;
    var r: vec2<f32>;
    var local_1: vec4<f32>;
    var c_1: vec4<f32>;

    uv_3 = uv_2;
    let _e8 = glt_ratio;
    asp = vec2<f32>(_e8, 1f);
    let _e12 = uv_3;
    let _e14 = glt_tone(_e12, false);
    let _e15 = uv_3;
    let _e17 = glt_tone(_e15, true);
    let _e20 = glt_progress;
    f = mix(_e14, _e17, smoothstep(0.1f, 0.9f, _e20));
    let _e24 = f;
    let _e27 = glt_progress;
    let _e30 = uv_3;
    let _e34 = asp;
    ph = (((glt_waves * _e24) - (20f * _e27)) + dot(((_e30 - vec2(0.5f)) * _e34), vec2<f32>(4f, 2.5f)));
    let _e44 = glt_progress;
    let _e50 = glt_progress;
    amp = ((glt_swing * smoothstep(0f, 0.5f, _e44)) * (1f - smoothstep(0.5f, 1f, _e50)));
    let _e55 = uv_3;
    let _e56 = amp;
    let _e57 = ph;
    let _e59 = ph;
    let _e63 = asp;
    q_1 = (_e55 + ((_e56 * vec2<f32>(cos(_e57), sin(_e59))) / _e63));
    let _e70 = glt_progress;
    let _e76 = ph;
    level = (((2.2f * smoothstep(0f, 1f, _e70)) - 1.1f) + (0.55f * cos(_e76)));
    loop {
        let _e86 = i_1;
        if !((_e86 < glt_TAPS)) {
            break;
        }
        {
            let _e92 = i_1;
            n_1 = ((f32(_e92) + 0.5f) / 12f);
            let _e101 = i_1;
            an = (2.399963f * f32(_e101));
            let _e105 = q_1;
            let _e107 = amp;
            let _e109 = n_1;
            let _e112 = an;
            let _e114 = an;
            let _e118 = asp;
            let _e121 = glt_fold((_e105 + ((((0.04f * _e107) * sqrt(_e109)) * vec2<f32>(cos(_e112), sin(_e114))) / _e118)));
            r = _e121;
            let _e123 = level;
            let _e125 = n_1;
            if ((_e123 + (0.03f * (_e125 - 0.5f))) < 0f) {
                let _e132 = r;
                let _e133 = glt_getFromColor(_e132);
                local_1 = _e133;
            } else {
                let _e134 = r;
                let _e135 = glt_getToColor(_e134);
                local_1 = _e135;
            }
            let _e137 = local_1;
            c_1 = _e137;
            let _e139 = sum;
            let _e140 = c_1;
            let _e142 = c_1;
            let _e144 = (_e140.xyz * _e142.w);
            let _e145 = c_1;
            sum = (_e139 + vec4<f32>(_e144.x, _e144.y, _e144.z, _e145.w));
        }
        continuing {
            let _e89 = i_1;
            i_1 = (_e89 + 1i);
        }
    }
    let _e152 = sum;
    let _e154 = sum;
    let _e159 = (_e152.xyz / vec3(max(_e154.w, 0.00001f)));
    let _e160 = sum;
    return vec4<f32>(_e159.x, _e159.y, _e159.z, (_e160.w / 12f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
