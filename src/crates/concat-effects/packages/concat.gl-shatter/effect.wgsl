// SPDX-License-Identifier: MIT
// Shatter from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by lbl; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_shards: f32 = 6f;

const glt_gravity: f32 = 1f;

const glt_seed: f32 = 0f;

const glt_EYE: f32 = 2.5f;

const glt_JITTER: f32 = 0.32f;

const glt_EDGE: f32 = 0.0012f;

const glt_CRACK_WIDTH: f32 = 0.0025f;

const glt_BEVEL: f32 = 0.006f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash32_(p_4: vec2<f32>) -> vec3<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e14 = p_5;
    p3_ = fract((vec3<f32>(_e14.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e24 = p3_;
    let _e25 = p3_;
    let _e26 = p3_;
    p3_ = (_e24 + vec3(dot(_e25, (_e26.yxz + vec3(33.33f)))));
    let _e34 = p3_;
    let _e36 = p3_;
    let _e39 = p3_;
    return fract(((_e34.xxy + _e36.yzz) * _e39.zyx));
}

fn glt_cellSize() -> f32 {
    return 0.16666667f;
}

fn glt_seedOffset() -> vec2<f32> {
    return vec2<f32>(0f, 0f);
}

fn glt_corner(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e14 = p_7;
    let _e16 = p_7;
    let _e17 = glt_seedOffset();
    let _e19 = glt_hash32_((_e16 + _e17));
    let _e27 = glt_cellSize();
    return ((_e14 + (glt_JITTER * ((2f * _e19.xy) - vec2(1f)))) * _e27);
}

fn glt_side(q: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var d: vec2<f32>;

    q_1 = q;
    a_1 = a;
    b_1 = b;
    let _e18 = b_1;
    let _e19 = a_1;
    d = (_e18 - _e19);
    let _e22 = d;
    let _e24 = q_1;
    let _e26 = a_1;
    let _e30 = d;
    let _e32 = q_1;
    let _e34 = a_1;
    let _e39 = d;
    return (((_e22.x * (_e24.y - _e26.y)) - (_e30.y * (_e32.x - _e34.x))) / length(_e39));
}

fn glt_diagonalUp(c: vec2<f32>) -> bool {
    var c_1: vec2<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e15 = glt_seedOffset();
    let _e20 = glt_hash32_(((_e14 + _e15) + vec2(0.5f)));
    return (_e20.z > 0.5f);
}

fn glt_triangleDist(q_2: vec2<f32>, p0_: vec2<f32>, p1_: vec2<f32>, p2_: vec2<f32>) -> f32 {
    var q_3: vec2<f32>;
    var p0_1: vec2<f32>;
    var p1_1: vec2<f32>;
    var p2_1: vec2<f32>;

    q_3 = q_2;
    p0_1 = p0_;
    p1_1 = p1_;
    p2_1 = p2_;
    let _e20 = q_3;
    let _e21 = p0_1;
    let _e22 = p1_1;
    let _e23 = glt_side(_e20, _e21, _e22);
    let _e24 = q_3;
    let _e25 = p1_1;
    let _e26 = p2_1;
    let _e27 = glt_side(_e24, _e25, _e26);
    let _e29 = q_3;
    let _e30 = p2_1;
    let _e31 = p0_1;
    let _e32 = glt_side(_e29, _e30, _e31);
    return min(min(_e23, _e27), _e32);
}

fn glt_locate(q_4: vec2<f32>) -> vec4<f32> {
    var q_5: vec2<f32>;
    var c_2: vec2<f32>;
    var a_2: vec2<f32>;
    var b_2: vec2<f32>;
    var cc: vec2<f32>;
    var d_1: vec2<f32>;
    var i: i32 = 0i;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;
    var up: bool;
    var local_4: f32;
    var d0_: f32;
    var local_5: f32;
    var d1_: f32;
    var local_6: f32;

    q_5 = q_4;
    let _e14 = q_5;
    let _e15 = glt_cellSize();
    c_2 = floor((_e14 / vec2(_e15)));
    loop {
        let _e26 = i;
        if !((_e26 < 2i)) {
            break;
        }
        {
            let _e33 = c_2;
            let _e34 = glt_corner(_e33);
            a_2 = _e34;
            let _e35 = c_2;
            let _e40 = glt_corner((_e35 + vec2<f32>(1f, 0f)));
            b_2 = _e40;
            let _e41 = c_2;
            let _e45 = glt_corner((_e41 + vec2(1f)));
            cc = _e45;
            let _e46 = c_2;
            let _e51 = glt_corner((_e46 + vec2<f32>(0f, 1f)));
            d_1 = _e51;
            let _e53 = c_2;
            let _e55 = q_5;
            let _e56 = d_1;
            let _e57 = a_2;
            let _e58 = glt_side(_e55, _e56, _e57);
            if (_e58 < 0f) {
                local_1 = -1f;
            } else {
                let _e63 = q_5;
                let _e64 = b_2;
                let _e65 = cc;
                let _e66 = glt_side(_e63, _e64, _e65);
                if (_e66 < 0f) {
                    local = 1f;
                } else {
                    local = 0f;
                }
                let _e72 = local;
                local_1 = _e72;
            }
            let _e74 = local_1;
            c_2.x = (_e53.x + _e74);
            let _e76 = c_2;
            let _e77 = glt_corner(_e76);
            a_2 = _e77;
            let _e78 = c_2;
            let _e83 = glt_corner((_e78 + vec2<f32>(1f, 0f)));
            b_2 = _e83;
            let _e84 = c_2;
            let _e88 = glt_corner((_e84 + vec2(1f)));
            cc = _e88;
            let _e89 = c_2;
            let _e94 = glt_corner((_e89 + vec2<f32>(0f, 1f)));
            d_1 = _e94;
            let _e96 = c_2;
            let _e98 = q_5;
            let _e99 = a_2;
            let _e100 = b_2;
            let _e101 = glt_side(_e98, _e99, _e100);
            if (_e101 < 0f) {
                local_3 = -1f;
            } else {
                let _e106 = q_5;
                let _e107 = cc;
                let _e108 = d_1;
                let _e109 = glt_side(_e106, _e107, _e108);
                if (_e109 < 0f) {
                    local_2 = 1f;
                } else {
                    local_2 = 0f;
                }
                let _e115 = local_2;
                local_3 = _e115;
            }
            let _e117 = local_3;
            c_2.y = (_e96.y + _e117);
        }
        continuing {
            let _e30 = i;
            i = (_e30 + 1i);
        }
    }
    let _e119 = c_2;
    let _e120 = glt_corner(_e119);
    a_2 = _e120;
    let _e121 = c_2;
    let _e126 = glt_corner((_e121 + vec2<f32>(1f, 0f)));
    b_2 = _e126;
    let _e127 = c_2;
    let _e131 = glt_corner((_e127 + vec2(1f)));
    cc = _e131;
    let _e132 = c_2;
    let _e137 = glt_corner((_e132 + vec2<f32>(0f, 1f)));
    d_1 = _e137;
    let _e138 = c_2;
    let _e139 = glt_diagonalUp(_e138);
    up = _e139;
    let _e141 = up;
    if _e141 {
        let _e142 = q_5;
        let _e143 = a_2;
        let _e144 = b_2;
        let _e145 = cc;
        let _e146 = glt_triangleDist(_e142, _e143, _e144, _e145);
        local_4 = _e146;
    } else {
        let _e147 = q_5;
        let _e148 = a_2;
        let _e149 = b_2;
        let _e150 = d_1;
        let _e151 = glt_triangleDist(_e147, _e148, _e149, _e150);
        local_4 = _e151;
    }
    let _e153 = local_4;
    d0_ = _e153;
    let _e155 = up;
    if _e155 {
        let _e156 = q_5;
        let _e157 = a_2;
        let _e158 = cc;
        let _e159 = d_1;
        let _e160 = glt_triangleDist(_e156, _e157, _e158, _e159);
        local_5 = _e160;
    } else {
        let _e161 = q_5;
        let _e162 = b_2;
        let _e163 = cc;
        let _e164 = d_1;
        let _e165 = glt_triangleDist(_e161, _e162, _e163, _e164);
        local_5 = _e165;
    }
    let _e167 = local_5;
    d1_ = _e167;
    let _e169 = c_2;
    let _e170 = d1_;
    let _e171 = d0_;
    if (_e170 > _e171) {
        local_6 = 1f;
    } else {
        local_6 = 0f;
    }
    let _e176 = local_6;
    let _e177 = d0_;
    let _e178 = d1_;
    return vec4<f32>(_e169.x, _e169.y, _e176, abs(max(_e177, _e178)));
}

fn glt_rotate(v: vec3<f32>, k: vec3<f32>, c_3: f32, s: f32) -> vec3<f32> {
    var v_1: vec3<f32>;
    var k_1: vec3<f32>;
    var c_4: f32;
    var s_1: f32;

    v_1 = v;
    k_1 = k;
    c_4 = c_3;
    s_1 = s;
    let _e20 = v_1;
    let _e21 = c_4;
    let _e23 = k_1;
    let _e24 = v_1;
    let _e26 = s_1;
    let _e29 = k_1;
    let _e30 = k_1;
    let _e31 = v_1;
    let _e35 = c_4;
    return (((_e20 * _e21) + (cross(_e23, _e24) * _e26)) + ((_e29 * dot(_e30, _e31)) * (1f - _e35)));
}

fn glt_impact() -> vec2<f32> {
    let _e25 = glt_ratio;
    return (vec2<f32>(0.5f, 0.5f) * vec2<f32>(_e25, 1f));
}

fn glt_reach() -> f32 {
    var c_5: vec2<f32>;

    let _e12 = glt_impact();
    c_5 = _e12;
    let _e14 = c_5;
    let _e15 = glt_ratio;
    let _e18 = c_5;
    return length(max(_e14, (vec2<f32>(_e15, 1f) - _e18)));
}

fn glt_fallMargin() -> f32 {
    let _e14 = glt_cellSize();
    return (0.1f + (1.5f * _e14));
}

fn glt_releaseTime(mid: vec2<f32>, dn: f32, h: f32, g: f32, margin: f32) -> f32 {
    var mid_1: vec2<f32>;
    var dn_1: f32;
    var h_1: f32;
    var g_1: f32;
    var margin_1: f32;
    var latest: f32;

    mid_1 = mid;
    dn_1 = dn;
    h_1 = h;
    g_1 = g;
    margin_1 = margin;
    let _e24 = mid_1;
    let _e26 = margin_1;
    let _e29 = g_1;
    latest = max((0.98f - sqrt(((2f * (_e24.y + _e26)) / _e29))), 0.04f);
    let _e37 = latest;
    let _e41 = dn_1;
    let _e46 = h_1;
    return (0.04f + ((_e37 - 0.04f) * ((0.8f * pow(_e41, 0.8f)) + (0.2f * _e46))));
}

fn glt_flash(q_6: vec2<f32>) -> f32 {
    var q_7: vec2<f32>;
    var f: f32;
    var d_2: vec2<f32>;

    q_7 = q_6;
    let _e15 = glt_progress;
    f = sin((3.1415927f * clamp((_e15 / 0.12f), 0f, 1f)));
    let _e24 = q_7;
    let _e25 = glt_impact();
    d_2 = (_e24 - _e25);
    let _e29 = f;
    let _e31 = d_2;
    let _e32 = d_2;
    let _e37 = glt_progress;
    return ((0.6f * _e29) * exp((-(dot(_e31, _e32)) / (0.004f + (0.02f * _e37)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s_2: f32;
    var a_3: vec2<f32>;
    var eye: vec3<f32>;
    var ray: vec3<f32>;
    var light: vec3<f32> = vec3<f32>(-0.29319775f, 0.46073934f, -0.8377079f);
    var halfway: vec3<f32>;
    var g_2: f32 = 12f;
    var imp: vec2<f32>;
    var rch: f32;
    var margin_2: f32;
    var crackTime: f32;
    var pane: vec4<f32> = vec4(0f);
    var paneDepth: f32 = 1000000000f;
    var here: vec4<f32>;
    var hc: vec2<f32>;
    var ha: vec2<f32>;
    var hb: vec2<f32>;
    var hcc: vec2<f32>;
    var hd: vec2<f32>;
    var hup: bool;
    var local_7: vec2<f32>;
    var local_8: vec2<f32>;
    var local_9: vec2<f32>;
    var hcenter: vec2<f32>;
    var hh: vec3<f32>;
    var col: vec4<f32>;
    var crack: f32;
    var tilt: f32;
    var n: vec3<f32>;
    var line: f32;
    var t1_: f32 = 1000000000f;
    var t2_: f32 = 1000000000f;
    var c1_: vec4<f32> = vec4(0f);
    var c2_: vec4<f32> = vec4(0f);
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var shadow: f32 = 0f;
    var look: vec2<f32>;
    var g0_: vec2<f32>;
    var rows: f32;
    var j0_: f32;
    var highest: f32;
    var raySq: f32;
    var ci: i32 = 0i;
    var cd: vec2<f32>;
    var ccc: vec2<f32>;
    var ri: i32;
    var c_6: vec2<f32>;
    var ca: vec2<f32>;
    var cb: vec2<f32>;
    var up_1: bool;
    var k_2: i32;
    var local_10: vec2<f32>;
    var p0_2: vec2<f32>;
    var local_11: vec2<f32>;
    var p1_2: vec2<f32>;
    var local_12: vec2<f32>;
    var p2_2: vec2<f32>;
    var mid_2: vec2<f32>;
    var h1_: vec3<f32>;
    var away: vec2<f32>;
    var dist: f32;
    var dn_2: f32;
    var e: f32;
    var d0_1: vec2<f32>;
    var d1_1: vec2<f32>;
    var d2_: vec2<f32>;
    var size2_: f32;
    var near: f32;
    var vel: vec3<f32>;
    var pos: vec3<f32>;
    var missed: vec3<f32>;
    var unlit: vec3<f32>;
    var seen: bool;
    var lit: bool;
    var h2_: vec3<f32>;
    var axis: vec3<f32>;
    var local_13: f32;
    var angle: f32;
    var cs: f32;
    var sn: f32;
    var n_1: vec3<f32>;
    var rel: f32;
    var den: f32;
    var local_14: f32;
    var t: f32;
    var q_8: vec2<f32>;
    var border: f32;
    var inside: f32;
    var ed: f32;
    var local_15: vec3<f32>;
    var nf: vec3<f32>;
    var col_1: vec4<f32>;
    var glint: f32;
    var line_1: f32;
    var bevel: f32;
    var cover: f32;
    var lden: f32;
    var local_16: f32;
    var ts: f32;
    var qs: vec2<f32>;
    var eds: f32;
    var back: vec4<f32>;
    var color: vec4<f32>;

    uv_1 = uv;
    let _e14 = glt_cellSize();
    s_2 = _e14;
    let _e16 = uv_1;
    let _e18 = glt_ratio;
    let _e20 = uv_1;
    a_3 = vec2<f32>((_e16.x * _e18), _e20.y);
    let _e25 = glt_ratio;
    eye = vec3<f32>((0.5f * _e25), 0.5f, -2.5f);
    let _e32 = a_3;
    let _e37 = eye;
    ray = (vec3<f32>(_e32.x, _e32.y, 0f) - _e37);
    let _e52 = light;
    let _e53 = ray;
    halfway = normalize((_e52 - normalize(_e53)));
    let _e65 = glt_impact();
    imp = _e65;
    let _e67 = glt_reach();
    rch = _e67;
    let _e69 = glt_fallMargin();
    margin_2 = _e69;
    let _e75 = margin_2;
    let _e78 = g_2;
    crackTime = clamp((0.6f * (0.94f - sqrt(((2f * (1f + _e75)) / _e78)))), 0.05f, 0.22f);
    let _e92 = a_3;
    let _e93 = glt_locate(_e92);
    here = _e93;
    let _e95 = here;
    hc = _e95.xy;
    let _e98 = hc;
    let _e99 = glt_corner(_e98);
    ha = _e99;
    let _e101 = hc;
    let _e106 = glt_corner((_e101 + vec2<f32>(1f, 0f)));
    hb = _e106;
    let _e108 = hc;
    let _e112 = glt_corner((_e108 + vec2(1f)));
    hcc = _e112;
    let _e114 = hc;
    let _e119 = glt_corner((_e114 + vec2<f32>(0f, 1f)));
    hd = _e119;
    let _e121 = hc;
    let _e122 = glt_diagonalUp(_e121);
    hup = _e122;
    let _e124 = here;
    if (_e124.z < 0.5f) {
        let _e128 = hup;
        if _e128 {
            let _e129 = ha;
            let _e130 = hb;
            let _e132 = hcc;
            local_7 = ((_e129 + _e130) + _e132);
        } else {
            let _e134 = ha;
            let _e135 = hb;
            let _e137 = hd;
            local_7 = ((_e134 + _e135) + _e137);
        }
        let _e140 = local_7;
        local_9 = _e140;
    } else {
        let _e141 = hup;
        if _e141 {
            let _e142 = ha;
            let _e143 = hcc;
            let _e145 = hd;
            local_8 = ((_e142 + _e143) + _e145);
        } else {
            let _e147 = hb;
            let _e148 = hcc;
            let _e150 = hd;
            local_8 = ((_e147 + _e148) + _e150);
        }
        let _e153 = local_8;
        local_9 = _e153;
    }
    let _e155 = local_9;
    hcenter = _e155;
    let _e157 = hc;
    let _e161 = here;
    let _e167 = glt_seedOffset();
    let _e169 = glt_hash32_(((_e157 + (vec2<f32>(0.31f, 0.57f) * (_e161.z + 1f))) + _e167));
    hh = _e169;
    let _e171 = hcenter;
    hcenter = (_e171 / vec2(3f));
    let _e175 = glt_progress;
    let _e176 = hcenter;
    let _e177 = hcenter;
    let _e178 = imp;
    let _e181 = rch;
    let _e186 = hh;
    let _e188 = g_2;
    let _e189 = margin_2;
    let _e190 = glt_releaseTime(_e176, clamp((length((_e177 - _e178)) / _e181), 0f, 1f), _e186.x, _e188, _e189);
    if (_e175 < _e190) {
        {
            let _e192 = uv_1;
            let _e193 = glt_getFromColor(_e192);
            col = _e193;
            let _e195 = glt_progress;
            let _e196 = crackTime;
            let _e197 = a_3;
            let _e198 = imp;
            let _e202 = rch;
            crack = clamp(((_e195 - ((_e196 * length((_e197 - _e198))) / _e202)) / 0.03f), 0f, 1f);
            let _e212 = crack;
            let _e214 = hh;
            tilt = ((0.06f * _e212) * (_e214.x - 0.5f));
            let _e225 = hh;
            let _e229 = (_e225.yz - vec2(0.5f));
            let _e238 = tilt;
            let _e240 = tilt;
            let _e242 = glt_rotate(vec3<f32>(0f, 0f, -1f), normalize((vec3<f32>(_e229.x, _e229.y, 0f) + vec3(0.0001f))), cos(_e238), sin(_e240));
            n = _e242;
            let _e244 = col;
            let _e246 = col;
            let _e250 = n;
            let _e251 = light;
            let _e253 = light;
            let _e258 = (_e246.xyz * (1f + (1.2f * (dot(_e250, _e251) + _e253.z))));
            col.x = _e258.x;
            col.y = _e258.y;
            col.z = _e258.z;
            let _e265 = col;
            let _e267 = col;
            let _e269 = crack;
            let _e272 = n;
            let _e273 = halfway;
            let _e280 = col;
            let _e284 = (_e267.xyz + vec3((((_e269 * 0.35f) * pow(max(dot(_e272, _e273), 0f), 400f)) * _e280.w)));
            col.x = _e284.x;
            col.y = _e284.y;
            col.z = _e284.z;
            let _e291 = crack;
            let _e294 = here;
            line = (_e291 * (1f - smoothstep(0f, glt_CRACK_WIDTH, _e294.w)));
            let _e300 = col;
            let _e302 = col;
            let _e308 = col;
            let _e312 = line;
            let _e315 = mix(_e302.xyz, (vec3<f32>(0.95f, 0.98f, 1f) * _e308.w), vec3((0.85f * _e312)));
            col.x = _e315.x;
            col.y = _e315.y;
            col.z = _e315.z;
            let _e322 = col;
            pane = _e322;
            paneDepth = 1f;
        }
    }
    let _e340 = a_3;
    let _e342 = glt_progress;
    let _e344 = a_3;
    let _e345 = imp;
    let _e348 = rch;
    let _e352 = a_3;
    let _e353 = eye;
    let _e358 = glt_progress;
    look = ((_e340 - (((0.06f * _e342) * (_e344 - _e345)) / vec2(_e348))) - (((_e352 - _e353.xy) * 0.06f) * _e358));
    let _e362 = look;
    let _e363 = s_2;
    g0_ = (floor((_e362 / vec2(_e363))) - vec2(1f));
    let _e372 = s_2;
    rows = ceil((1f / _e372));
    let _e376 = g0_;
    j0_ = max(_e376.y, -1f);
    let _e382 = g0_;
    let _e387 = g_2;
    let _e389 = glt_progress;
    let _e391 = glt_progress;
    let _e394 = glt_progress;
    let _e397 = s_2;
    highest = (_e382.y + min(10.5f, (4f + (((((0.5f * _e387) * _e389) * _e391) + (0.25f * _e394)) / _e397))));
    let _e403 = ray;
    let _e404 = ray;
    raySq = dot(_e403, _e404);
    loop {
        let _e409 = ci;
        if !((_e409 < 3i)) {
            break;
        }
        {
            let _e416 = g0_;
            let _e418 = ci;
            let _e421 = j0_;
            let _e423 = glt_corner(vec2<f32>((_e416.x + f32(_e418)), _e421));
            cd = _e423;
            let _e425 = g0_;
            let _e427 = ci;
            let _e432 = j0_;
            let _e434 = glt_corner(vec2<f32>(((_e425.x + f32(_e427)) + 1f), _e432));
            ccc = _e434;
            ri = 0i;
            loop {
                let _e438 = ri;
                if !((_e438 < 11i)) {
                    break;
                }
                {
                    let _e445 = g0_;
                    let _e447 = ci;
                    let _e450 = j0_;
                    let _e451 = ri;
                    c_6 = vec2<f32>((_e445.x + f32(_e447)), (_e450 + f32(_e451)));
                    let _e456 = c_6;
                    let _e458 = rows;
                    let _e460 = c_6;
                    let _e462 = highest;
                    if ((_e456.y > _e458) || (_e460.y > _e462)) {
                        break;
                    }
                    let _e465 = cd;
                    ca = _e465;
                    let _e467 = ccc;
                    cb = _e467;
                    let _e469 = c_6;
                    let _e474 = glt_corner((_e469 + vec2<f32>(0f, 1f)));
                    cd = _e474;
                    let _e475 = c_6;
                    let _e479 = glt_corner((_e475 + vec2(1f)));
                    ccc = _e479;
                    let _e480 = c_6;
                    let _e481 = glt_diagonalUp(_e480);
                    up_1 = _e481;
                    k_2 = 0i;
                    loop {
                        let _e485 = k_2;
                        if !((_e485 < 2i)) {
                            break;
                        }
                        {
                            let _e492 = k_2;
                            let _e495 = up_1;
                            if ((_e492 == 1i) && !(_e495)) {
                                let _e498 = cb;
                                local_10 = _e498;
                            } else {
                                let _e499 = ca;
                                local_10 = _e499;
                            }
                            let _e501 = local_10;
                            p0_2 = _e501;
                            let _e503 = k_2;
                            if (_e503 == 0i) {
                                let _e506 = cb;
                                local_11 = _e506;
                            } else {
                                let _e507 = ccc;
                                local_11 = _e507;
                            }
                            let _e509 = local_11;
                            p1_2 = _e509;
                            let _e511 = k_2;
                            let _e514 = up_1;
                            if ((_e511 == 0i) && _e514) {
                                let _e516 = ccc;
                                local_12 = _e516;
                            } else {
                                let _e517 = cd;
                                local_12 = _e517;
                            }
                            let _e519 = local_12;
                            p2_2 = _e519;
                            let _e521 = p0_2;
                            let _e522 = p1_2;
                            let _e524 = p2_2;
                            mid_2 = (((_e521 + _e522) + _e524) / vec2(3f));
                            let _e530 = c_6;
                            let _e534 = k_2;
                            let _e540 = glt_seedOffset();
                            let _e542 = glt_hash32_(((_e530 + (vec2<f32>(0.31f, 0.57f) * f32((_e534 + 1i)))) + _e540));
                            h1_ = _e542;
                            let _e544 = mid_2;
                            let _e545 = imp;
                            away = (_e544 - _e545);
                            let _e548 = away;
                            dist = length(_e548);
                            let _e551 = dist;
                            let _e552 = rch;
                            dn_2 = clamp((_e551 / _e552), 0f, 1f);
                            let _e558 = glt_progress;
                            let _e559 = mid_2;
                            let _e560 = dn_2;
                            let _e561 = h1_;
                            let _e563 = g_2;
                            let _e564 = margin_2;
                            let _e565 = glt_releaseTime(_e559, _e560, _e561.x, _e563, _e564);
                            e = (_e558 - _e565);
                            let _e568 = e;
                            if (_e568 <= 0f) {
                                continue;
                            }
                            let _e571 = p0_2;
                            let _e572 = mid_2;
                            d0_1 = (_e571 - _e572);
                            let _e575 = p1_2;
                            let _e576 = mid_2;
                            d1_1 = (_e575 - _e576);
                            let _e579 = p2_2;
                            let _e580 = mid_2;
                            d2_ = (_e579 - _e580);
                            let _e583 = d0_1;
                            let _e584 = d0_1;
                            let _e586 = d1_1;
                            let _e587 = d1_1;
                            let _e589 = d2_;
                            let _e590 = d2_;
                            size2_ = max(dot(_e583, _e584), max(dot(_e586, _e587), dot(_e589, _e590)));
                            let _e595 = mid_2;
                            let _e598 = g_2;
                            let _e600 = e;
                            let _e602 = e;
                            let _e605 = a_3;
                            let _e610 = size2_;
                            let _e614 = e;
                            if (abs(((_e595.y - (((0.5f * _e598) * _e600) * _e602)) - _e605.y)) > ((1.25f * sqrt(_e610)) + (0.36f * _e614))) {
                                continue;
                            }
                            let _e619 = dn_2;
                            near = (1f - _e619);
                            let _e622 = away;
                            let _e623 = dist;
                            let _e630 = h1_;
                            let _e636 = near;
                            let _e638 = (((_e622 / vec2(max(_e623, 0.001f))) * (0.03f + (0.08f * _e630.y))) * (0.4f + _e636));
                            let _e641 = near;
                            let _e643 = h1_;
                            vel = vec3<f32>(_e638.x, _e638.y, -((0.05f + ((0.2f * _e641) * _e643.z))));
                            let _e652 = mid_2;
                            let _e657 = vel;
                            let _e658 = e;
                            let _e663 = g_2;
                            let _e665 = e;
                            let _e667 = e;
                            pos = ((vec3<f32>(_e652.x, _e652.y, 0f) + (_e657 * _e658)) - vec3<f32>(0f, (((0.5f * _e663) * _e665) * _e667), 0f));
                            let _e673 = pos;
                            let _e676 = s_2;
                            if ((_e673.y + (1.5f * _e676)) < -0.05f) {
                                continue;
                            }
                            let _e682 = pos;
                            let _e683 = eye;
                            let _e685 = ray;
                            missed = cross((_e682 - _e683), _e685);
                            let _e688 = pos;
                            let _e689 = a_3;
                            let _e695 = light;
                            unlit = cross((_e688 - vec3<f32>(_e689.x, _e689.y, 0f)), _e695);
                            let _e698 = missed;
                            let _e699 = missed;
                            let _e701 = size2_;
                            let _e702 = raySq;
                            seen = (dot(_e698, _e699) < (_e701 * _e702));
                            let _e706 = unlit;
                            let _e707 = unlit;
                            let _e709 = size2_;
                            lit = (dot(_e706, _e707) < _e709);
                            let _e712 = seen;
                            let _e714 = lit;
                            if (!(_e712) && !(_e714)) {
                                continue;
                            }
                            let _e717 = c_6;
                            let _e721 = k_2;
                            let _e727 = glt_seedOffset();
                            let _e729 = glt_hash32_(((_e717 + (vec2<f32>(0.73f, 0.19f) * f32((_e721 + 1i)))) + _e727));
                            h2_ = _e729;
                            let _e731 = h2_;
                            let _e735 = h2_;
                            let _e740 = h2_;
                            axis = normalize((vec3<f32>((_e731.x - 0.5f), (_e735.y - 0.5f), (0.3f * (_e740.z - 0.5f))) + vec3(0.0001f)));
                            let _e753 = h2_;
                            let _e757 = h2_;
                            if (_e757.x < 0.5f) {
                                local_13 = -1f;
                            } else {
                                local_13 = 1f;
                            }
                            let _e765 = local_13;
                            let _e767 = e;
                            angle = (((3f + (5f * _e753.z)) * _e765) * _e767);
                            let _e770 = angle;
                            cs = cos(_e770);
                            let _e773 = angle;
                            sn = sin(_e773);
                            let _e781 = axis;
                            let _e782 = cs;
                            let _e783 = sn;
                            let _e784 = glt_rotate(vec3<f32>(0f, 0f, -1f), _e781, _e782, _e783);
                            n_1 = _e784;
                            let _e788 = e;
                            rel = smoothstep(0f, 0.04f, _e788);
                            let _e791 = ray;
                            let _e792 = n_1;
                            den = dot(_e791, _e792);
                            let _e795 = pos;
                            let _e796 = eye;
                            let _e798 = n_1;
                            let _e800 = den;
                            if (abs(_e800) > 0.0001f) {
                                let _e804 = den;
                                local_14 = _e804;
                            } else {
                                local_14 = 0.0001f;
                            }
                            let _e807 = local_14;
                            t = (dot((_e795 - _e796), _e798) / _e807);
                            let _e810 = seen;
                            let _e811 = t;
                            let _e815 = t;
                            let _e816 = t2_;
                            let _e819 = t;
                            let _e820 = paneDepth;
                            if (((_e810 && (_e811 > 0f)) && (_e815 < _e816)) && (_e819 < _e820)) {
                                {
                                    let _e823 = mid_2;
                                    let _e824 = eye;
                                    let _e825 = t;
                                    let _e826 = ray;
                                    let _e829 = pos;
                                    let _e831 = axis;
                                    let _e832 = cs;
                                    let _e833 = sn;
                                    let _e835 = glt_rotate(((_e824 + (_e825 * _e826)) - _e829), _e831, _e832, -(_e833));
                                    q_8 = (_e823 + _e835.xy);
                                    let _e839 = q_8;
                                    let _e841 = glt_ratio;
                                    let _e842 = q_8;
                                    let _e846 = q_8;
                                    let _e849 = q_8;
                                    border = min(min(_e839.x, (_e841 - _e842.x)), min(_e846.y, (1f - _e849.y)));
                                    let _e855 = q_8;
                                    let _e856 = p0_2;
                                    let _e857 = p1_2;
                                    let _e858 = p2_2;
                                    let _e859 = glt_triangleDist(_e855, _e856, _e857, _e858);
                                    inside = _e859;
                                    let _e861 = inside;
                                    let _e862 = border;
                                    ed = min(_e861, _e862);
                                    let _e865 = ed;
                                    if (_e865 > 0f) {
                                        {
                                            let _e868 = den;
                                            if (_e868 > 0f) {
                                                let _e871 = n_1;
                                                local_15 = -(_e871);
                                            } else {
                                                let _e873 = n_1;
                                                local_15 = _e873;
                                            }
                                            let _e875 = local_15;
                                            nf = _e875;
                                            let _e877 = q_8;
                                            let _e879 = glt_ratio;
                                            let _e881 = q_8;
                                            let _e884 = glt_getFromColor(vec2<f32>((_e877.x / _e879), _e881.y));
                                            col_1 = _e884;
                                            let _e886 = col_1;
                                            let _e888 = col_1;
                                            let _e891 = nf;
                                            let _e892 = light;
                                            let _e894 = light;
                                            let _e901 = rel;
                                            let _e903 = (_e888.xyz * mix(1f, clamp((dot(_e891, _e892) / -(_e894.z)), 0.45f, 1.1f), _e901));
                                            col_1.x = _e903.x;
                                            col_1.y = _e903.y;
                                            col_1.z = _e903.z;
                                            let _e910 = nf;
                                            let _e911 = halfway;
                                            glint = max(dot(_e910, _e911), 0f);
                                            let _e916 = col_1;
                                            let _e918 = col_1;
                                            let _e920 = rel;
                                            let _e923 = glint;
                                            let _e927 = col_1;
                                            let _e931 = (_e918.xyz + vec3((((_e920 * 0.3f) * pow(_e923, 60f)) * _e927.w)));
                                            col_1.x = _e931.x;
                                            col_1.y = _e931.y;
                                            col_1.z = _e931.z;
                                            let _e941 = inside;
                                            let _e946 = rel;
                                            line_1 = ((0.85f * (1f - smoothstep(0f, glt_CRACK_WIDTH, _e941))) * (1f - _e946));
                                            let _e951 = rel;
                                            let _e955 = ed;
                                            let _e961 = glint;
                                            bevel = (((0.8f * _e951) * (1f - smoothstep(0f, glt_BEVEL, _e955))) * (0.3f + (0.7f * pow(_e961, 6f))));
                                            let _e968 = col_1;
                                            let _e970 = col_1;
                                            let _e976 = col_1;
                                            let _e979 = line_1;
                                            let _e980 = bevel;
                                            let _e983 = mix(_e970.xyz, (vec3<f32>(0.92f, 0.97f, 0.97f) * _e976.w), vec3(max(_e979, _e980)));
                                            col_1.x = _e983.x;
                                            col_1.y = _e983.y;
                                            col_1.z = _e983.z;
                                            let _e995 = ed;
                                            let _e997 = rel;
                                            cover = mix(1f, smoothstep(0f, 0.0024f, _e995), _e997);
                                            let _e1000 = t;
                                            let _e1001 = t1_;
                                            if (_e1000 < _e1001) {
                                                {
                                                    let _e1003 = t1_;
                                                    t2_ = _e1003;
                                                    let _e1004 = c1_;
                                                    c2_ = _e1004;
                                                    let _e1005 = a1_;
                                                    a2_ = _e1005;
                                                    let _e1006 = t;
                                                    t1_ = _e1006;
                                                    let _e1007 = col_1;
                                                    c1_ = _e1007;
                                                    let _e1008 = cover;
                                                    a1_ = _e1008;
                                                }
                                            } else {
                                                {
                                                    let _e1009 = t;
                                                    t2_ = _e1009;
                                                    let _e1010 = col_1;
                                                    c2_ = _e1010;
                                                    let _e1011 = cover;
                                                    a2_ = _e1011;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            let _e1012 = light;
                            let _e1013 = n_1;
                            lden = dot(_e1012, _e1013);
                            let _e1016 = pos;
                            let _e1017 = a_3;
                            let _e1023 = n_1;
                            let _e1025 = lden;
                            if (abs(_e1025) > 0.0001f) {
                                let _e1029 = lden;
                                local_16 = _e1029;
                            } else {
                                local_16 = 0.0001f;
                            }
                            let _e1032 = local_16;
                            ts = (dot((_e1016 - vec3<f32>(_e1017.x, _e1017.y, 0f)), _e1023) / _e1032);
                            let _e1035 = lit;
                            let _e1036 = ts;
                            if (_e1035 && (_e1036 > 0f)) {
                                {
                                    let _e1040 = mid_2;
                                    let _e1041 = a_3;
                                    let _e1046 = ts;
                                    let _e1047 = light;
                                    let _e1050 = pos;
                                    let _e1052 = axis;
                                    let _e1053 = cs;
                                    let _e1054 = sn;
                                    let _e1056 = glt_rotate(((vec3<f32>(_e1041.x, _e1041.y, 0f) + (_e1046 * _e1047)) - _e1050), _e1052, _e1053, -(_e1054));
                                    qs = (_e1040 + _e1056.xy);
                                    let _e1060 = qs;
                                    let _e1061 = p0_2;
                                    let _e1062 = p1_2;
                                    let _e1063 = p2_2;
                                    let _e1064 = glt_triangleDist(_e1060, _e1061, _e1062, _e1063);
                                    let _e1065 = qs;
                                    let _e1067 = glt_ratio;
                                    let _e1068 = qs;
                                    let _e1072 = qs;
                                    let _e1075 = qs;
                                    eds = min(_e1064, min(min(_e1065.x, (_e1067 - _e1068.x)), min(_e1072.y, (1f - _e1075.y))));
                                    let _e1082 = eds;
                                    if (_e1082 > 0f) {
                                        {
                                            let _e1085 = shadow;
                                            let _e1086 = rel;
                                            let _e1090 = ts;
                                            let _e1093 = eds;
                                            let _e1101 = ts;
                                            shadow = max(_e1085, (((_e1086 * smoothstep(0f, (0.004f + (0.08f * _e1090)), _e1093)) * 0.45f) * (1f - smoothstep(0.1f, 0.9f, _e1101))));
                                        }
                                    }
                                }
                            }
                        }
                        continuing {
                            let _e489 = k_2;
                            k_2 = (_e489 + 1i);
                        }
                    }
                }
                continuing {
                    let _e442 = ri;
                    ri = (_e442 + 1i);
                }
            }
        }
        continuing {
            let _e413 = ci;
            ci = (_e413 + 1i);
        }
    }
    let _e1106 = uv_1;
    let _e1107 = glt_getToColor(_e1106);
    back = _e1107;
    let _e1109 = back;
    let _e1111 = back;
    let _e1114 = shadow;
    let _e1116 = (_e1111.xyz * (1f - _e1114));
    back.x = _e1116.x;
    back.y = _e1116.y;
    back.z = _e1116.z;
    let _e1123 = pane;
    let _e1125 = pane;
    let _e1128 = shadow;
    let _e1130 = (_e1125.xyz * (1f - _e1128));
    pane.x = _e1130.x;
    pane.y = _e1130.y;
    pane.z = _e1130.z;
    let _e1137 = paneDepth;
    if (_e1137 == 1f) {
        let _e1140 = pane;
        back = _e1140;
    }
    let _e1141 = c1_;
    let _e1142 = a1_;
    let _e1144 = c2_;
    let _e1145 = a2_;
    let _e1147 = a1_;
    let _e1152 = back;
    let _e1154 = a1_;
    let _e1156 = a2_;
    color = (((_e1141 * _e1142) + (_e1144 * min(_e1145, (1f - _e1147)))) + (_e1152 * max(((1f - _e1154) - _e1156), 0f)));
    let _e1163 = color;
    let _e1165 = color;
    let _e1167 = a_3;
    let _e1168 = glt_flash(_e1167);
    let _e1169 = color;
    let _e1173 = (_e1165.xyz + vec3((_e1168 * _e1169.w)));
    color.x = _e1173.x;
    color.y = _e1173.y;
    color.z = _e1173.z;
    let _e1180 = color;
    return _e1180;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
