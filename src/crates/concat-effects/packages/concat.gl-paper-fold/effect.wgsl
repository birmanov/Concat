// SPDX-License-Identifier: MIT
// PaperFold from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0.5f);

const glt_tilt: f32 = 0.6f;

const glt_shading: f32 = 0.6f;

const glt_paper: vec4<f32> = vec4<f32>(0.95f, 0.94f, 0.9f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0015f;

const glt_SHOW: f32 = 0.1f;

const glt_CREASE: f32 = 0.02f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.3995f, 0.4494f, 0.799f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_front(st: vec2<f32>) -> vec4<f32> {
    var st_1: vec2<f32>;

    st_1 = st;
    let _e14 = st_1;
    let _e15 = glt_ratio;
    let _e19 = glt_getFromColor((_e14 / vec2<f32>(_e15, 1f)));
    return _e19;
}

fn glt_back(st_2: vec2<f32>) -> vec4<f32> {
    var st_3: vec2<f32>;
    var c: vec4<f32>;

    st_3 = st_2;
    let _e14 = st_3;
    let _e15 = glt_front(_e14);
    c = _e15;
    let _e23 = c;
    let _e27 = mix(vec3<f32>(0.95f, 0.94f, 0.9f), _e23.xyz, vec3(0.1f));
    let _e28 = c;
    return vec4<f32>(_e27.x, _e27.y, _e27.z, (_e28.w * 1f));
}

fn glt_topFace(st_4: vec2<f32>, second: bool) -> vec4<f32> {
    var st_5: vec2<f32>;
    var second_1: bool;
    var local: vec4<f32>;

    st_5 = st_4;
    second_1 = second;
    let _e16 = second_1;
    if _e16 {
        let _e17 = glt_ratio;
        let _e18 = st_5;
        let _e21 = st_5;
        let _e24 = glt_back(vec2<f32>((_e17 - _e18.x), _e21.y));
        local = _e24;
    } else {
        let _e25 = st_5;
        let _e26 = glt_front(_e25);
        local = _e26;
    }
    let _e28 = local;
    return _e28;
}

fn glt_inside(p_4: vec2<f32>, h: f32, k: f32) -> f32 {
    var p_5: vec2<f32>;
    var h_1: f32;
    var k_1: f32;

    p_5 = p_4;
    h_1 = h;
    k_1 = k;
    let _e18 = p_5;
    let _e20 = h_1;
    let _e21 = p_5;
    let _e25 = p_5;
    let _e27 = k_1;
    let _e28 = p_5;
    return min(min(_e18.x, (_e20 - _e21.x)), min(_e25.y, (_e27 - _e28.y)));
}

fn glt_hitFlap(o: vec3<f32>, v: vec3<f32>, h_2: f32, n: vec3<f32>, along: vec3<f32>) -> vec3<f32> {
    var o_1: vec3<f32>;
    var v_1: vec3<f32>;
    var h_3: f32;
    var n_1: vec3<f32>;
    var along_1: vec3<f32>;
    var den: f32;
    var hinge: vec3<f32>;
    var t: f32;
    var q: vec3<f32>;

    o_1 = o;
    v_1 = v;
    h_3 = h_2;
    n_1 = n;
    along_1 = along;
    let _e22 = n_1;
    let _e23 = v_1;
    den = dot(_e22, _e23);
    let _e26 = den;
    if (abs(_e26) < 0.00001f) {
        return vec3<f32>(-1f, 0f, 0f);
    }
    let _e35 = h_3;
    hinge = vec3<f32>(_e35, 0f, 0f);
    let _e40 = n_1;
    let _e41 = hinge;
    let _e42 = o_1;
    let _e45 = den;
    t = (dot(_e40, (_e41 - _e42)) / _e45);
    let _e48 = o_1;
    let _e49 = t;
    let _e50 = v_1;
    q = (_e48 + (_e49 * _e50));
    let _e54 = t;
    let _e55 = q;
    let _e56 = hinge;
    let _e58 = along_1;
    let _e60 = q;
    return vec3<f32>(_e54, dot((_e55 - _e56), _e58), _e60.y);
}

fn glt_shadowAt(q_1: vec3<f32>, l: vec3<f32>, h_4: f32, k_2: f32, n_2: vec3<f32>, along_2: vec3<f32>) -> f32 {
    var q_2: vec3<f32>;
    var l_1: vec3<f32>;
    var h_5: f32;
    var k_3: f32;
    var n_3: vec3<f32>;
    var along_3: vec3<f32>;
    var sh: f32 = 0f;
    var soft: f32;
    var hit: vec3<f32>;
    var height: f32;
    var soft_1: f32;

    q_2 = q_1;
    l_1 = l;
    h_5 = h_4;
    k_3 = k_2;
    n_3 = n_2;
    along_3 = along_2;
    let _e26 = q_2;
    if (_e26.z < -0.0001f) {
        {
            let _e33 = q_2;
            soft = (0.004f - (0.4f * _e33.z));
            let _e38 = soft;
            let _e40 = soft;
            let _e41 = q_2;
            let _e43 = q_2;
            let _e45 = l_1;
            let _e48 = l_1;
            let _e52 = h_5;
            let _e53 = k_3;
            let _e54 = glt_inside((_e41.xy - ((_e43.z / _e45.z) * _e48.xy)), _e52, _e53);
            sh = smoothstep(-(_e38), _e40, _e54);
        }
    }
    let _e56 = q_2;
    let _e57 = l_1;
    let _e58 = h_5;
    let _e59 = n_3;
    let _e60 = along_3;
    let _e61 = glt_hitFlap(_e56, _e57, _e58, _e59, _e60);
    hit = _e61;
    let _e63 = hit;
    if (_e63.x > 0f) {
        {
            let _e67 = hit;
            let _e69 = l_1;
            height = (_e67.x * _e69.z);
            let _e75 = height;
            soft_1 = (0.004f + (0.3f * _e75));
            let _e79 = sh;
            let _e81 = n_3;
            let _e84 = n_3;
            let _e89 = soft_1;
            let _e91 = soft_1;
            let _e92 = hit;
            let _e94 = h_5;
            let _e95 = k_3;
            let _e96 = glt_inside(_e92.yz, _e94, _e95);
            let _e101 = height;
            sh = max(_e79, ((min(((4f * _e81.x) * _e84.x), 1f) * smoothstep(-(_e89), _e91, _e96)) / (1f + (3f * _e101))));
        }
    }
    let _e106 = sh;
    return _e106;
}

fn glt_toSheet(v_2: vec3<f32>, yaw: vec2<f32>, pitch: vec2<f32>, spin: vec2<f32>) -> vec3<f32> {
    var v_3: vec3<f32>;
    var yaw_1: vec2<f32>;
    var pitch_1: vec2<f32>;
    var spin_1: vec2<f32>;

    v_3 = v_2;
    yaw_1 = yaw;
    pitch_1 = pitch;
    spin_1 = spin;
    let _e20 = yaw_1;
    let _e22 = v_3;
    let _e25 = yaw_1;
    let _e27 = v_3;
    let _e31 = v_3;
    let _e33 = yaw_1;
    let _e35 = v_3;
    let _e38 = yaw_1;
    let _e40 = v_3;
    v_3 = vec3<f32>(((_e20.x * _e22.x) + (_e25.y * _e27.z)), _e31.y, ((_e33.x * _e35.z) - (_e38.y * _e40.x)));
    let _e45 = v_3;
    let _e47 = pitch_1;
    let _e49 = v_3;
    let _e52 = pitch_1;
    let _e54 = v_3;
    let _e58 = pitch_1;
    let _e60 = v_3;
    let _e63 = pitch_1;
    let _e65 = v_3;
    v_3 = vec3<f32>(_e45.x, ((_e47.x * _e49.y) + (_e52.y * _e54.z)), ((_e58.x * _e60.z) - (_e63.y * _e65.y)));
    let _e70 = spin_1;
    let _e72 = v_3;
    let _e75 = spin_1;
    let _e77 = v_3;
    let _e81 = spin_1;
    let _e83 = v_3;
    let _e86 = spin_1;
    let _e88 = v_3;
    let _e92 = v_3;
    return vec3<f32>(((_e70.x * _e72.x) + (_e75.y * _e77.y)), ((_e81.x * _e83.y) - (_e86.y * _e88.x)), _e92.z);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var w: f32;
    var shade: f32 = 0.6f;
    var s: f32;
    var second_2: bool;
    var local_1: f32;
    var x: f32;
    var a: f32;
    var f: f32;
    var turn: f32;
    var yaw_2: vec2<f32>;
    var pitch_2: vec2<f32>;
    var dist: f32;
    var recede: f32;
    var local_2: vec2<f32>;
    var dir: vec2<f32>;
    var c_1: vec2<f32>;
    var reach: f32;
    var lift: f32;
    var local_3: f32;
    var turned: f32;
    var spin_2: vec2<f32>;
    var center: vec3<f32>;
    var eye: vec3<f32>;
    var e: vec3<f32>;
    var d: vec3<f32>;
    var l_2: vec3<f32>;
    var local_4: f32;
    var h_6: f32;
    var local_5: f32;
    var k_4: f32;
    var creased: f32;
    var n_4: vec3<f32>;
    var along_4: vec3<f32>;
    var col: vec4<f32>;
    var g: vec3<f32>;
    var local_6: f32;
    var t_1: f32;
    var p_6: vec3<f32>;
    var m: f32;
    var local_7: vec2<f32>;
    var img: vec4<f32>;
    var sh_1: f32;
    var hit_1: vec3<f32>;
    var r: f32;
    var dr: f32;
    var fore: f32;
    var mf: f32;
    var up: bool;
    var st_6: vec2<f32>;
    var local_8: vec4<f32>;
    var img_1: vec4<f32>;
    var local_9: vec3<f32>;
    var lit: f32;

    uv_1 = uv;
    let _e14 = glt_ratio;
    w = _e14;
    let _e24 = glt_progress;
    s = (2f * smoothstep(0f, 0.62f, _e24));
    let _e28 = s;
    second_2 = (_e28 > 1f);
    let _e32 = second_2;
    if _e32 {
        let _e33 = s;
        local_1 = (_e33 - 1f);
    } else {
        let _e36 = s;
        local_1 = _e36;
    }
    let _e38 = local_1;
    x = _e38;
    let _e40 = x;
    let _e41 = x;
    let _e42 = x;
    let _e46 = x;
    a = (glt_PI * mix(_e40, ((_e41 * _e42) * (3f - (2f * _e46))), 0.6f));
    let _e54 = glt_progress;
    f = clamp(((_e54 - 0.5f) / 0.47f), 0f, 1f);
    let _e69 = glt_progress;
    let _e73 = glt_progress;
    turn = (0.6f * (smoothstep(0f, 0.25f, _e69) - smoothstep(0.4f, 0.8f, _e73)));
    let _e79 = turn;
    let _e83 = turn;
    yaw_2 = vec2<f32>(cos((0.45f * _e79)), sin((0.45f * _e83)));
    let _e89 = turn;
    let _e93 = turn;
    pitch_2 = vec2<f32>(cos((0.55f * _e89)), -(sin((0.55f * _e93))));
    let _e100 = w;
    dist = (2.5f * max(_e100, 1f));
    let _e105 = dist;
    let _e108 = turn;
    recede = ((_e105 * 0.35f) * _e108);
    if true {
        local_2 = vec2<f32>(0.8944272f, 0.4472136f);
    } else {
        local_2 = vec2<f32>(1f, 0f);
    }
    let _e129 = local_2;
    dir = _e129;
    let _e132 = w;
    let _e135 = w;
    let _e137 = s;
    let _e144 = s;
    c_1 = vec2<f32>(((0.5f * _e132) - ((0.25f * _e135) * min(_e137, 1f))), (0.5f - (0.25f * max((_e144 - 1f), 0f))));
    let _e154 = dir;
    let _e157 = w;
    let _e159 = dir;
    let _e165 = w;
    reach = (((0.5f * ((abs(_e154.x) * _e157) + abs(_e159.y))) + length(vec2<f32>((0.25f * _e165), 0.25f))) + 0.4f);
    let _e177 = f;
    lift = (0.3f * smoothstep(0f, 0.5f, _e177));
    let _e181 = dir;
    if (_e181.x < 0f) {
        local_3 = 0.7f;
    } else {
        local_3 = -0.7f;
    }
    let _e189 = local_3;
    let _e190 = f;
    let _e192 = f;
    turned = ((_e189 * _e190) * _e192);
    let _e195 = turned;
    let _e197 = turned;
    spin_2 = vec2<f32>(cos(_e195), sin(_e197));
    let _e202 = w;
    let _e206 = dir;
    let _e207 = reach;
    let _e209 = f;
    let _e211 = f;
    let _e213 = (vec2<f32>((0.5f * _e202), 0.5f) + (((_e206 * _e207) * _e209) * _e211));
    let _e214 = recede;
    center = vec3<f32>(_e213.x, _e213.y, -(_e214));
    let _e221 = w;
    let _e224 = dist;
    eye = vec3<f32>((0.5f * _e221), 0.5f, _e224);
    let _e227 = eye;
    let _e228 = center;
    let _e230 = yaw_2;
    let _e231 = pitch_2;
    let _e232 = spin_2;
    let _e233 = glt_toSheet((_e227 - _e228), _e230, _e231, _e232);
    let _e234 = c_1;
    e = (_e233 + vec3<f32>(_e234.x, _e234.y, 0f));
    let _e241 = uv_1;
    let _e243 = w;
    let _e245 = uv_1;
    let _e249 = eye;
    let _e251 = yaw_2;
    let _e252 = pitch_2;
    let _e253 = spin_2;
    let _e254 = glt_toSheet((vec3<f32>((_e241.x * _e243), _e245.y, 0f) - _e249), _e251, _e252, _e253);
    d = _e254;
    let _e256 = yaw_2;
    let _e257 = pitch_2;
    let _e258 = spin_2;
    let _e259 = glt_toSheet(glt_LIGHT, _e256, _e257, _e258);
    l_2 = _e259;
    let _e261 = second_2;
    if _e261 {
        {
            let _e262 = e;
            let _e264 = e;
            let _e265 = _e264.yx;
            e.x = _e265.x;
            e.y = _e265.y;
            let _e270 = d;
            let _e272 = d;
            let _e273 = _e272.yx;
            d.x = _e273.x;
            d.y = _e273.y;
            let _e278 = l_2;
            let _e280 = l_2;
            let _e281 = _e280.yx;
            l_2.x = _e281.x;
            l_2.y = _e281.y;
        }
    }
    let _e286 = second_2;
    if _e286 {
        local_4 = 0.5f;
    } else {
        let _e289 = w;
        local_4 = (0.5f * _e289);
    }
    let _e292 = local_4;
    h_6 = _e292;
    let _e294 = second_2;
    if _e294 {
        let _e296 = w;
        local_5 = (0.5f * _e296);
    } else {
        local_5 = 1f;
    }
    let _e300 = local_5;
    k_4 = _e300;
    let _e302 = a;
    creased = sin(_e302);
    let _e305 = creased;
    let _e308 = a;
    n_4 = vec3<f32>(-(_e305), 0f, cos(_e308));
    let _e312 = a;
    let _e315 = creased;
    along_4 = vec3<f32>(cos(_e312), 0f, _e315);
    let _e318 = uv_1;
    let _e319 = glt_getToColor(_e318);
    col = _e319;
    let _e321 = d;
    if (_e321.z < 0f) {
        {
            let _e325 = e;
            let _e326 = d;
            let _e327 = e;
            let _e329 = lift;
            let _e332 = d;
            g = (_e325 + ((_e326 * (_e327.z + _e329)) / vec3(-(_e332.z))));
            let _e339 = col;
            let _e341 = col;
            let _e345 = shade;
            let _e348 = f;
            let _e349 = f;
            let _e353 = g;
            let _e354 = l_2;
            let _e355 = h_6;
            let _e356 = k_4;
            let _e357 = n_4;
            let _e358 = along_4;
            let _e359 = glt_shadowAt(_e353, _e354, _e355, _e356, _e357, _e358);
            let _e362 = (_e341.xyz * (1f - (((0.7f * _e345) * (1f - (_e348 * _e349))) * _e359)));
            col.x = _e362.x;
            col.y = _e362.y;
            col.z = _e362.z;
        }
    }
    let _e369 = d;
    if (_e369.z < 0f) {
        let _e373 = e;
        let _e375 = d;
        local_6 = (_e373.z / -(_e375.z));
    } else {
        local_6 = -1f;
    }
    let _e382 = local_6;
    t_1 = _e382;
    let _e384 = e;
    let _e385 = t_1;
    let _e386 = d;
    p_6 = (_e384 + (_e385 * _e386));
    let _e390 = p_6;
    let _e392 = h_6;
    let _e393 = k_4;
    let _e394 = glt_inside(_e390.xy, _e392, _e393);
    let _e395 = t_1;
    m = clamp(((_e394 / (glt_EDGE * _e395)) + 1f), 0f, 1f);
    let _e404 = t_1;
    let _e407 = m;
    if ((_e404 > 0f) && (_e407 > 0f)) {
        {
            let _e411 = second_2;
            if _e411 {
                let _e412 = p_6;
                local_7 = _e412.yx;
            } else {
                let _e414 = p_6;
                local_7 = _e414.xy;
            }
            let _e417 = local_7;
            let _e418 = second_2;
            let _e419 = glt_topFace(_e417, _e418);
            img = _e419;
            let _e421 = p_6;
            let _e422 = l_2;
            let _e423 = h_6;
            let _e424 = k_4;
            let _e425 = n_4;
            let _e426 = along_4;
            let _e427 = glt_shadowAt(_e421, _e422, _e423, _e424, _e425, _e426);
            sh_1 = _e427;
            let _e429 = img;
            let _e431 = img;
            let _e435 = shade;
            let _e437 = sh_1;
            let _e442 = shade;
            let _e444 = creased;
            let _e446 = h_6;
            let _e447 = p_6;
            let _e457 = (_e431.xyz * ((1f - ((0.7f * _e435) * _e437)) * (1f - (((0.5f * _e442) * _e444) * exp((-(abs((_e446 - _e447.x))) / glt_CREASE))))));
            img.x = _e457.x;
            img.y = _e457.y;
            img.z = _e457.z;
            let _e464 = col;
            let _e465 = img;
            let _e466 = m;
            col = mix(_e464, _e465, vec4(_e466));
        }
    }
    let _e469 = e;
    let _e470 = d;
    let _e471 = h_6;
    let _e472 = n_4;
    let _e473 = along_4;
    let _e474 = glt_hitFlap(_e469, _e470, _e471, _e472, _e473);
    hit_1 = _e474;
    let _e476 = hit_1;
    if (_e476.x > 0f) {
        {
            let _e480 = hit_1;
            r = _e480.y;
            let _e483 = along_4;
            let _e484 = d;
            dr = dot(_e483, normalize(_e484));
            let _e489 = dr;
            let _e490 = dr;
            fore = sqrt(max((1f - (_e489 * _e490)), 0.0025f));
            let _e497 = r;
            let _e498 = h_6;
            let _e499 = r;
            let _e502 = fore;
            let _e504 = hit_1;
            let _e506 = k_4;
            let _e507 = hit_1;
            let _e512 = hit_1;
            mf = clamp(((min((min(_e497, (_e498 - _e499)) * _e502), min(_e504.z, (_e506 - _e507.z))) / (glt_EDGE * _e512.x)) + 1f), 0f, 1f);
            let _e522 = mf;
            if (_e522 > 0f) {
                {
                    let _e525 = n_4;
                    let _e526 = e;
                    let _e527 = h_6;
                    up = (dot(_e525, (_e526 - vec3<f32>(_e527, 0f, 0f))) > 0f);
                    let _e536 = h_6;
                    let _e537 = r;
                    let _e539 = hit_1;
                    st_6 = vec2<f32>((_e536 + _e537), _e539.z);
                    let _e543 = second_2;
                    if _e543 {
                        let _e544 = st_6;
                        st_6 = _e544.yx;
                    }
                    let _e546 = up;
                    if _e546 {
                        let _e547 = st_6;
                        let _e548 = second_2;
                        let _e549 = glt_topFace(_e547, _e548);
                        local_8 = _e549;
                    } else {
                        let _e550 = st_6;
                        let _e551 = glt_back(_e550);
                        local_8 = _e551;
                    }
                    let _e553 = local_8;
                    img_1 = _e553;
                    let _e555 = up;
                    if _e555 {
                        let _e556 = n_4;
                        local_9 = _e556;
                    } else {
                        let _e557 = n_4;
                        local_9 = -(_e557);
                    }
                    let _e560 = local_9;
                    let _e561 = l_2;
                    let _e563 = l_2;
                    lit = (dot(_e560, _e561) - _e563.z);
                    let _e567 = img_1;
                    let _e569 = img_1;
                    let _e573 = shade;
                    let _e575 = lit;
                    let _e582 = shade;
                    let _e584 = creased;
                    let _e586 = r;
                    let _e594 = (_e569.xyz * (max((1f + ((0.6f * _e573) * _e575)), 0f) * (1f - (((0.5f * _e582) * _e584) * exp((-(abs(_e586)) / glt_CREASE))))));
                    img_1.x = _e594.x;
                    img_1.y = _e594.y;
                    img_1.z = _e594.z;
                    let _e601 = col;
                    let _e602 = img_1;
                    let _e603 = mf;
                    col = mix(_e601, _e602, vec4(_e603));
                }
            }
        }
    }
    let _e606 = col;
    return _e606;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
