// SPDX-License-Identifier: MIT
// BentRays from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rays: f32 = 12f;

const glt_turns: f32 = 0.25f;

const glt_TAU: f32 = 6.2831855f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_stair(s: f32, m: f32) -> f32 {
    var s_1: f32;
    var m_1: f32;
    var f: f32;

    s_1 = s;
    m_1 = m;
    let _e11 = s_1;
    f = ((2f * fract(_e11)) - 1f);
    let _e17 = s_1;
    let _e22 = f;
    let _e25 = f;
    let _e27 = m_1;
    return ((floor(_e17) + 0.5f) + ((0.5f * sign(_e22)) * pow(abs(_e25), _e27)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var count: f32 = 12f;
    var k: f32;
    var m_2: f32;
    var soft: f32;
    var spin: f32;
    var sum: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var o: vec2<f32>;
    var p_4: vec2<f32>;
    var lr: f32;
    var odd: f32;
    var a: f32;
    var b: f32;
    var g: f32;
    var late: bool;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    asp = vec2<f32>(_e8, 1f);
    let _e21 = glt_progress;
    let _e26 = glt_progress;
    k = (smoothstep(0f, 0.4f, _e21) * (1f - smoothstep(0.6f, 1f, _e26)));
    let _e33 = k;
    m_2 = (1f / max((1f - _e33), 0.03f));
    let _e40 = k;
    soft = (16f * pow(_e40, 8f));
    let _e48 = glt_progress;
    spin = (1.5707964f * _e48);
    loop {
        let _e56 = i;
        if !((_e56 < 16i)) {
            break;
        }
        {
            let _e63 = i;
            let _e64 = f32(_e63);
            let _e70 = i;
            o = ((vec2<f32>((_e64 - (floor((_e64 / 4f)) * 4f)), floor((f32(_e70) / 4f))) - vec2(1.5f)) / vec2(1200f));
            let _e83 = uv_1;
            let _e87 = asp;
            let _e89 = o;
            let _e90 = k;
            p_4 = (((_e83 - vec2(0.5f)) * _e87) + (_e89 * _e90));
            let _e94 = p_4;
            let _e104 = glt_progress;
            lr = ((log((max(length(_e94), 0.001f) / 0.4f)) / 0.7f) - (1.1f * _e104));
            let _e108 = lr;
            let _e109 = floor(_e108);
            odd = (_e109 - (floor((_e109 / 2f)) * 2f));
            let _e116 = p_4;
            let _e118 = p_4;
            let _e123 = odd;
            let _e128 = lr;
            let _e134 = odd;
            a = (atan2(_e116.y, _e118.x) + ((1f - (2f * _e123)) * (acos(exp((-0.7f * fract(_e128)))) - (1.0519f * _e134))));
            let _e140 = a;
            let _e141 = spin;
            let _e144 = count;
            b = (((_e140 - _e141) / glt_TAU) * _e144);
            let _e149 = glt_progress;
            let _e153 = b;
            let _e154 = floor(_e153);
            let _e155 = count;
            g = smoothstep(0f, 0.3f, ((_e149 - 0.25f) - (0.2f * fract(((_e154 - (floor((_e154 / _e155)) * _e155)) * 0.618f)))));
            let _e167 = b;
            let _e169 = g;
            late = (fract(_e167) < ((_e169 * 1.02f) - 0.01f));
            let _e176 = b;
            let _e177 = m_2;
            let _e178 = glt_stair(_e176, _e177);
            let _e179 = count;
            let _e182 = spin;
            a = (((_e178 / _e179) * glt_TAU) + _e182);
            let _e184 = a;
            let _e186 = a;
            let _e191 = glt_progress;
            q = (vec2<f32>(cos(_e184), sin(_e186)) * (0.4f - (0.12f * _e191)));
            let _e196 = p_4;
            let _e197 = q;
            let _e198 = k;
            let _e201 = asp;
            let _e206 = soft;
            let _e207 = o;
            q = (((mix(_e196, _e197, vec2(_e198)) / _e201) + vec2(0.5f)) + (_e206 * _e207));
            let _e212 = q;
            let _e214 = vec2(2f);
            q = (vec2(1f) - abs((vec2(1f) - (_e212 - (floor((_e212 / _e214)) * _e214)))));
            let _e224 = late;
            if _e224 {
                let _e225 = q;
                let _e226 = glt_getToColor(_e225);
                local = _e226;
            } else {
                let _e227 = q;
                let _e228 = glt_getFromColor(_e227);
                local = _e228;
            }
            let _e230 = local;
            c = _e230;
            let _e232 = sum;
            let _e233 = c;
            let _e235 = c;
            let _e237 = (_e233.xyz * _e235.w);
            let _e238 = c;
            sum = (_e232 + vec4<f32>(_e237.x, _e237.y, _e237.z, _e238.w));
        }
        continuing {
            let _e60 = i;
            i = (_e60 + 1i);
        }
    }
    let _e245 = sum;
    let _e247 = sum;
    let _e252 = (_e245.xyz / vec3(max(_e247.w, 0.00001f)));
    let _e253 = sum;
    return vec4<f32>(_e252.x, _e252.y, _e252.z, (_e253.w / 16f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
