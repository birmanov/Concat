// SPDX-License-Identifier: MIT
// CardSwipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0.25f);

const glt_rotation: f32 = 0.5f;

const glt_depth: f32 = 0.15f;

const glt_backColor: vec4<f32> = vec4<f32>(0.06f, 0.06f, 0.07f, 1f);

const glt_RADIUS: f32 = 0.045f;

const glt_AA: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_roundedBox(q: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var q_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var d: vec2<f32>;

    q_1 = q;
    b_1 = b;
    r_1 = r;
    let _e15 = q_1;
    let _e17 = b_1;
    let _e19 = r_1;
    d = ((abs(_e15) - _e17) + vec2(_e19));
    let _e23 = d;
    let _e28 = d;
    let _e30 = d;
    let _e36 = r_1;
    return ((length(max(_e23, vec2(0f))) + min(max(_e28.x, _e30.y), 0f)) - _e36);
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c_1;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var dl: f32 = 1.0307764f;
    var local: vec2<f32>;
    var d_1: vec2<f32>;
    var q_2: vec2<f32>;
    var b_2: vec2<f32>;
    var p_4: f32;
    var h: f32;
    var g: f32;
    var k: f32;
    var sc: f32;
    var rb: f32;
    var db: f32;
    var cb: f32;
    var tc: vec4<f32>;
    var col: vec4<f32>;
    var t: f32;
    var lift: f32;
    var u: f32;
    var swing: f32;
    var local_1: f32;
    var a: f32;
    var pivot: vec2<f32> = vec2<f32>(0f, -1.1f);
    var ca: f32;
    var sa: f32;
    var swung: vec2<f32>;
    var far: f32;
    var shift: vec2<f32>;
    var unrotate: mat2x2<f32>;
    var r_2: vec2<f32>;
    var rf: f32;
    var sh: f32;
    var rs: vec2<f32>;
    var ds: f32;
    var df: f32;
    var cf: f32;
    var fc: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e17 = dl;
    if (_e17 > 0.000001f) {
        let _e20 = dl;
        local = (glt_direction / vec2(_e20));
    } else {
        local = vec2<f32>(0.970143f, 0.242536f);
    }
    let _e27 = local;
    d_1 = _e27;
    let _e29 = uv_1;
    let _e33 = glt_ratio;
    q_2 = ((_e29 - vec2(0.5f)) * vec2<f32>(_e33, 1f));
    let _e39 = glt_ratio;
    b_2 = vec2<f32>((0.5f * _e39), 0.5f);
    let _e44 = glt_progress;
    p_4 = _e44;
    let _e46 = p_4;
    h = clamp(((_e46 - 0.2f) / 0.8f), 0f, 1f);
    let _e55 = h;
    let _e56 = h;
    let _e60 = h;
    g = ((_e55 * _e56) * (3f - (2f * _e60)));
    let _e66 = g;
    k = (1f - _e66);
    let _e70 = k;
    sc = (1f - (glt_depth * _e70));
    let _e76 = k;
    rb = (glt_RADIUS * min(1f, (12f * _e76)));
    let _e81 = q_2;
    let _e82 = b_2;
    let _e83 = sc;
    let _e85 = rb;
    let _e86 = glt_roundedBox(_e81, (_e82 * _e83), _e85);
    db = _e86;
    let _e89 = db;
    let _e92 = k;
    cb = clamp((0.5f - (_e89 / max((glt_AA * min(1f, (40f * _e92))), 0.000001f))), 0f, 1f);
    let _e105 = uv_1;
    let _e109 = sc;
    let _e119 = glt_getToColor(clamp((vec2(0.5f) + ((_e105 - vec2(0.5f)) / vec2(_e109))), vec2(0f), vec2(1f)));
    tc = _e119;
    let _e121 = tc;
    let _e123 = tc;
    let _e127 = k;
    let _e129 = k;
    let _e132 = (_e123.xyz * (1f - ((0.35f * _e127) * _e129)));
    tc.x = _e132.x;
    tc.y = _e132.y;
    tc.z = _e132.z;
    let _e139 = glt_premultiply(glt_backColor);
    let _e140 = tc;
    let _e141 = glt_premultiply(_e140);
    let _e142 = cb;
    col = mix(_e139, _e141, vec4(_e142));
    let _e146 = p_4;
    t = clamp((_e146 / 0.75f), 0f, 1f);
    let _e155 = p_4;
    lift = smoothstep(0f, 0.15f, _e155);
    let _e158 = t;
    u = min((_e158 / 0.7f), 1f);
    let _e164 = u;
    let _e165 = u;
    let _e169 = u;
    swing = ((_e164 * _e165) * (3f - (2f * _e169)));
    let _e174 = d_1;
    if (_e174.x < 0f) {
        local_1 = 1.3f;
    } else {
        local_1 = -1.3f;
    }
    let _e182 = local_1;
    let _e184 = swing;
    a = ((_e182 * glt_rotation) * _e184);
    let _e192 = a;
    ca = cos(_e192);
    let _e195 = a;
    sa = sin(_e195);
    let _e198 = pivot;
    let _e199 = ca;
    let _e200 = sa;
    let _e201 = sa;
    let _e203 = ca;
    let _e207 = pivot;
    swung = (_e198 + (mat2x2<f32>(vec2<f32>(_e199, _e200), vec2<f32>(-(_e201), _e203)) * -(_e207)));
    let _e213 = b_2;
    let _e216 = swung;
    far = (((2f * length(_e213)) + length(_e216)) + 0.3f);
    let _e222 = d_1;
    let _e223 = far;
    let _e225 = t;
    let _e227 = t;
    let _e231 = t;
    shift = ((((_e222 * _e223) * _e225) * _e227) * (0.4f + (0.6f * _e231)));
    let _e236 = ca;
    let _e237 = sa;
    let _e239 = sa;
    let _e240 = ca;
    unrotate = mat2x2<f32>(vec2<f32>(_e236, -(_e237)), vec2<f32>(_e239, _e240));
    let _e245 = unrotate;
    let _e246 = q_2;
    let _e247 = shift;
    let _e249 = pivot;
    let _e252 = pivot;
    r_2 = ((_e245 * ((_e246 - _e247) - _e249)) + _e252);
    let _e255 = lift;
    rf = (glt_RADIUS * _e255);
    let _e259 = lift;
    let _e262 = t;
    sh = ((0.6f * _e259) * (1f - _e262));
    let _e266 = sh;
    if (_e266 > 0f) {
        {
            let _e269 = unrotate;
            let _e270 = q_2;
            let _e272 = d_1;
            let _e279 = lift;
            let _e282 = shift;
            let _e284 = pivot;
            let _e287 = pivot;
            rs = ((_e269 * (((_e270 - (((0.03f * _e272) + vec2<f32>(0f, -0.03f)) * _e279)) - _e282) - _e284)) + _e287);
            let _e290 = rs;
            let _e291 = b_2;
            let _e292 = rf;
            let _e293 = glt_roundedBox(_e290, _e291, _e292);
            ds = _e293;
            let _e295 = col;
            let _e297 = col;
            let _e300 = sh;
            let _e305 = ds;
            let _e310 = (_e297.xyz * (1f - (_e300 * (1f - smoothstep(-0.05f, 0.08f, _e305)))));
            col.x = _e310.x;
            col.y = _e310.y;
            col.z = _e310.z;
        }
    }
    let _e317 = r_2;
    let _e318 = b_2;
    let _e319 = rf;
    let _e320 = glt_roundedBox(_e317, _e318, _e319);
    df = _e320;
    let _e323 = df;
    let _e326 = lift;
    cf = clamp((0.5f - (_e323 / max((glt_AA * min(1f, (40f * _e326))), 0.000001f))), 0f, 1f);
    let _e338 = r_2;
    let _e339 = glt_ratio;
    let _e351 = glt_getFromColor(clamp(((_e338 / vec2<f32>(_e339, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f)));
    fc = _e351;
    let _e353 = col;
    let _e354 = fc;
    let _e355 = glt_premultiply(_e354);
    let _e356 = cf;
    col = mix(_e353, _e355, vec4(_e356));
    let _e359 = col;
    if (_e359.w > 0f) {
        let _e363 = col;
        let _e365 = col;
        let _e368 = (_e363.xyz / vec3(_e365.w));
        let _e369 = col;
        local_2 = vec4<f32>(_e368.x, _e368.y, _e368.z, _e369.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e378 = local_2;
    return _e378;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
