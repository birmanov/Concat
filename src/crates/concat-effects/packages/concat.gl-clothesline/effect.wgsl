// SPDX-License-Identifier: MIT
// Clothesline from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: f32 = 1f;

const glt_sway: f32 = 0.5f;

const glt_size: f32 = 0.72f;

const glt_background: vec4<f32> = vec4<f32>(0.86f, 0.84f, 0.8f, 1f);

const glt_lineColor: vec4<f32> = vec4<f32>(0.42f, 0.34f, 0.26f, 1f);

const glt_pinColor: vec4<f32> = vec4<f32>(0.84f, 0.68f, 0.47f, 1f);

const glt_FOCAL: f32 = 2f;

const glt_GAP: f32 = 0.35f;

const glt_WALL: f32 = 0.14f;

const glt_ROPE: f32 = 0.0055f;

const glt_PIN: vec2<f32> = vec2<f32>(0.021f, 0.072f);

const glt_PIN_Y: f32 = -0.01f;

const glt_AA: f32 = 0.0015f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.28f, 0.48f, 0.83f);

const glt_PIN_X: f32 = 0.32f;

const glt_STEPS: i32 = 32i;

const glt_SLIDE_START: f32 = 0.1f;

const glt_SLIDE_END: f32 = 0.86f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e23 = c_1;
    let _e25 = c_1;
    let _e27 = (_e23.xyz * _e25.w);
    let _e28 = c_1;
    return vec4<f32>(_e27.x, _e27.y, _e27.z, _e28.w);
}

fn glt_slideTime(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e23 = p_5;
    return clamp(((_e23 - glt_SLIDE_START) / 0.76f), 0f, 1f);
}

fn glt_slideAmount(u: f32) -> f32 {
    var u_1: f32;

    u_1 = u;
    let _e23 = u_1;
    let _e24 = u_1;
    let _e26 = u_1;
    let _e28 = u_1;
    let _e29 = u_1;
    return (((_e23 * _e24) * _e26) * ((_e28 * ((_e29 * 6f) - 15f)) + 10f));
}

fn glt_slideAccel(p_6: f32) -> f32 {
    var p_7: f32;
    var u_2: f32;
    var dur: f32 = 0.76f;

    p_7 = p_6;
    let _e23 = p_7;
    let _e24 = glt_slideTime(_e23);
    u_2 = _e24;
    let _e31 = u_2;
    let _e34 = u_2;
    let _e39 = u_2;
    let _e43 = dur;
    let _e44 = dur;
    return ((((60f * _e31) * (1f - _e34)) * (1f - (2f * _e39))) / (_e43 * _e44));
}

fn glt_swing(p_8: f32) -> f32 {
    var p_9: f32;
    var OMEGA: f32 = 10f;
    var DAMP: f32 = 0.28f;
    var STEP: f32 = 0.03125f;
    var x: f32 = 0f;
    var v: f32 = 0f;
    var i: i32 = 0i;
    var t0_: f32;
    var dt: f32;
    var a: f32;

    p_9 = p_8;
    loop {
        let _e38 = i;
        if !((_e38 < glt_STEPS)) {
            break;
        }
        {
            let _e44 = i;
            let _e46 = STEP;
            t0_ = (f32(_e44) * _e46);
            let _e49 = p_9;
            let _e50 = t0_;
            let _e53 = STEP;
            dt = clamp((_e49 - _e50), 0f, _e53);
            let _e56 = t0_;
            let _e58 = dt;
            let _e61 = glt_slideAccel((_e56 + (0.5f * _e58)));
            let _e62 = OMEGA;
            let _e63 = OMEGA;
            let _e65 = x;
            let _e69 = DAMP;
            let _e71 = OMEGA;
            let _e73 = v;
            a = ((_e61 - ((_e62 * _e63) * _e65)) - (((2f * _e69) * _e71) * _e73));
            let _e77 = v;
            let _e78 = a;
            let _e79 = dt;
            v = (_e77 + (_e78 * _e79));
            let _e82 = x;
            let _e83 = v;
            let _e84 = dt;
            x = (_e82 + (_e83 * _e84));
        }
        continuing {
            let _e41 = i;
            i = (_e41 + 1i);
        }
    }
    let _e87 = x;
    let _e91 = p_9;
    return (_e87 * (1f - smoothstep(0.7f, 1f, _e91)));
}

fn glt_roundedBox(q: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var q_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var d: vec2<f32>;

    q_1 = q;
    b_1 = b;
    r_1 = r;
    let _e27 = q_1;
    let _e29 = b_1;
    let _e31 = r_1;
    d = ((abs(_e27) - _e29) + vec2(_e31));
    let _e35 = d;
    let _e40 = d;
    let _e42 = d;
    let _e48 = r_1;
    return ((length(max(_e35, vec2(0f))) + min(max(_e40.x, _e42.y), 0f)) - _e48);
}

fn glt_printHit(o: vec3<f32>, d_1: vec3<f32>, cx: f32, psi: f32) -> vec3<f32> {
    var o_1: vec3<f32>;
    var d_2: vec3<f32>;
    var cx_1: f32;
    var psi_1: f32;
    var dn: vec3<f32>;
    var n: vec3<f32>;
    var p0_: vec3<f32>;
    var t: f32;
    var q_2: vec3<f32>;

    o_1 = o;
    d_2 = d_1;
    cx_1 = cx;
    psi_1 = psi;
    let _e30 = psi_1;
    let _e33 = psi_1;
    dn = vec3<f32>(0f, -(cos(_e30)), -(sin(_e33)));
    let _e39 = psi_1;
    let _e41 = psi_1;
    n = vec3<f32>(0f, sin(_e39), -(cos(_e41)));
    let _e46 = cx_1;
    p0_ = vec3<f32>(_e46, 0.5f, 0f);
    let _e51 = p0_;
    let _e52 = o_1;
    let _e54 = n;
    let _e56 = d_2;
    let _e57 = n;
    t = (dot((_e51 - _e52), _e54) / dot(_e56, _e57));
    let _e61 = o_1;
    let _e62 = d_2;
    let _e63 = t;
    let _e66 = p0_;
    q_2 = ((_e61 + (_e62 * _e63)) - _e66);
    let _e69 = q_2;
    let _e71 = q_2;
    let _e72 = dn;
    let _e74 = t;
    return vec3<f32>(_e69.x, dot(_e71, _e72), _e74);
}

fn glt_bendShift(v_1: f32, bend: f32) -> f32 {
    var v_2: f32;
    var bend_1: f32;
    var h: f32;

    v_2 = v_1;
    bend_1 = bend;
    let _e25 = v_2;
    h = clamp(_e25, 0f, 1f);
    let _e30 = bend_1;
    let _e31 = h;
    let _e35 = h;
    return ((_e30 * _e31) * (0.6f + (0.4f * _e35)));
}

fn glt_paperDist(uv: vec2<f32>, bend_2: f32) -> f32 {
    var uv_1: vec2<f32>;
    var bend_3: f32;
    var q_3: vec2<f32>;

    uv_1 = uv;
    bend_3 = bend_2;
    let _e25 = uv_1;
    let _e27 = uv_1;
    let _e29 = bend_3;
    let _e30 = glt_bendShift(_e27.y, _e29);
    let _e32 = uv_1;
    let _e39 = glt_ratio;
    q_3 = (abs(vec2<f32>((_e25.x - _e30), (_e32.y - 0.5f))) - vec2<f32>((0.5f * _e39), 0.5f));
    let _e45 = q_3;
    let _e50 = q_3;
    let _e52 = q_3;
    return (length(max(_e45, vec2(0f))) + min(max(_e50.x, _e52.y), 0f));
}

fn glt_pinDist(uv_2: vec2<f32>) -> f32 {
    var uv_3: vec2<f32>;
    var q_4: vec2<f32>;

    uv_3 = uv_2;
    let _e23 = uv_3;
    let _e26 = glt_ratio;
    let _e29 = uv_3;
    q_4 = vec2<f32>((abs(_e23.x) - (glt_PIN_X * _e26)), (_e29.y - glt_PIN_Y));
    let _e34 = q_4;
    let _e36 = glt_roundedBox(_e34, glt_PIN, 0.012f);
    return _e36;
}

fn glt_drawPrint(col: vec4<f32>, h_1: vec3<f32>, isFrom: bool, bend_4: f32, psi_2: f32, aa: f32, vis: f32) -> vec4<f32> {
    var col_1: vec4<f32>;
    var h_2: vec3<f32>;
    var isFrom_1: bool;
    var bend_5: f32;
    var psi_3: f32;
    var aa_1: f32;
    var vis_1: f32;
    var lp: vec2<f32>;
    var d_3: f32;
    var cov: f32;
    var st: vec2<f32>;
    var local: vec4<f32>;
    var c_2: vec4<f32>;
    var shade: f32;
    var ps: f32;

    col_1 = col;
    h_2 = h_1;
    isFrom_1 = isFrom;
    bend_5 = bend_4;
    psi_3 = psi_2;
    aa_1 = aa;
    vis_1 = vis;
    let _e35 = h_2;
    lp = _e35.xy;
    let _e38 = lp;
    let _e39 = bend_5;
    let _e40 = glt_paperDist(_e38, _e39);
    d_3 = _e40;
    let _e43 = d_3;
    let _e44 = h_2;
    let _e46 = aa_1;
    cov = clamp((0.5f - (_e43 / (_e44.z * _e46))), 0f, 1f);
    let _e54 = cov;
    if (_e54 > 0f) {
        {
            let _e57 = lp;
            let _e59 = lp;
            let _e61 = bend_5;
            let _e62 = glt_bendShift(_e59.y, _e61);
            let _e64 = glt_ratio;
            let _e69 = lp;
            st = clamp(vec2<f32>((((_e57.x - _e62) / _e64) + 0.5f), (1f - _e69.y)), vec2(0f), vec2(1f));
            let _e79 = isFrom_1;
            if _e79 {
                let _e80 = st;
                let _e81 = glt_getFromColor(_e80);
                local = _e81;
            } else {
                let _e82 = st;
                let _e83 = glt_getToColor(_e82);
                local = _e83;
            }
            let _e85 = local;
            let _e86 = glt_premultiply(_e85);
            c_2 = _e86;
            let _e90 = psi_3;
            let _e94 = lp;
            let _e99 = bend_5;
            let _e102 = lp;
            shade = ((1f - ((1.2f * abs(sin(_e90))) * _e94.y)) - ((0.35f * abs(_e99)) * _e102.y));
            let _e107 = lp;
            let _e112 = glt_pinDist((_e107 - vec2<f32>(0.006f, 0.01f)));
            ps = _e112;
            let _e114 = shade;
            let _e116 = vis_1;
            let _e122 = ps;
            shade = (_e114 - ((0.35f * _e116) * (1f - smoothstep(-0.004f, 0.012f, _e122))));
            let _e127 = c_2;
            let _e129 = c_2;
            let _e131 = shade;
            let _e135 = (_e129.xyz * clamp(_e131, 0f, 1f));
            c_2.x = _e135.x;
            c_2.y = _e135.y;
            c_2.z = _e135.z;
            let _e142 = c_2;
            let _e143 = cov;
            let _e145 = col_1;
            let _e147 = c_2;
            let _e149 = cov;
            col_1 = ((_e142 * _e143) + (_e145 * (1f - (_e147.w * _e149))));
        }
    }
    let _e154 = col_1;
    return _e154;
}

fn glt_drawPins(col_2: vec4<f32>, h_3: vec3<f32>, aa_2: f32, vis_2: f32) -> vec4<f32> {
    var col_3: vec4<f32>;
    var h_4: vec3<f32>;
    var aa_3: f32;
    var vis_3: f32;
    var lp_1: vec2<f32>;
    var d_4: f32;
    var cov_1: f32;
    var k: f32;
    var c_3: vec3<f32>;
    var y: f32;
    var spring: f32;
    var pc: vec4<f32>;

    col_3 = col_2;
    h_4 = h_3;
    aa_3 = aa_2;
    vis_3 = vis_2;
    let _e29 = h_4;
    lp_1 = _e29.xy;
    let _e32 = lp_1;
    let _e33 = glt_pinDist(_e32);
    d_4 = _e33;
    let _e35 = vis_3;
    let _e37 = d_4;
    let _e38 = h_4;
    let _e40 = aa_3;
    cov_1 = (_e35 * clamp((0.5f - (_e37 / (_e38.z * _e40))), 0f, 1f));
    let _e49 = cov_1;
    if (_e49 > 0f) {
        {
            let _e52 = lp_1;
            let _e55 = glt_ratio;
            k = clamp(((abs(_e52.x) - (glt_PIN_X * _e55)) / 0.021f), -1f, 1f);
            let _e76 = k;
            let _e77 = k;
            c_3 = (vec3<f32>(0.84f, 0.68f, 0.47f) * (0.62f + (0.45f * sqrt((1f - (_e76 * _e77))))));
            let _e85 = lp_1;
            y = (_e85.y - glt_PIN_Y);
            let _e92 = y;
            spring = (1f - smoothstep(0.004f, 0.007f, abs((_e92 + 0.02f))));
            let _e99 = c_3;
            let _e107 = k;
            let _e108 = k;
            let _e115 = spring;
            c_3 = mix(_e99, (vec3<f32>(0.3f, 0.31f, 0.33f) * (0.6f + (0.8f * sqrt((1f - (_e107 * _e108)))))), vec3(_e115));
            let _e118 = c_3;
            let _e124 = y;
            c_3 = (_e118 * (1f - (0.3f * (1f - smoothstep(0.002f, 0.005f, abs((_e124 - 0.012f)))))));
            let _e133 = c_3;
            let _e143 = glt_premultiply(vec4<f32>(_e133.x, _e133.y, _e133.z, 1f));
            pc = _e143;
            let _e145 = pc;
            let _e146 = cov_1;
            let _e148 = col_3;
            let _e150 = pc;
            let _e152 = cov_1;
            col_3 = ((_e145 * _e146) + (_e148 * (1f - (_e150.w * _e152))));
        }
    }
    let _e157 = col_3;
    return _e157;
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var p_10: f32;
    var local_1: f32;
    var s: f32;
    var sw: f32 = 0.5f;
    var back: f32;
    var zoom: f32;
    var vis_4: f32;
    var o_2: vec3<f32>;
    var d_5: vec3<f32>;
    var aa_4: f32;
    var u_3: f32;
    var m: f32;
    var speed: f32;
    var spacing: f32;
    var cFrom: f32;
    var cTo: f32;
    var bend_6: f32;
    var psi_4: f32;
    var hf: vec3<f32>;
    var ht: vec3<f32>;
    var col_4: vec4<f32>;
    var cover: f32;
    var w: vec3<f32>;
    var sf: vec3<f32>;
    var st_1: vec3<f32>;
    var blur: f32 = 0.025f;
    var sh: f32;
    var ry: f32;
    var fall: f32;
    var tl: f32;
    var ly: f32;
    var lc: f32;
    var k_1: f32;
    var lx: f32;
    var strand: f32;
    var c_4: vec3<f32>;
    var lcp: vec4<f32>;
    var local_2: vec4<f32>;

    uv_5 = uv_4;
    let _e23 = glt_progress;
    p_10 = _e23;
    if false {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e32 = local_1;
    s = _e32;
    let _e41 = p_10;
    let _e46 = p_10;
    back = (smoothstep(0f, 0.3f, _e41) * (1f - smoothstep(0.6f, 1f, _e46)));
    let _e56 = back;
    zoom = mix(1f, 0.72f, _e56);
    let _e61 = back;
    vis_4 = smoothstep(0f, 0.35f, _e61);
    let _e66 = back;
    let _e68 = zoom;
    o_2 = vec3<f32>(0f, (0.05f * _e66), (glt_FOCAL / _e68));
    let _e72 = uv_5;
    let _e76 = glt_ratio;
    let _e79 = ((_e72 - vec2(0.5f)) * vec2<f32>(_e76, 1f));
    d_5 = vec3<f32>(_e79.x, _e79.y, -2f);
    let _e88 = back;
    aa_4 = max((glt_AA * min(1f, (40f * _e88))), 0.000001f);
    let _e95 = p_10;
    let _e96 = glt_slideTime(_e95);
    u_3 = _e96;
    let _e98 = u_3;
    let _e99 = glt_slideAmount(_e98);
    m = _e99;
    let _e102 = u_3;
    let _e104 = u_3;
    let _e107 = u_3;
    let _e111 = u_3;
    speed = ((((16f * _e102) * _e104) * (1f - _e107)) * (1f - _e111));
    let _e115 = glt_ratio;
    spacing = (_e115 + glt_GAP);
    let _e118 = s;
    let _e120 = spacing;
    let _e122 = m;
    cFrom = ((-(_e118) * _e120) * _e122);
    let _e125 = s;
    let _e126 = spacing;
    let _e129 = m;
    cTo = ((_e125 * _e126) * (1f - _e129));
    let _e133 = s;
    let _e136 = sw;
    let _e138 = p_10;
    let _e139 = glt_swing(_e138);
    bend_6 = (((_e133 * 0.65f) * _e136) * _e139);
    let _e143 = sw;
    let _e145 = speed;
    psi_4 = ((0.45f * _e143) * _e145);
    let _e148 = o_2;
    let _e149 = d_5;
    let _e150 = cFrom;
    let _e151 = psi_4;
    let _e152 = glt_printHit(_e148, _e149, _e150, _e151);
    hf = _e152;
    let _e154 = o_2;
    let _e155 = d_5;
    let _e156 = cTo;
    let _e157 = psi_4;
    let _e158 = glt_printHit(_e154, _e155, _e156, _e157);
    ht = _e158;
    let _e160 = glt_premultiply(glt_background);
    col_4 = _e160;
    let _e163 = hf;
    let _e165 = bend_6;
    let _e166 = glt_paperDist(_e163.xy, _e165);
    let _e167 = hf;
    let _e169 = aa_4;
    let _e177 = ht;
    let _e179 = bend_6;
    let _e180 = glt_paperDist(_e177.xy, _e179);
    let _e181 = ht;
    let _e183 = aa_4;
    cover = max(clamp((0.5f - (_e166 / (_e167.z * _e169))), 0f, 1f), clamp((0.5f - (_e180 / (_e181.z * _e183))), 0f, 1f));
    let _e192 = col_4;
    let _e194 = back;
    let _e195 = cover;
    col_4 = (_e192 * mix(1f, _e194, _e195));
    let _e198 = back;
    if (_e198 > 0f) {
        {
            let _e201 = o_2;
            let _e202 = d_5;
            let _e203 = o_2;
            w = (_e201 + (_e202 * ((_e203.z + glt_WALL) / glt_FOCAL)));
            let _e210 = w;
            let _e211 = cFrom;
            let _e212 = psi_4;
            let _e213 = glt_printHit(_e210, glt_LIGHT, _e211, _e212);
            sf = _e213;
            let _e215 = w;
            let _e216 = cTo;
            let _e217 = psi_4;
            let _e218 = glt_printHit(_e215, glt_LIGHT, _e216, _e217);
            st_1 = _e218;
            let _e223 = blur;
            let _e225 = blur;
            let _e226 = sf;
            let _e228 = bend_6;
            let _e229 = glt_paperDist(_e226.xy, _e228);
            let _e230 = st_1;
            let _e232 = bend_6;
            let _e233 = glt_paperDist(_e230.xy, _e232);
            sh = (1f - smoothstep(-(_e223), _e225, min(_e229, _e233)));
            let _e238 = sh;
            let _e243 = sf;
            let _e245 = glt_pinDist(_e243.xy);
            let _e246 = st_1;
            let _e248 = glt_pinDist(_e246.xy);
            sh = max(_e238, (1f - smoothstep(-0.012f, 0.02f, min(_e245, _e248))));
            let _e253 = w;
            ry = ((_e253.y + 0.08096386f) - 0.488f);
            let _e272 = sh;
            let _e277 = ry;
            sh = max(_e272, (0.8f * (1f - smoothstep(0f, 0.012f, abs(_e277)))));
            let _e284 = w;
            let _e288 = glt_ratio;
            let _e295 = glt_ratio;
            fall = (0.1f * clamp((length((_e284.xy - vec2<f32>((-0.4f * _e288), 0.6f))) / ((1.2f * _e295) + 0.6f)), 0f, 1f));
            let _e305 = col_4;
            let _e307 = col_4;
            let _e311 = vis_4;
            let _e313 = sh;
            let _e317 = fall;
            let _e318 = vis_4;
            let _e322 = (_e307.xyz * ((1f - ((0.42f * _e311) * _e313)) * (1f - (_e317 * _e318))));
            col_4.x = _e322.x;
            col_4.y = _e322.y;
            col_4.z = _e322.z;
        }
    }
    let _e329 = col_4;
    let _e330 = hf;
    let _e332 = bend_6;
    let _e333 = psi_4;
    let _e334 = aa_4;
    let _e335 = vis_4;
    let _e336 = glt_drawPrint(_e329, _e330, true, _e332, _e333, _e334, _e335);
    col_4 = _e336;
    let _e337 = col_4;
    let _e338 = ht;
    let _e340 = bend_6;
    let _e341 = psi_4;
    let _e342 = aa_4;
    let _e343 = vis_4;
    let _e344 = glt_drawPrint(_e337, _e338, false, _e340, _e341, _e342, _e343);
    col_4 = _e344;
    let _e345 = vis_4;
    if (_e345 > 0f) {
        {
            let _e348 = o_2;
            tl = ((_e348.z - 0.004f) / glt_FOCAL);
            let _e354 = o_2;
            let _e356 = d_5;
            let _e358 = tl;
            ly = ((_e354.y + (_e356.y * _e358)) - 0.488f);
            let _e366 = vis_4;
            let _e368 = ly;
            let _e371 = tl;
            let _e372 = aa_4;
            lc = (_e366 * clamp((0.5f - ((abs(_e368) - glt_ROPE) / (_e371 * _e372))), 0f, 1f));
            let _e381 = lc;
            if (_e381 > 0f) {
                {
                    let _e384 = ly;
                    k_1 = clamp((_e384 / glt_ROPE), -1f, 1f);
                    let _e391 = o_2;
                    let _e393 = d_5;
                    let _e395 = tl;
                    let _e398 = s;
                    let _e399 = spacing;
                    let _e401 = m;
                    lx = ((_e391.x + (_e393.x * _e395)) + ((_e398 * _e399) * _e401));
                    let _e407 = lx;
                    let _e408 = ly;
                    strand = (0.88f + (0.12f * sin(((_e407 + (_e408 * 0.6f)) * 360f))));
                    let _e427 = k_1;
                    let _e428 = k_1;
                    let _e435 = k_1;
                    let _e439 = strand;
                    c_4 = ((vec3<f32>(0.42f, 0.34f, 0.26f) * ((0.7f + (0.45f * sqrt((1f - (_e427 * _e428))))) + (0.15f * _e435))) * _e439);
                    let _e442 = c_4;
                    let _e452 = glt_premultiply(vec4<f32>(_e442.x, _e442.y, _e442.z, 1f));
                    lcp = _e452;
                    let _e454 = lcp;
                    let _e455 = lc;
                    let _e457 = col_4;
                    let _e459 = lcp;
                    let _e461 = lc;
                    col_4 = ((_e454 * _e455) + (_e457 * (1f - (_e459.w * _e461))));
                }
            }
            let _e466 = col_4;
            let _e467 = hf;
            let _e468 = aa_4;
            let _e469 = vis_4;
            let _e470 = glt_drawPins(_e466, _e467, _e468, _e469);
            col_4 = _e470;
            let _e471 = col_4;
            let _e472 = ht;
            let _e473 = aa_4;
            let _e474 = vis_4;
            let _e475 = glt_drawPins(_e471, _e472, _e473, _e474);
            col_4 = _e475;
        }
    }
    let _e476 = col_4;
    if (_e476.w > 0f) {
        let _e480 = col_4;
        let _e482 = col_4;
        let _e485 = (_e480.xyz / vec3(_e482.w));
        let _e486 = col_4;
        local_2 = vec4<f32>(_e485.x, _e485.y, _e485.z, _e486.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e495 = local_2;
    return _e495;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
