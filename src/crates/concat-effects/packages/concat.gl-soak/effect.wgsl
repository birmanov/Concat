// SPDX-License-Identifier: MIT
// Soak from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.45f, 0.55f);

const glt_seeThrough: f32 = 0.3f;

const glt_sag: f32 = 0.6f;

const glt_TEAR: f32 = 0.3f;

const glt_F: f32 = 1.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    q = fract((_e10.xyx * 0.1031f));
    let _e16 = q;
    let _e17 = q;
    let _e18 = q;
    q = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = q;
    let _e28 = q;
    let _e31 = q;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    i = floor(_e10);
    let _e13 = p_7;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash(_e26);
    let _e28 = i;
    let _e33 = glt_hash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e47 = glt_hash((_e43 + vec2(1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e47, _e48.x), _e51.y);
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    x_1 = clamp(_e10, 0f, 1f);
    let _e14 = x_1;
    let _e15 = x_1;
    let _e19 = x_1;
    return ((_e14 * _e15) * (3f - (2f * _e19)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_bowl(r: f32, rr: f32) -> f32 {
    var r_1: f32;
    var rr_1: f32;
    var s: f32;

    r_1 = r;
    rr_1 = rr;
    let _e12 = r_1;
    let _e13 = rr_1;
    s = min((_e12 / _e13), 1f);
    let _e19 = s;
    let _e20 = s;
    let _e24 = s;
    let _e25 = s;
    return ((1f - (_e19 * _e20)) * (1f - (_e24 * _e25)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var R: vec2<f32>;
    var c: vec2<f32>;
    var P: vec2<f32>;
    var far: f32;
    var p_8: f32;
    var d: vec2<f32>;
    var r_2: f32;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var ragW: f32;
    var ragH: f32;
    var stain: f32;
    var rw: f32;
    var th: f32;
    var rh: f32;
    var rr_2: f32;
    var depth: f32;
    var droop: f32;
    var S: vec2<f32>;
    var i_1: i32 = 0i;
    var outside: f32;
    var s_1: f32;
    var z: f32;
    var slope: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var wetEdge: f32;
    var wet: f32;
    var soak: f32;
    var n: vec2<f32>;
    var n0_: f32;
    var cockle: f32;
    var paper: vec3<f32>;
    var tide: f32;
    var rim: f32;
    var sheet: vec4<f32>;
    var fall: f32;
    var zp: f32;
    var Sp: vec2<f32>;
    var inPlug: f32;
    var plug: vec4<f32>;
    var below: vec4<f32>;
    var hole: f32;

    uv_1 = uv;
    let _e10 = glt_ratio;
    R = vec2<f32>(_e10, 1f);
    let _e14 = R;
    c = (glt_center * _e14);
    let _e17 = uv_1;
    let _e18 = R;
    P = (_e17 * _e18);
    let _e21 = c;
    let _e22 = R;
    let _e23 = c;
    far = length(max(_e21, (_e22 - _e23)));
    let _e28 = glt_progress;
    p_8 = _e28;
    let _e30 = P;
    let _e31 = c;
    d = (_e30 - _e31);
    let _e34 = d;
    r_2 = length(_e34);
    let _e37 = r_2;
    if (_e37 > 0.00001f) {
        let _e40 = d;
        let _e41 = r_2;
        local = (_e40 / vec2(_e41));
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e48 = local;
    dir = _e48;
    let _e52 = dir;
    let _e58 = glt_noise(((_e52 * 2.2f) + vec2(3.1f)));
    let _e64 = dir;
    let _e70 = glt_noise(((_e64 * 7f) + vec2(9f)));
    ragW = ((1f + (0.35f * (_e58 - 0.5f))) + (0.12f * (_e70 - 0.5f)));
    let _e78 = dir;
    let _e84 = glt_noise(((_e78 * 2.6f) + vec2(5.7f)));
    let _e90 = dir;
    let _e96 = glt_noise(((_e90 * 6f) + vec2(1.3f)));
    ragH = ((1f + (0.3f * (_e84 - 0.5f))) + (0.12f * (_e96 - 0.5f)));
    let _e103 = far;
    let _e105 = p_8;
    let _e108 = glt_ease((_e105 / 0.7f));
    stain = ((1.35f * _e103) * _e108);
    let _e111 = stain;
    let _e112 = ragW;
    rw = (_e111 * _e112);
    let _e115 = p_8;
    th = clamp(((_e115 - glt_TEAR) / 0.7f), 0f, 1f);
    let _e126 = far;
    let _e128 = th;
    let _e132 = ragH;
    rh = (((1.3f * _e126) * pow(_e128, 1.3f)) * _e132);
    let _e136 = stain;
    rr_2 = max((0.8f * _e136), 0.001f);
    let _e144 = rr_2;
    let _e148 = p_8;
    let _e150 = glt_ease((_e148 / glt_TEAR));
    let _e153 = th;
    let _e156 = glt_ease((_e153 / 0.15f));
    depth = (((0.36f * min(_e144, 0.5f)) * _e150) * (1f - _e156));
    let _e163 = th;
    let _e166 = glt_ease((_e163 / 0.06f));
    let _e169 = th;
    let _e172 = glt_ease((_e169 / 0.9f));
    let _e175 = r_2;
    let _e176 = rh;
    droop = (((0.18f * _e166) * (1f - _e172)) * exp((-(max((_e175 - _e176), 0f)) / 0.06f)));
    let _e186 = P;
    S = _e186;
    loop {
        let _e190 = i_1;
        if !((_e190 < 3i)) {
            break;
        }
        {
            let _e197 = c;
            let _e198 = d;
            let _e199 = depth;
            let _e200 = S;
            let _e201 = c;
            let _e204 = rr_2;
            let _e205 = glt_bowl(length((_e200 - _e201)), _e204);
            let _e208 = droop;
            S = (_e197 + ((_e198 * ((glt_F + (_e199 * _e205)) + _e208)) / vec2(1.6f)));
        }
        continuing {
            let _e194 = i_1;
            i_1 = (_e194 + 1i);
        }
    }
    let _e215 = r_2;
    let _e216 = rh;
    outside = clamp((((_e215 - _e216) * 300f) + 1f), 0f, 1f);
    let _e226 = r_2;
    let _e227 = rr_2;
    s_1 = min((_e226 / _e227), 1f);
    let _e232 = depth;
    let _e234 = s_1;
    let _e235 = s_1;
    let _e240 = s_1;
    let _e241 = s_1;
    let _e245 = droop;
    z = (((_e232 * (1f - (_e234 * _e235))) * (1f - (_e240 * _e241))) + _e245);
    let _e249 = depth;
    let _e251 = s_1;
    let _e254 = s_1;
    let _e255 = s_1;
    let _e259 = rr_2;
    let _e261 = droop;
    let _e264 = outside;
    slope = (((((4f * _e249) * _e251) * (1f - (_e254 * _e255))) / _e259) + ((_e261 / 0.06f) * _e264));
    let _e268 = S;
    let _e269 = R;
    let _e271 = glt_mirror((_e268 / _e269));
    let _e272 = glt_getFromColor(_e271);
    from_ = _e272;
    let _e274 = uv_1;
    let _e275 = glt_getToColor(_e274);
    to = _e275;
    let _e277 = rw;
    let _e278 = S;
    let _e279 = c;
    wetEdge = (_e277 - length((_e278 - _e279)));
    let _e284 = wetEdge;
    wet = clamp((_e284 * 300f), 0f, 1f);
    let _e293 = wetEdge;
    soak = smoothstep(0f, 0.2f, _e293);
    let _e296 = S;
    n = (_e296 * 14f);
    let _e300 = n;
    let _e301 = glt_noise(_e300);
    n0_ = _e301;
    let _e303 = n;
    let _e308 = glt_noise((_e303 - vec2<f32>(0.3f, 0f)));
    let _e309 = n0_;
    let _e311 = n;
    let _e316 = glt_noise((_e311 - vec2<f32>(0f, 0.3f)));
    let _e317 = n0_;
    let _e322 = soak;
    cockle = ((((_e308 - _e309) - (_e316 - _e317)) * 0.7f) * _e322);
    let _e325 = from_;
    let _e329 = wet;
    let _e333 = soak;
    let _e336 = cockle;
    paper = (_e325.xyz * (((1f - (0.18f * _e329)) - (0.1f * _e333)) + _e336));
    let _e340 = paper;
    let _e341 = to;
    let _e345 = soak;
    paper = mix(_e340, (_e341.xyz * 0.85f), vec3((glt_seeThrough * _e345)));
    let _e349 = wetEdge;
    tide = (_e349 / 0.012f);
    let _e353 = paper;
    let _e356 = tide;
    let _e358 = tide;
    let _e362 = wet;
    paper = (_e353 * (1f - ((0.3f * exp((-(_e356) * _e358))) * _e362)));
    let _e366 = paper;
    let _e369 = z;
    let _e373 = slope;
    let _e375 = dir;
    paper = (_e366 * clamp(((1f - (0.8f * _e369)) + ((0.35f * _e373) * dot(_e375, vec2<f32>(-0.6f, 0.8f)))), 0.3f, 1.15f));
    let _e390 = r_2;
    let _e391 = rh;
    let _e395 = outside;
    let _e397 = th;
    let _e400 = glt_ease((_e397 / 0.02f));
    rim = (((1f - smoothstep(0f, 0.012f, (_e390 - _e391))) * _e395) * _e400);
    let _e403 = paper;
    let _e409 = rim;
    paper = mix(_e403, vec3<f32>(0.93f, 0.91f, 0.86f), vec3((0.75f * _e409)));
    let _e413 = paper;
    let _e414 = from_;
    let _e416 = to;
    let _e418 = soak;
    sheet = vec4<f32>(_e413.x, _e413.y, _e413.z, mix(_e414.w, _e416.w, (glt_seeThrough * _e418)));
    let _e426 = p_8;
    fall = clamp(((_e426 - glt_TEAR) / 0.35f), 0f, 1f);
    let _e434 = depth;
    let _e436 = fall;
    let _e438 = fall;
    zp = (_e434 + ((6f * _e436) * _e438));
    let _e442 = c;
    let _e443 = d;
    let _e444 = zp;
    Sp = (_e442 + ((_e443 * (glt_F + _e444)) / vec2(1.6f)));
    let _e453 = ragH;
    let _e457 = fall;
    let _e461 = Sp;
    let _e462 = c;
    let _e472 = fall;
    inPlug = (clamp(((((0.16f * _e453) * (1f - (0.1f * _e457))) - length((_e461 - _e462))) * 300f), 0f, 1f) * (1f - _e472));
    let _e476 = Sp;
    let _e477 = R;
    let _e479 = glt_mirror((_e476 / _e477));
    let _e480 = glt_getFromColor(_e479);
    plug = _e480;
    let _e482 = plug;
    let _e485 = (_e482.xyz * 0.72f);
    let _e486 = plug;
    let _e492 = to;
    let _e495 = (_e492.xyz * 0.85f);
    let _e496 = to;
    plug = mix(vec4<f32>(_e485.x, _e485.y, _e485.z, _e486.w), vec4<f32>(_e495.x, _e495.y, _e495.z, _e496.w), vec4(0.3f));
    let _e505 = plug;
    let _e507 = plug;
    let _e511 = depth;
    let _e516 = fall;
    let _e520 = (_e507.xyz * ((1f - (0.8f * _e511)) * (1f - (0.6f * _e516))));
    plug.x = _e520.x;
    plug.y = _e520.y;
    plug.z = _e520.z;
    let _e527 = to;
    let _e528 = plug;
    let _e529 = inPlug;
    let _e530 = th;
    let _e533 = glt_ease((_e530 / 0.02f));
    below = mix(_e527, _e528, vec4((_e529 * _e533)));
    let _e538 = below;
    let _e540 = below;
    let _e544 = rh;
    let _e545 = r_2;
    let _e555 = th;
    let _e559 = (_e540.xyz * (1f - ((0.35f * exp((-(max((_e544 - _e545), 0f)) / 0.05f))) * (1f - _e555))));
    below.x = _e559.x;
    below.y = _e559.y;
    below.z = _e559.z;
    let _e566 = rh;
    let _e567 = r_2;
    hole = clamp(((_e566 - _e567) * 300f), 0f, 1f);
    let _e575 = sheet;
    let _e576 = below;
    let _e577 = hole;
    return mix(_e575, _e576, vec4(_e577));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
