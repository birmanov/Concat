// SPDX-License-Identifier: MIT
// BillowWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, -1f);

const glt_spacing: f32 = 0.55f;

const glt_winding: f32 = 9f;

const glt_drift: f32 = 0.35f;

const glt_SIZE: f32 = 0.47f;

const glt_START: f32 = 1.5f;

const glt_ENTER: f32 = 0.5f;

const glt_RAMP: f32 = 0.15f;

const glt_LIP: f32 = 0.02f;

const glt_SHADOW: f32 = 0.035f;

const glt_AA: f32 = 0.0015f;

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
    let _e18 = v_1;
    let _e20 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e18 - (floor((_e18 / _e20)) * _e20)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var side: vec2<f32>;
    var aspect: vec2<f32>;
    var p_4: vec2<f32>;
    var E: f32;
    var S: f32 = 0.55f;
    var R: f32;
    var e: f32;
    var front: f32;
    var slide: f32;
    var u: f32;
    var v_2: f32;
    var cu: f32;
    var q: vec2<f32>;
    var r: f32;
    var x: f32;
    var s: f32;
    var fall: f32;
    var turns: f32;
    var a: f32;
    var c: f32;
    var sn: f32;
    var w: vec2<f32>;
    var src: vec2<f32>;
    var outgoing: vec4<f32>;
    var incoming: vec4<f32>;
    var dfall: f32;
    var local_1: vec2<f32>;
    var grad: vec2<f32>;
    var phi: f32;
    var m: f32;
    var lip: f32;
    var shadow: f32;
    var col: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_progress;
    t = _e16;
    if true {
        local = vec2<f32>(0f, -1f);
    } else {
        local = vec2<f32>(0f, -1f);
    }
    let _e37 = local;
    dir = _e37;
    let _e39 = dir;
    let _e42 = dir;
    side = vec2<f32>(-(_e39.y), _e42.x);
    let _e46 = glt_ratio;
    aspect = vec2<f32>(_e46, 1f);
    let _e50 = uv_1;
    let _e54 = aspect;
    p_4 = ((_e50 - vec2(0.5f)) * _e54);
    let _e58 = dir;
    let _e61 = glt_ratio;
    let _e63 = dir;
    E = (0.5f * ((abs(_e58.x) * _e61) + abs(_e63.y)));
    let _e73 = S;
    R = (glt_SIZE * _e73);
    let _e76 = t;
    let _e77 = t;
    let _e78 = t;
    let _e82 = t;
    e = mix(_e76, ((_e77 * _e78) * (3f - (2f * _e82))), 0.3f);
    let _e89 = E;
    let _e91 = R;
    let _e98 = E;
    let _e99 = R;
    let _e103 = e;
    front = mix((-(_e89) - max((glt_ENTER * _e91), 0.0365f)), ((_e98 + _e99) + 0.02f), _e103);
    let _e106 = t;
    slide = (glt_drift * _e106);
    let _e109 = p_4;
    let _e110 = side;
    let _e112 = slide;
    u = (dot(_e109, _e110) - _e112);
    let _e115 = front;
    let _e116 = p_4;
    let _e117 = dir;
    v_2 = (_e115 - dot(_e116, _e117));
    let _e121 = u;
    let _e122 = S;
    let _e127 = S;
    cu = (floor(((_e121 / _e122) + 0.5f)) * _e127);
    let _e130 = u;
    let _e131 = cu;
    let _e133 = v_2;
    q = vec2<f32>((_e130 - _e131), _e133);
    let _e136 = q;
    r = length(_e136);
    let _e139 = v_2;
    let _e140 = R;
    if (_e139 < -(max(_e140, glt_SHADOW))) {
        let _e144 = uv_1;
        let _e145 = glt_getFromColor(_e144);
        return _e145;
    }
    let _e146 = v_2;
    let _e147 = R;
    if (_e146 > max(_e147, glt_LIP)) {
        let _e150 = uv_1;
        let _e151 = glt_getToColor(_e150);
        return _e151;
    }
    let _e152 = r;
    let _e153 = R;
    x = clamp((_e152 / _e153), 0f, 1f);
    let _e160 = x;
    let _e161 = x;
    let _e165 = x;
    s = (1f - ((_e160 * _e161) * (3f - (2f * _e165))));
    let _e171 = s;
    let _e172 = s;
    fall = (_e171 * _e172);
    let _e175 = t;
    let _e179 = t;
    turns = ((glt_START + (glt_winding * _e175)) * smoothstep(0f, glt_RAMP, _e179));
    let _e183 = turns;
    let _e184 = fall;
    a = (_e183 * _e184);
    let _e187 = a;
    c = cos(_e187);
    let _e190 = a;
    sn = sin(_e190);
    let _e193 = c;
    let _e194 = q;
    let _e197 = sn;
    let _e198 = q;
    let _e202 = c;
    let _e203 = q;
    let _e206 = sn;
    let _e207 = q;
    w = vec2<f32>(((_e193 * _e194.x) + (_e197 * _e198.y)), ((_e202 * _e203.y) - (_e206 * _e207.x)));
    let _e213 = uv_1;
    let _e214 = w;
    let _e216 = q;
    let _e219 = side;
    let _e221 = w;
    let _e223 = q;
    let _e226 = dir;
    let _e229 = aspect;
    let _e232 = glt_mirror((_e213 + ((((_e214.x - _e216.x) * _e219) - ((_e221.y - _e223.y) * _e226)) / _e229)));
    src = _e232;
    let _e234 = src;
    let _e235 = glt_getFromColor(_e234);
    outgoing = _e235;
    let _e237 = src;
    let _e238 = glt_getToColor(_e237);
    incoming = _e238;
    let _e242 = s;
    let _e244 = x;
    let _e247 = x;
    let _e250 = R;
    dfall = ((((-12f * _e242) * _e244) * (1f - _e247)) / _e250);
    let _e253 = sn;
    let _e255 = c;
    let _e257 = w;
    let _e259 = turns;
    let _e261 = dfall;
    let _e263 = r;
    if (_e263 > 0f) {
        let _e266 = q;
        let _e267 = r;
        local_1 = (_e266 / vec2(_e267));
    } else {
        local_1 = vec2(0f);
    }
    let _e273 = local_1;
    grad = (vec2<f32>(-(_e253), _e255) - (((_e257.x * _e259) * _e261) * _e273));
    let _e277 = w;
    let _e279 = grad;
    phi = (_e277.y / max(length(_e279), 0.1f));
    let _e287 = phi;
    m = smoothstep(-0.0015f, glt_AA, _e287);
    let _e292 = phi;
    lip = (1f - smoothstep(0f, glt_LIP, _e292));
    let _e298 = phi;
    shadow = (1f - smoothstep(0f, glt_SHADOW, -(_e298)));
    let _e303 = incoming;
    let _e305 = incoming;
    let _e308 = incoming;
    let _e314 = lip;
    let _e316 = (_e305.xyz + (((vec3(1f) - _e308.xyz) * 0.25f) * _e314));
    incoming.x = _e316.x;
    incoming.y = _e316.y;
    incoming.z = _e316.z;
    let _e323 = outgoing;
    let _e325 = outgoing;
    let _e329 = shadow;
    let _e331 = shadow;
    let _e334 = (_e325.xyz * (1f - ((0.3f * _e329) * _e331)));
    outgoing.x = _e334.x;
    outgoing.y = _e334.y;
    outgoing.z = _e334.z;
    let _e341 = outgoing;
    let _e343 = outgoing;
    let _e345 = (_e341.xyz * _e343.w);
    let _e346 = outgoing;
    let _e352 = incoming;
    let _e354 = incoming;
    let _e356 = (_e352.xyz * _e354.w);
    let _e357 = incoming;
    let _e363 = m;
    col = mix(vec4<f32>(_e345.x, _e345.y, _e345.z, _e346.w), vec4<f32>(_e356.x, _e356.y, _e356.z, _e357.w), vec4(_e363));
    let _e367 = col;
    if (_e367.w > 0f) {
        let _e371 = col;
        let _e373 = col;
        let _e376 = (_e371.xyz / vec3(_e373.w));
        let _e377 = col;
        local_2 = vec4<f32>(_e376.x, _e376.y, _e376.z, _e377.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e386 = local_2;
    return _e386;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
