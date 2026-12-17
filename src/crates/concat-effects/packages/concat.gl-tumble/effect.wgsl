// SPDX-License-Identifier: MIT
// Tumble from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_flips: f32 = 2f;

const glt_spin: f32 = 0.15f;

const glt_direction: vec2<f32> = vec2<f32>(0f, 0.3f);

const glt_perspective: f32 = 0.6f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0015f;

const glt_LIGHT: vec3<f32> = vec3<f32>(0.348f, 0.696f, -0.628f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_roll(v: vec3<f32>, c: f32, s: f32) -> vec3<f32> {
    var v_1: vec3<f32>;
    var c_1: f32;
    var s_1: f32;

    v_1 = v;
    c_1 = c;
    s_1 = s;
    let _e17 = c_1;
    let _e18 = v_1;
    let _e21 = s_1;
    let _e22 = v_1;
    let _e26 = s_1;
    let _e27 = v_1;
    let _e30 = c_1;
    let _e31 = v_1;
    let _e35 = v_1;
    return vec3<f32>(((_e17 * _e18.x) - (_e21 * _e22.y)), ((_e26 * _e27.x) + (_e30 * _e31.y)), _e35.z);
}

fn glt_cardDistance(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var e: vec2<f32>;

    q_1 = q;
    let _e13 = q_1;
    let _e16 = glt_ratio;
    e = (abs(_e13) - vec2<f32>((0.5f * _e16), 0.5f));
    let _e22 = e;
    let _e24 = e;
    return max(_e22.x, _e24.y);
}

fn glt_castOnCard(d: vec3<f32>, rel: vec3<f32>, U: vec3<f32>, V: vec3<f32>, N: vec3<f32>) -> vec3<f32> {
    var d_1: vec3<f32>;
    var rel_1: vec3<f32>;
    var U_1: vec3<f32>;
    var V_1: vec3<f32>;
    var N_1: vec3<f32>;
    var dn: f32;
    var k: f32;
    var h: vec3<f32>;

    d_1 = d;
    rel_1 = rel;
    U_1 = U;
    V_1 = V;
    N_1 = N;
    let _e21 = d_1;
    let _e22 = N_1;
    dn = dot(_e21, _e22);
    let _e25 = dn;
    if (abs(_e25) < 0.000001f) {
        return vec3<f32>(0f, 0f, -1f);
    }
    let _e34 = rel_1;
    let _e35 = N_1;
    let _e37 = dn;
    k = (dot(_e34, _e35) / _e37);
    let _e40 = k;
    let _e41 = d_1;
    let _e43 = rel_1;
    h = ((_e40 * _e41) - _e43);
    let _e46 = h;
    let _e47 = U_1;
    let _e49 = h;
    let _e50 = V_1;
    let _e52 = k;
    return vec3<f32>(dot(_e46, _e47), dot(_e49, _e50), _e52);
}

fn glt_cardUv(q_2: vec2<f32>) -> vec2<f32> {
    var q_3: vec2<f32>;

    q_3 = q_2;
    let _e13 = q_3;
    let _e15 = glt_ratio;
    let _e17 = q_3;
    return clamp((vec2<f32>((_e13.x / _e15), _e17.y) + vec2(0.5f)), vec2(0f), vec2(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var size: f32;
    var away: f32;
    var turn: f32;
    var a: f32;
    var r: f32;
    var cr: f32;
    var sr: f32;
    var U_2: vec3<f32>;
    var V_2: vec3<f32>;
    var N_2: vec3<f32>;
    var dist: f32 = 1.6666666f;
    var seen: vec2<f32>;
    var rel_2: vec3<f32>;
    var fade: f32;
    var shadowAmount: f32;
    var p_4: vec2<f32>;
    var color: vec4<f32>;
    var ds: vec3<f32>;
    var hs: vec3<f32>;
    var blur: f32;
    var sd: f32;
    var sh: f32;
    var d_2: vec3<f32>;
    var hit: vec3<f32>;
    var dn_1: f32;
    var grazing: f32;
    var e_1: f32;
    var m: f32;
    var card: vec4<f32>;
    var front: bool;
    var local: vec3<f32>;
    var facing: vec3<f32>;
    var lit: f32;
    var local_1: f32;
    var shade: f32;
    var glint: f32;
    var mixed: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    t = clamp((_e13 / 0.95f), 0f, 1f);
    let _e22 = t;
    let _e24 = t;
    let _e28 = t;
    size = exp((((-2.8f * _e22) * _e24) * (0.4f + (0.6f * _e28))));
    let _e35 = size;
    away = (1f - _e35);
    let _e38 = t;
    let _e39 = t;
    let _e43 = t;
    turn = ((_e38 * _e39) * (3f - (2f * _e43)));
    let _e53 = turn;
    a = (12.566371f * _e53);
    let _e61 = turn;
    r = (0.9424779f * _e61);
    let _e64 = r;
    cr = cos(_e64);
    let _e67 = r;
    sr = sin(_e67);
    let _e74 = cr;
    let _e75 = sr;
    let _e76 = glt_roll(vec3<f32>(1f, 0f, 0f), _e74, _e75);
    U_2 = _e76;
    let _e79 = a;
    let _e81 = a;
    let _e84 = cr;
    let _e85 = sr;
    let _e86 = glt_roll(vec3<f32>(0f, cos(_e79), sin(_e81)), _e84, _e85);
    V_2 = _e86;
    let _e89 = a;
    let _e92 = a;
    let _e95 = cr;
    let _e96 = sr;
    let _e97 = glt_roll(vec3<f32>(0f, -(sin(_e89)), cos(_e92)), _e95, _e96);
    N_2 = _e97;
    let _e106 = away;
    let _e110 = t;
    let _e113 = t;
    seen = ((glt_direction * _e106) + vec2<f32>(0f, ((0.12f * _e110) * (1f - _e113))));
    let _e119 = seen;
    let _e120 = size;
    let _e122 = (_e119 / vec2(_e120));
    let _e123 = dist;
    let _e124 = size;
    rel_2 = vec3<f32>(_e122.x, _e122.y, (_e123 / _e124));
    let _e133 = t;
    fade = (1f - smoothstep(0.8f, 1f, _e133));
    let _e140 = size;
    let _e143 = fade;
    shadowAmount = ((0.42000002f * sqrt(_e140)) * _e143);
    let _e146 = uv_1;
    let _e150 = glt_ratio;
    let _e152 = uv_1;
    p_4 = vec2<f32>(((_e146.x - 0.5f) * _e150), (_e152.y - 0.5f));
    let _e158 = uv_1;
    let _e159 = glt_getToColor(_e158);
    color = _e159;
    let _e161 = shadowAmount;
    if (_e161 > 0f) {
        {
            let _e164 = p_4;
            let _e171 = t;
            let _e176 = size;
            let _e178 = (_e164 - ((vec2<f32>(-0.05f, -0.08f) * min((4f * _e171), 1f)) * _e176));
            let _e179 = dist;
            ds = vec3<f32>(_e178.x, _e178.y, _e179);
            let _e184 = ds;
            let _e185 = rel_2;
            let _e186 = U_2;
            let _e187 = V_2;
            let _e188 = N_2;
            let _e189 = glt_castOnCard(_e184, _e185, _e186, _e187, _e188);
            hs = _e189;
            let _e191 = hs;
            if (_e191.z > 0f) {
                {
                    let _e198 = t;
                    let _e203 = size;
                    blur = (0.005f + ((0.06f * min((3f * _e198), 1f)) * _e203));
                    let _e207 = hs;
                    let _e209 = glt_cardDistance(_e207.xy);
                    let _e210 = ds;
                    let _e211 = N_2;
                    let _e214 = ds;
                    let _e220 = hs;
                    sd = ((_e209 * max((abs(dot(_e210, _e211)) / length(_e214)), 0.05f)) / _e220.z);
                    let _e225 = blur;
                    let _e227 = blur;
                    let _e228 = sd;
                    let _e231 = hs;
                    let _e233 = glt_cardUv(_e231.xy);
                    let _e234 = glt_getFromColor(_e233);
                    sh = ((1f - smoothstep(-(_e225), _e227, _e228)) * _e234.w);
                    let _e238 = color;
                    let _e240 = color;
                    let _e243 = shadowAmount;
                    let _e244 = sh;
                    let _e247 = (_e240.xyz * (1f - (_e243 * _e244)));
                    color.x = _e247.x;
                    color.y = _e247.y;
                    color.z = _e247.z;
                }
            }
        }
    }
    let _e254 = p_4;
    let _e255 = dist;
    d_2 = vec3<f32>(_e254.x, _e254.y, _e255);
    let _e260 = d_2;
    let _e261 = rel_2;
    let _e262 = U_2;
    let _e263 = V_2;
    let _e264 = N_2;
    let _e265 = glt_castOnCard(_e260, _e261, _e262, _e263, _e264);
    hit = _e265;
    let _e267 = hit;
    if (_e267.z <= 0f) {
        let _e271 = color;
        return _e271;
    }
    let _e272 = d_2;
    let _e273 = N_2;
    dn_1 = dot(_e272, _e273);
    let _e276 = dn_1;
    let _e278 = d_2;
    grazing = max((abs(_e276) / length(_e278)), 0.05f);
    let _e285 = t;
    let _e290 = hit;
    let _e293 = grazing;
    e_1 = (((glt_EDGE * min((20f * _e285), 1f)) * _e290.z) / _e293);
    let _e297 = hit;
    let _e299 = glt_cardDistance(_e297.xy);
    let _e300 = e_1;
    let _e308 = fade;
    m = (clamp((0.5f - (_e299 / max(_e300, 0.000001f))), 0f, 1f) * _e308);
    let _e311 = m;
    if (_e311 <= 0f) {
        let _e314 = color;
        return _e314;
    }
    let _e315 = hit;
    let _e317 = glt_cardUv(_e315.xy);
    let _e318 = glt_getFromColor(_e317);
    card = _e318;
    let _e320 = dn_1;
    front = (_e320 > 0f);
    let _e324 = front;
    if _e324 {
        let _e325 = N_2;
        local = -(_e325);
    } else {
        let _e327 = N_2;
        local = _e327;
    }
    let _e329 = local;
    facing = _e329;
    let _e333 = facing;
    lit = min(((0.35f + (0.65f * max(dot(_e333, glt_LIGHT), 0f))) / 0.7582f), 1f);
    let _e353 = lit;
    let _e354 = front;
    if _e354 {
        local_1 = 1f;
    } else {
        local_1 = 0.55f;
    }
    let _e358 = local_1;
    shade = mix(1f, (_e353 * _e358), glt_shading);
    let _e362 = front;
    if !(_e362) {
        let _e364 = card;
        let _e366 = card;
        let _e368 = card;
        let _e380 = mix(_e366.xyz, vec3(dot(_e368.xyz, vec3<f32>(0.299f, 0.587f, 0.114f))), vec3(0.28f));
        card.x = _e380.x;
        card.y = _e380.y;
        card.z = _e380.z;
    }
    let _e387 = facing;
    let _e388 = d_2;
    glint = pow(max(dot(_e387, normalize((glt_LIGHT - normalize(_e388)))), 0f), 60f);
    let _e398 = card;
    let _e400 = card;
    let _e402 = shade;
    let _e407 = glint;
    let _e411 = t;
    let _e415 = ((_e400.xyz * _e402) + vec3(((0.24499999f * _e407) * smoothstep(0f, 0.2f, _e411))));
    card.x = _e415.x;
    card.y = _e415.y;
    card.z = _e415.z;
    let _e422 = m;
    if (_e422 >= 1f) {
        let _e425 = card;
        return _e425;
    }
    let _e426 = color;
    let _e428 = color;
    let _e430 = (_e426.xyz * _e428.w);
    let _e431 = color;
    let _e437 = card;
    let _e439 = card;
    let _e441 = (_e437.xyz * _e439.w);
    let _e442 = card;
    let _e448 = m;
    mixed = mix(vec4<f32>(_e430.x, _e430.y, _e430.z, _e431.w), vec4<f32>(_e441.x, _e441.y, _e441.z, _e442.w), vec4(_e448));
    let _e452 = mixed;
    if (_e452.w > 0f) {
        let _e456 = mixed;
        let _e458 = mixed;
        let _e461 = (_e456.xyz / vec3(_e458.w));
        let _e462 = mixed;
        local_2 = vec4<f32>(_e461.x, _e461.y, _e461.z, _e462.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e471 = local_2;
    return _e471;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
