// SPDX-License-Identifier: MIT
// WaterDrop from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Paweł Płóciennik; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_amplitude: f32 = 30f;

const glt_speed: f32 = 30f;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_refraction: f32 = 0.015f;

const glt_highlight: f32 = 0.5f;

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
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_wave(s: f32, k: f32, lambda: f32, t: f32) -> f32 {
    var s_1: f32;
    var k_1: f32;
    var lambda_1: f32;
    var t_1: f32;
    var env: f32;

    s_1 = s;
    k_1 = k;
    lambda_1 = lambda;
    t_1 = t;
    let _e18 = lambda_1;
    let _e21 = lambda_1;
    let _e23 = s_1;
    let _e25 = s_1;
    let _e28 = lambda_1;
    env = (smoothstep((-0.3f * _e18), (0.6f * _e21), _e23) * exp((-(_e25) / (3.5f * _e28))));
    let _e34 = env;
    let _e35 = k_1;
    let _e36 = s_1;
    let _e38 = t_1;
    return (_e34 * sin(((_e35 * _e36) + (glt_speed * _e38))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var k_2: f32 = 60f;
    var lambda_2: f32;
    var q: vec2<f32>;
    var r: f32;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var far: vec2<f32>;
    var R: f32;
    var edge: f32;
    var soft: f32;
    var t_2: f32;
    var e: f32;
    var front: f32;
    var s_2: f32;
    var calm: f32;
    var d: f32;
    var r0_: f32;
    var slope: f32;
    var offset: vec2<f32>;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var m: f32;
    var c: vec4<f32>;
    var h: f32;
    var lit: f32;
    var glint: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e17 = k_2;
    lambda_2 = (6.2831855f / _e17);
    let _e20 = uv_1;
    let _e22 = glt_ratio;
    q = ((_e20 - glt_center) * vec2<f32>(_e22, 1f));
    let _e27 = q;
    r = length(_e27);
    let _e30 = r;
    if (_e30 > 0f) {
        let _e33 = q;
        let _e34 = r;
        local = (_e33 / vec2(_e34));
    } else {
        local = vec2(0f);
    }
    let _e40 = local;
    dir = _e40;
    let _e60 = glt_ratio;
    far = (vec2<f32>(0.5f, 0.5f) * vec2<f32>(_e60, 1f));
    let _e65 = far;
    R = length(_e65);
    let _e69 = lambda_2;
    edge = (0.35f * _e69);
    let _e73 = lambda_2;
    soft = (0.1f * _e73);
    let _e76 = glt_progress;
    t_2 = _e76;
    let _e78 = t_2;
    let _e81 = t_2;
    let _e84 = t_2;
    e = mix(_e78, (1f - ((1f - _e81) * (1f - _e84))), 0.4f);
    let _e93 = lambda_2;
    let _e95 = R;
    let _e96 = edge;
    let _e98 = soft;
    let _e102 = e;
    front = mix((-0.3f * _e93), (((_e95 + _e96) + _e98) + 0.01f), _e102);
    let _e105 = front;
    let _e106 = r;
    s_2 = (_e105 - _e106);
    let _e112 = t_2;
    calm = (1f - smoothstep(0.55f, 1f, _e112));
    let _e116 = calm;
    let _e117 = calm;
    calm = (_e116 * _e117);
    let _e120 = lambda_2;
    d = (0.02f * _e120);
    let _e123 = r;
    let _e124 = d;
    r0_ = max((_e123 - _e124), 0f);
    let _e129 = calm;
    let _e130 = front;
    let _e131 = r;
    let _e133 = d;
    let _e135 = k_2;
    let _e136 = lambda_2;
    let _e137 = t_2;
    let _e138 = glt_wave(((_e130 - _e131) - _e133), _e135, _e136, _e137);
    let _e139 = front;
    let _e140 = r0_;
    let _e142 = k_2;
    let _e143 = lambda_2;
    let _e144 = t_2;
    let _e145 = glt_wave((_e139 - _e140), _e142, _e143, _e144);
    let _e148 = r;
    let _e149 = d;
    let _e151 = r0_;
    let _e153 = k_2;
    slope = ((_e129 * (_e138 - _e145)) / (((_e148 + _e149) - _e151) * _e153));
    let _e157 = dir;
    let _e158 = slope;
    let _e161 = glt_ratio;
    offset = (((_e157 * _e158) * glt_refraction) / vec2<f32>(_e161, 1f));
    let _e166 = uv_1;
    let _e167 = offset;
    let _e169 = glt_mirror((_e166 - _e167));
    let _e170 = glt_getFromColor(_e169);
    ca = _e170;
    let _e172 = uv_1;
    let _e173 = offset;
    let _e175 = glt_mirror((_e172 - _e173));
    let _e176 = glt_getToColor(_e175);
    cb = _e176;
    let _e178 = edge;
    let _e179 = soft;
    let _e181 = edge;
    let _e182 = soft;
    let _e184 = s_2;
    m = smoothstep((_e178 - _e179), (_e181 + _e182), _e184);
    let _e187 = ca;
    let _e189 = ca;
    let _e191 = (_e187.xyz * _e189.w);
    let _e192 = ca;
    let _e198 = cb;
    let _e200 = cb;
    let _e202 = (_e198.xyz * _e200.w);
    let _e203 = cb;
    let _e209 = m;
    c = mix(vec4<f32>(_e191.x, _e191.y, _e191.z, _e192.w), vec4<f32>(_e202.x, _e202.y, _e202.z, _e203.w), vec4(_e209));
    let _e213 = calm;
    let _e214 = s_2;
    let _e215 = k_2;
    let _e216 = lambda_2;
    let _e217 = t_2;
    let _e218 = glt_wave(_e214, _e215, _e216, _e217);
    h = (_e213 * _e218);
    let _e221 = dir;
    let _e232 = slope;
    lit = (-(dot(_e221, vec2<f32>(-0.6f, 0.8f))) * _e232);
    let _e236 = h;
    let _e241 = lit;
    let _e248 = lit;
    glint = (glt_highlight * (((0.2f * _e236) + (0.6f * smoothstep(0.2f, 0.9f, _e241))) - (0.3f * smoothstep(0.2f, 0.9f, -(_e248)))));
    let _e255 = c;
    let _e257 = c;
    let _e259 = glint;
    let _e260 = c;
    let _e266 = c;
    let _e270 = clamp((_e257.xyz + vec3((_e259 * _e260.w))), vec3(0f), vec3(_e266.w));
    c.x = _e270.x;
    c.y = _e270.y;
    c.z = _e270.z;
    let _e277 = c;
    if (_e277.w > 0f) {
        let _e281 = c;
        let _e283 = c;
        let _e286 = (_e281.xyz / vec3(_e283.w));
        let _e287 = c;
        local_1 = vec4<f32>(_e286.x, _e286.y, _e286.z, _e287.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e296 = local_1;
    return _e296;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
