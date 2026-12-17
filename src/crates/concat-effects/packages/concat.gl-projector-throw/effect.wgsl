// SPDX-License-Identifier: MIT
// ProjectorThrow from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_darkness: f32 = 0.8f;

const glt_keystone: f32 = 0.45f;

const glt_blur: f32 = 0.015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_projected(q: vec2<f32>, r: vec2<f32>) -> vec4<f32> {
    var q_1: vec2<f32>;
    var r_1: vec2<f32>;
    var c: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var a: f32;
    var o: vec2<f32>;
    var t: vec4<f32>;
    var local: vec4<f32>;

    q_1 = q;
    r_1 = r;
    loop {
        let _e15 = i;
        if !((_e15 < 8i)) {
            break;
        }
        {
            let _e22 = i;
            a = (f32(_e22) * 2.39996f);
            let _e27 = i;
            let _e34 = a;
            let _e36 = a;
            o = (sqrt(((f32(_e27) + 0.5f) / 8f)) * vec2<f32>(cos(_e34), sin(_e36)));
            let _e41 = q_1;
            let _e42 = o;
            let _e43 = r_1;
            let _e46 = glt_mirror((_e41 + (_e42 * _e43)));
            let _e47 = glt_getToColor(_e46);
            t = _e47;
            let _e49 = c;
            let _e50 = t;
            let _e52 = t;
            let _e54 = (_e50.xyz * _e52.w);
            let _e55 = t;
            c = (_e49 + vec4<f32>(_e54.x, _e54.y, _e54.z, _e55.w));
        }
        continuing {
            let _e19 = i;
            i = (_e19 + 1i);
        }
    }
    let _e62 = c;
    if (_e62.w > 0f) {
        let _e66 = c;
        let _e68 = c;
        let _e71 = (_e66.xyz / vec3(_e68.w));
        let _e72 = c;
        local = vec4<f32>(_e71.x, _e71.y, _e71.z, (_e72.w / 8f));
    } else {
        local = vec4(0f);
    }
    let _e83 = local;
    return _e83;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var from_: vec4<f32>;
    var on: f32;
    var ambient: f32;
    var g: f32;
    var focus: f32;
    var size: f32;
    var k: f32;
    var cy: f32;
    var y: f32;
    var wy: f32;
    var q_2: vec2<f32>;
    var e: f32;
    var soft: f32;
    var cov: f32;
    var halo: f32;
    var d: vec2<f32>;
    var gain: f32;
    var r_2: vec2<f32>;
    var pic: vec4<f32>;
    var light: vec3<f32>;
    var screen: f32;
    var surface: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_4 = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getFromColor(_e10);
    from_ = _e11;
    let _e15 = p_4;
    on = smoothstep(0.06f, 0.26f, _e15);
    let _e21 = p_4;
    ambient = (1f - (glt_darkness * smoothstep(0f, 0.2f, _e21)));
    let _e28 = p_4;
    g = smoothstep(0.02f, 1f, _e28);
    let _e34 = p_4;
    focus = (1f - smoothstep(0.15f, 0.85f, _e34));
    let _e40 = g;
    let _e43 = g;
    size = mix(0.32f, 1f, (_e40 * (0.6f + (0.4f * _e43))));
    let _e50 = g;
    k = (glt_keystone * (1f - _e50));
    let _e56 = g;
    cy = mix(0.58f, 0.5f, _e56);
    let _e59 = uv_1;
    let _e61 = cy;
    let _e63 = size;
    y = (((_e59.y - _e61) / _e63) + 0.5f);
    let _e70 = k;
    let _e73 = k;
    let _e74 = y;
    wy = max(((1f - (0.5f * _e70)) + (_e73 * _e74)), 0.05f);
    let _e80 = uv_1;
    let _e84 = size;
    let _e85 = wy;
    let _e90 = y;
    let _e93 = k;
    let _e97 = wy;
    q_2 = vec2<f32>((((_e80.x - 0.5f) / (_e84 * _e85)) + 0.5f), ((_e90 * (1f + (0.5f * _e93))) / _e97));
    let _e102 = size;
    let _e104 = wy;
    let _e106 = uv_1;
    let _e112 = glt_ratio;
    let _e114 = size;
    let _e115 = y;
    let _e117 = y;
    e = min(((((0.5f * _e102) * _e104) - abs((_e106.x - 0.5f))) * _e112), (_e114 * min(_e115, (1f - _e117))));
    let _e125 = focus;
    soft = (0.0015f + (0.035f * _e125));
    let _e129 = soft;
    let _e131 = soft;
    let _e132 = e;
    let _e137 = p_4;
    cov = mix(smoothstep(-(_e129), _e131, _e132), 1f, smoothstep(0.9f, 1f, _e137));
    let _e142 = focus;
    let _e144 = on;
    let _e148 = e;
    let _e156 = cov;
    halo = ((((0.15f * _e142) * _e144) * exp((-24f * max(-(_e148), 0f)))) * (1f - _e156));
    let _e160 = q_2;
    d = (_e160 - vec2(0.5f));
    let _e165 = on;
    let _e168 = g;
    let _e172 = focus;
    let _e175 = d;
    let _e176 = d;
    gain = ((_e165 * mix(1.25f, 1f, _e168)) * (1f + (_e172 * (0.15f - (1.2f * dot(_e175, _e176))))));
    let _e184 = focus;
    let _e186 = size;
    let _e187 = wy;
    let _e191 = glt_ratio;
    let _e195 = k;
    let _e197 = k;
    let _e200 = wy;
    r_2 = (((glt_blur * _e184) / (_e186 * _e187)) * vec2<f32>((1f / _e191), ((1f - ((0.25f * _e195) * _e197)) / _e200)));
    let _e205 = q_2;
    let _e206 = r_2;
    let _e207 = glt_projected(_e205, _e206);
    pic = _e207;
    let _e209 = pic;
    let _e211 = gain;
    let _e213 = cov;
    let _e215 = halo;
    light = (((_e209.xyz * _e211) * _e213) + vec3(_e215));
    let _e221 = p_4;
    screen = smoothstep(0.35f, 0.95f, _e221);
    let _e224 = from_;
    let _e230 = screen;
    surface = mix(_e224.xyz, vec3(1f), vec3((0.35f + (0.65f * _e230))));
    let _e236 = from_;
    let _e238 = ambient;
    let _e241 = cov;
    let _e242 = screen;
    let _e246 = surface;
    let _e247 = light;
    col = (((_e236.xyz * _e238) * (1f - (_e241 * _e242))) + (_e246 * _e247));
    let _e251 = col;
    let _e252 = from_;
    let _e254 = pic;
    let _e256 = cov;
    let _e258 = on;
    let _e261 = pic;
    let _e263 = cov;
    let _e264 = screen;
    return vec4<f32>(_e251.x, _e251.y, _e251.z, mix(max(_e252.w, ((_e254.w * _e256) * _e258)), _e261.w, (_e263 * _e264)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
