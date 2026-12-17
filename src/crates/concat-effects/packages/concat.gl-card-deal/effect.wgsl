// SPDX-License-Identifier: MIT
// CardDeal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid: vec2<i32> = vec2<i32>(4i, 3i);

const glt_deck: vec2<f32> = vec2<f32>(0.5f, -0.4f);

const glt_spin: f32 = 0.6f;

const glt_shadow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_MAX_CARDS: i32 = 36i;

const glt_DEAL: f32 = 0.16f;

const glt_TOUCH: f32 = 0.55f;

const glt_THROW: f32 = 2.2f;

const glt_SLIDE: f32 = 0.35f;

const glt_LIFT: f32 = 0.45f;

const glt_EYE: f32 = 2.4f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;
    var p_4: vec2<f32>;

    n_1 = n;
    let _e18 = n_1;
    p_4 = fract((vec2(_e18) * vec2<f32>(0.1031f, 0.103f)));
    let _e26 = p_4;
    let _e27 = p_4;
    let _e28 = p_4;
    p_4 = (_e26 + vec2(dot(_e27, (_e28.yx + vec2(33.33f)))));
    let _e36 = p_4;
    let _e38 = p_4;
    let _e41 = p_4;
    return fract(((_e36.x + _e38.y) * _e41.x));
}

fn glt_gridSize() -> vec2<f32> {
    return vec2<f32>(4f, 3f);
}

fn glt_cardTime(j: f32, n_2: f32) -> f32 {
    var j_1: f32;
    var n_3: f32;
    var flight: f32;

    j_1 = j;
    n_3 = n_2;
    let _e22 = n_3;
    flight = (1f / (1f + ((_e22 - 1f) * glt_DEAL)));
    let _e29 = glt_progress;
    let _e30 = j_1;
    let _e32 = flight;
    let _e35 = flight;
    return clamp(((_e29 - ((_e30 * glt_DEAL) * _e32)) / _e35), 0f, 1f);
}

fn glt_cardCell(j_2: f32, g: vec2<f32>) -> vec2<f32> {
    var j_3: f32;
    var g_1: vec2<f32>;
    var row: f32;

    j_3 = j_2;
    g_1 = g;
    let _e20 = j_3;
    let _e21 = g_1;
    row = floor((_e20 / _e21.x));
    let _e26 = j_3;
    let _e27 = row;
    let _e28 = g_1;
    let _e32 = g_1;
    let _e36 = row;
    return vec2<f32>((_e26 - (_e27 * _e28.x)), ((_e32.y - 1f) - _e36));
}

fn glt_cardDist(q: vec2<f32>, size: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var size_1: vec2<f32>;
    var e: vec2<f32>;

    q_1 = q;
    size_1 = size;
    let _e20 = q_1;
    let _e22 = q_1;
    let _e26 = size_1;
    e = (min(_e20, (vec2(1f) - _e22)) * _e26);
    let _e29 = e;
    let _e31 = e;
    return min(_e29.x, _e31.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var g_2: vec2<f32>;
    var n_4: f32;
    var asp: vec2<f32>;
    var size_2: vec2<f32>;
    var p_5: vec2<f32>;
    var origin: vec2<f32>;
    var darkness: f32 = 0.5f;
    var own: vec2<f32>;
    var ownIndex: f32;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var i: i32 = 0i;
    var j_4: f32;
    var u: f32;
    var cell: vec2<f32>;
    var target_: vec2<f32>;
    var way: vec2<f32>;
    var len: f32;
    var side: vec2<f32>;
    var r1_: f32;
    var r2_: f32;
    var local_1: f32;
    var turn: f32;
    var slide: f32;
    var a: f32;
    var s: f32;
    var v1_: f32;
    var f: f32;
    var local_2: f32;
    var e_1: f32;
    var c: vec2<f32>;
    var h: f32;
    var angle: f32;
    var tilt: f32;
    var air: f32;
    var fade: f32;
    var sp: vec2<f32>;
    var ca: f32;
    var sa: f32;
    var rot: mat2x2<f32>;
    var sq: vec2<f32>;
    var soft: f32;
    var sh: f32;
    var dark: f32;
    var d: vec2<f32>;
    var ct: f32;
    var st: f32;
    var den: f32;
    var local_3: f32;
    var k: f32;
    var q_2: vec2<f32>;
    var edge: f32;
    var m: f32;
    var face: vec4<f32>;
    var light: f32;
    var rim: f32;

    uv_1 = uv;
    let _e18 = glt_gridSize();
    g_2 = _e18;
    let _e20 = g_2;
    let _e22 = g_2;
    n_4 = (_e20.x * _e22.y);
    let _e26 = glt_ratio;
    asp = vec2<f32>(_e26, 1f);
    let _e30 = asp;
    let _e31 = g_2;
    size_2 = (_e30 / _e31);
    let _e34 = uv_1;
    let _e35 = asp;
    p_5 = (_e34 * _e35);
    let _e38 = asp;
    origin = (glt_deck * _e38);
    let _e46 = uv_1;
    let _e47 = g_2;
    let _e50 = g_2;
    own = min(floor((_e46 * _e47)), (_e50 - vec2(1f)));
    let _e56 = g_2;
    let _e60 = own;
    let _e63 = g_2;
    let _e66 = own;
    ownIndex = ((((_e56.y - 1f) - _e60.y) * _e63.x) + _e66.x);
    let _e70 = ownIndex;
    let _e71 = n_4;
    let _e72 = glt_cardTime(_e70, _e71);
    if (_e72 >= 1f) {
        let _e75 = uv_1;
        let _e76 = glt_getToColor(_e75);
        local = _e76;
    } else {
        let _e77 = uv_1;
        let _e78 = glt_getFromColor(_e77);
        local = _e78;
    }
    let _e80 = local;
    col = _e80;
    loop {
        let _e84 = i;
        if !((_e84 < glt_MAX_CARDS)) {
            break;
        }
        {
            let _e90 = i;
            j_4 = f32(_e90);
            let _e93 = j_4;
            let _e94 = n_4;
            if (_e93 >= _e94) {
                break;
            }
            let _e96 = j_4;
            let _e97 = n_4;
            let _e98 = glt_cardTime(_e96, _e97);
            u = _e98;
            let _e100 = u;
            if (_e100 <= 0f) {
                break;
            }
            let _e103 = u;
            if (_e103 >= 1f) {
                continue;
            }
            let _e106 = j_4;
            let _e107 = g_2;
            let _e108 = glt_cardCell(_e106, _e107);
            cell = _e108;
            let _e110 = cell;
            let _e114 = size_2;
            target_ = ((_e110 + vec2(0.5f)) * _e114);
            let _e117 = target_;
            let _e118 = origin;
            way = (_e117 - _e118);
            let _e121 = way;
            len = max(length(_e121), 0.001f);
            let _e126 = way;
            let _e129 = way;
            side = vec2<f32>(-(_e126.y), _e129.x);
            let _e133 = j_4;
            let _e136 = glt_hash((_e133 + 1f));
            r1_ = _e136;
            let _e138 = j_4;
            let _e141 = glt_hash((_e138 + 60f));
            r2_ = _e141;
            let _e143 = r2_;
            if (_e143 < 0.5f) {
                local_1 = -1f;
            } else {
                local_1 = 1f;
            }
            let _e150 = local_1;
            turn = _e150;
            let _e152 = size_2;
            let _e155 = len;
            slide = min(((glt_SLIDE * _e152.y) / _e155), 0.5f);
            let _e160 = u;
            a = min((_e160 / glt_TOUCH), 1f);
            let _e165 = u;
            s = clamp(((_e165 - glt_TOUCH) / 0.45f), 0f, 1f);
            let _e176 = slide;
            let _e183 = slide;
            v1_ = (((2f * _e176) * glt_TOUCH) / (0.45f * (1f - _e183)));
            let _e190 = a;
            let _e193 = a;
            let _e195 = a;
            let _e197 = a;
            let _e198 = a;
            let _e200 = a;
            let _e203 = a;
            let _e205 = a;
            let _e208 = a;
            let _e212 = v1_;
            let _e213 = a;
            let _e214 = a;
            let _e216 = a;
            let _e218 = a;
            let _e219 = a;
            f = (((((3f - (2f * _e190)) * _e193) * _e195) + (glt_THROW * ((((_e197 * _e198) * _e200) - ((2f * _e203) * _e205)) + _e208))) + (_e212 * (((_e213 * _e214) * _e216) - (_e218 * _e219))));
            let _e225 = u;
            if (_e225 < glt_TOUCH) {
                let _e228 = slide;
                let _e230 = f;
                local_2 = ((1f - _e228) * _e230);
            } else {
                let _e233 = slide;
                let _e235 = s;
                let _e239 = s;
                local_2 = (1f - ((_e233 * (1f - _e235)) * (1f - _e239)));
            }
            let _e244 = local_2;
            e_1 = _e244;
            let _e246 = origin;
            let _e247 = way;
            let _e248 = e_1;
            let _e251 = side;
            let _e252 = turn;
            let _e256 = r1_;
            let _e260 = e_1;
            c = ((_e246 + (_e247 * _e248)) + (((_e251 * _e252) * (0.05f + (0.05f * _e256))) * sin((glt_PI * _e260))));
            let _e268 = r1_;
            let _e272 = a;
            let _e278 = a;
            h = (((glt_LIFT * (0.7f + (0.3f * _e268))) * sin((glt_PI * _e272))) * (1f - (0.35f * _e278)));
            let _e283 = turn;
            let _e287 = r2_;
            let _e295 = e_1;
            angle = (((((_e283 * glt_spin) * (0.8f + (0.4f * _e287))) * 2f) * glt_PI) * (1f - _e295));
            let _e300 = a;
            let _e304 = angle;
            let _e308 = r1_;
            tilt = ((0.45f * sin((glt_PI * _e300))) * cos(((_e304 * 0.5f) + (6f * _e308))));
            let _e315 = a;
            let _e316 = a;
            air = (1f - (_e315 * _e316));
            let _e322 = u;
            fade = smoothstep(0f, 0.05f, _e322);
            let _e325 = p_5;
            let _e326 = c;
            let _e332 = h;
            sp = (((_e325 - _e326) - (vec2<f32>(0.18f, -0.3f) * _e332)) - vec2<f32>(0.002f, -0.003f));
            let _e341 = angle;
            ca = cos(_e341);
            let _e344 = angle;
            sa = sin(_e344);
            let _e347 = ca;
            let _e348 = sa;
            let _e350 = sa;
            let _e351 = ca;
            rot = mat2x2<f32>(vec2<f32>(_e347, -(_e348)), vec2<f32>(_e350, _e351));
            let _e356 = rot;
            let _e357 = sp;
            let _e359 = size_2;
            sq = (((_e356 * _e357) / _e359) + vec2(0.5f));
            let _e367 = h;
            soft = (0.006f + (0.08f * _e367));
            let _e371 = soft;
            let _e373 = soft;
            let _e374 = sq;
            let _e375 = size_2;
            let _e376 = glt_cardDist(_e374, _e375);
            sh = smoothstep(-(_e371), _e373, _e376);
            let _e381 = s;
            let _e386 = h;
            let _e390 = air;
            dark = mix((0.8f * (1f - _e381)), (0.65f - ((0.3f * _e386) / glt_LIFT)), _e390);
            let _e393 = col;
            let _e395 = col;
            let _e398 = fade;
            let _e399 = darkness;
            let _e401 = dark;
            let _e403 = sh;
            let _e406 = (_e395.xyz * (1f - (((_e398 * _e399) * _e401) * _e403)));
            col.x = _e406.x;
            col.y = _e406.y;
            col.z = _e406.z;
            let _e413 = rot;
            let _e414 = p_5;
            let _e415 = c;
            let _e418 = h;
            d = (((_e413 * (_e414 - _e415)) * (glt_EYE - _e418)) / vec2(2.4f));
            let _e425 = tilt;
            ct = cos(_e425);
            let _e428 = tilt;
            st = sin(_e428);
            let _e431 = ct;
            let _e433 = d;
            let _e435 = st;
            den = ((glt_EYE * _e431) + (_e433.y * _e435));
            let _e439 = den;
            if (_e439 > 0.001f) {
                let _e442 = ct;
                let _e444 = den;
                local_3 = ((glt_EYE * _e442) / _e444);
            } else {
                local_3 = 1000f;
            }
            let _e448 = local_3;
            k = _e448;
            let _e450 = k;
            let _e451 = d;
            let _e454 = k;
            let _e455 = d;
            let _e458 = ct;
            let _e461 = k;
            let _e464 = st;
            let _e468 = size_2;
            q_2 = ((vec2<f32>((_e450 * _e451.x), (((_e454 * _e455.y) * _e458) + ((glt_EYE * (1f - _e461)) * _e464))) / _e468) + vec2(0.5f));
            let _e476 = air;
            let _e482 = s;
            edge = ((glt_EDGE * (1f + (2f * _e476))) * min((10f * (1f - _e482)), 1f));
            let _e489 = fade;
            let _e490 = q_2;
            let _e491 = size_2;
            let _e492 = glt_cardDist(_e490, _e491);
            let _e493 = edge;
            m = (_e489 * clamp(((_e492 / max(_e493, 0.000001f)) + 0.5f), 0f, 1f));
            let _e504 = m;
            if (_e504 > 0f) {
                {
                    let _e507 = cell;
                    let _e508 = q_2;
                    let _e515 = g_2;
                    let _e517 = glt_getToColor(((_e507 + clamp(_e508, vec2(0f), vec2(1f))) / _e515));
                    face = _e517;
                    let _e521 = st;
                    let _e525 = turn;
                    let _e527 = angle;
                    light = (1f + ((0.6f * _e521) * (0.6f - ((0.4f * _e525) * sin(_e527)))));
                    let _e537 = q_2;
                    let _e538 = size_2;
                    let _e539 = glt_cardDist(_e537, _e538);
                    rim = (1f - smoothstep(0f, 0.008f, _e539));
                    let _e543 = face;
                    let _e545 = face;
                    let _e547 = light;
                    let _e549 = face;
                    let _e553 = face;
                    let _e557 = air;
                    let _e559 = rim;
                    let _e562 = mix(min((_e545.xyz * _e547), vec3(_e549.w)), vec3(_e553.w), vec3(((0.45f * _e557) * _e559)));
                    face.x = _e562.x;
                    face.y = _e562.y;
                    face.z = _e562.z;
                    let _e569 = col;
                    let _e570 = face;
                    let _e571 = m;
                    col = mix(_e569, _e570, vec4(_e571));
                }
            }
        }
        continuing {
            let _e87 = i;
            i = (_e87 + 1i);
        }
    }
    let _e574 = col;
    return _e574;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
