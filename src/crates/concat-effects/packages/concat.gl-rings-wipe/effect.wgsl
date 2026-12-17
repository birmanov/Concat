// SPDX-License-Identifier: MIT
// RingsWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_count: i32 = 6i;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_stagger: f32 = 0.5f;

const glt_radial: bool = false;

const glt_borderWidth: f32 = 0.008f;

const glt_borderColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_smoothness: f32 = 0.004f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ringProgress(i: f32, k: f32, d: f32, t: f32) -> f32 {
    var i_1: f32;
    var k_1: f32;
    var d_1: f32;
    var t_1: f32;

    i_1 = i;
    k_1 = k;
    d_1 = d;
    t_1 = t;
    let _e20 = t_1;
    let _e21 = i_1;
    let _e22 = k_1;
    let _e24 = d_1;
    let _e27 = d_1;
    return clamp(((_e20 - ((_e21 * _e22) * _e24)) / _e27), 0f, 1f);
}

fn glt_ringMask(i_2: f32, lp: f32, w: f32, rad: f32, a: f32, s: f32) -> f32 {
    var i_3: f32;
    var lp_1: f32;
    var w_1: f32;
    var rad_1: f32;
    var a_1: f32;
    var s_1: f32;
    var odd: bool;
    var e: f32;
    var f: f32;
    var x: f32;
    var local: f32;
    var dist: f32;
    var local_1: f32;
    var aa: f32;
    var arc: f32;
    var e_1: f32;
    var lo: f32;
    var hi: f32;
    var dist_1: f32;

    i_3 = i_2;
    lp_1 = lp;
    w_1 = w;
    rad_1 = rad;
    a_1 = a;
    s_1 = s;
    let _e24 = i_3;
    odd = ((_e24 - (floor((_e24 / 2f)) * 2f)) > 0.5f);
    if glt_radial {
        {
            let _e33 = s_1;
            let _e34 = w_1;
            e = (_e33 / _e34);
            let _e37 = e;
            let _e40 = e;
            let _e42 = lp_1;
            f = mix(-(_e37), (1f + _e40), _e42);
            let _e45 = rad_1;
            let _e46 = i_3;
            let _e47 = w_1;
            let _e50 = w_1;
            x = clamp(((_e45 - (_e46 * _e47)) / _e50), 0f, 1f);
            let _e56 = odd;
            if _e56 {
                let _e57 = f;
                let _e59 = x;
                local = (_e57 - (1f - _e59));
            } else {
                let _e62 = f;
                let _e63 = x;
                local = (_e62 - _e63);
            }
            let _e66 = local;
            let _e67 = w_1;
            dist = (_e66 * _e67);
            let _e70 = s_1;
            let _e72 = s_1;
            let _e73 = dist;
            return smoothstep(-(_e70), _e72, _e73);
        }
    }
    let _e75 = odd;
    if _e75 {
        let _e77 = a_1;
        local_1 = (1f - _e77);
    } else {
        let _e79 = a_1;
        local_1 = _e79;
    }
    let _e81 = local_1;
    aa = _e81;
    let _e86 = rad_1;
    let _e87 = s_1;
    arc = (6.2831855f * max(_e86, _e87));
    let _e91 = s_1;
    let _e92 = arc;
    e_1 = (_e91 / _e92);
    let _e95 = e_1;
    let _e96 = e_1;
    let _e98 = lp_1;
    lo = mix(_e95, -(_e96), _e98);
    let _e101 = e_1;
    let _e104 = e_1;
    let _e106 = lp_1;
    hi = mix(-(_e101), (1f + _e104), _e106);
    let _e109 = aa;
    let _e110 = lo;
    let _e112 = hi;
    let _e113 = aa;
    let _e116 = aa;
    let _e119 = lo;
    let _e121 = hi;
    let _e122 = aa;
    dist_1 = max(min((_e109 - _e110), (_e112 - _e113)), min(((_e116 - 1f) - _e119), ((_e121 - _e122) + 1f)));
    let _e129 = s_1;
    let _e131 = s_1;
    let _e132 = dist_1;
    let _e133 = arc;
    return smoothstep(-(_e129), _e131, (_e132 * _e133));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec4<f32>;
    var b: vec4<f32>;
    var local_2: i32;
    var n: f32;
    var p_4: vec2<f32>;
    var far: vec2<f32>;
    var R: f32;
    var w_2: f32;
    var rad_2: f32;
    var local_3: f32;
    var turn: f32;
    var s_2: f32;
    var t_2: f32;
    var k_2: f32 = 0.5f;
    var d_2: f32;
    var j: f32;
    var inner: f32;
    var outer: f32;
    var li: f32;
    var lo_1: f32;
    var m: f32;
    var c: vec4<f32>;
    var on: f32;
    var hw: f32;
    var line: f32;
    var o: f32;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e14 = uv_1;
    let _e15 = glt_getFromColor(_e14);
    a_2 = _e15;
    let _e17 = uv_1;
    let _e18 = glt_getToColor(_e17);
    b = _e18;
    if false {
        local_2 = 1i;
    } else {
        local_2 = glt_count;
    }
    let _e25 = local_2;
    n = f32(_e25);
    let _e28 = uv_1;
    let _e30 = glt_ratio;
    p_4 = ((_e28 - glt_center) * vec2<f32>(_e30, 1f));
    let _e53 = glt_ratio;
    far = (vec2<f32>(0.5f, 0.5f) * vec2<f32>(_e53, 1f));
    let _e58 = far;
    R = (length(_e58) + glt_AA);
    let _e62 = R;
    let _e63 = n;
    w_2 = (_e62 / _e63);
    let _e66 = p_4;
    rad_2 = length(_e66);
    let _e69 = rad_2;
    if (_e69 > 0f) {
        let _e72 = p_4;
        let _e74 = p_4;
        local_3 = fract((atan2(_e72.x, _e74.y) / 6.2831855f));
    } else {
        local_3 = 0f;
    }
    let _e84 = local_3;
    turn = _e84;
    let _e87 = w_2;
    s_2 = max(min(glt_smoothness, (0.25f * _e87)), glt_AA);
    let _e92 = glt_progress;
    let _e93 = glt_progress;
    let _e94 = glt_progress;
    let _e98 = glt_progress;
    t_2 = mix(_e92, ((_e93 * _e94) * (3f - (2f * _e98))), 0.35f);
    let _e112 = k_2;
    let _e113 = n;
    d_2 = (1f / (1f + (_e112 * (_e113 - 1f))));
    let _e120 = rad_2;
    let _e121 = w_2;
    j = floor(((_e120 / _e121) + 0.5f));
    let _e127 = j;
    let _e131 = n;
    inner = clamp((_e127 - 1f), 0f, (_e131 - 1f));
    let _e136 = j;
    let _e138 = n;
    outer = clamp(_e136, 0f, (_e138 - 1f));
    let _e143 = inner;
    let _e144 = k_2;
    let _e145 = d_2;
    let _e146 = t_2;
    let _e147 = glt_ringProgress(_e143, _e144, _e145, _e146);
    li = _e147;
    let _e149 = outer;
    let _e150 = k_2;
    let _e151 = d_2;
    let _e152 = t_2;
    let _e153 = glt_ringProgress(_e149, _e150, _e151, _e152);
    lo_1 = _e153;
    let _e155 = inner;
    let _e156 = li;
    let _e157 = w_2;
    let _e158 = rad_2;
    let _e159 = turn;
    let _e160 = s_2;
    let _e161 = glt_ringMask(_e155, _e156, _e157, _e158, _e159, _e160);
    let _e162 = outer;
    let _e163 = lo_1;
    let _e164 = w_2;
    let _e165 = rad_2;
    let _e166 = turn;
    let _e167 = s_2;
    let _e168 = glt_ringMask(_e162, _e163, _e164, _e165, _e166, _e167);
    let _e171 = rad_2;
    let _e172 = j;
    let _e173 = w_2;
    m = mix(_e161, _e168, smoothstep(-0.0015f, glt_AA, (_e171 - (_e172 * _e173))));
    let _e179 = a_2;
    let _e181 = a_2;
    let _e183 = (_e179.xyz * _e181.w);
    let _e184 = a_2;
    let _e190 = b;
    let _e192 = b;
    let _e194 = (_e190.xyz * _e192.w);
    let _e195 = b;
    let _e201 = m;
    c = mix(vec4<f32>(_e183.x, _e183.y, _e183.z, _e184.w), vec4<f32>(_e194.x, _e194.y, _e194.z, _e195.w), vec4(_e201));
    let _e208 = j;
    let _e212 = j;
    let _e213 = n;
    if ((true && (_e208 >= 1f)) && (_e212 <= (_e213 - 1f))) {
        {
            let _e220 = li;
            let _e223 = lo_1;
            on = min(1f, ((4f * _e220) * (1f - _e223)));
            let _e232 = w_2;
            hw = min(0.004f, ((0.5f * _e232) - glt_AA));
            let _e238 = hw;
            let _e240 = hw;
            let _e242 = rad_2;
            let _e243 = j;
            let _e244 = w_2;
            line = ((1f - smoothstep((_e238 - glt_AA), (_e240 + glt_AA), abs((_e242 - (_e243 * _e244))))) * 1f);
            let _e264 = line;
            let _e266 = on;
            o = ((1f * _e264) * _e266);
            let _e275 = o;
            let _e276 = (vec3<f32>(1f, 1f, 1f) * _e275);
            let _e277 = o;
            let _e282 = c;
            let _e284 = o;
            c = (vec4<f32>(_e276.x, _e276.y, _e276.z, _e277) + (_e282 * (1f - _e284)));
        }
    }
    let _e288 = c;
    if (_e288.w > 0f) {
        let _e292 = c;
        let _e294 = c;
        let _e297 = (_e292.xyz / vec3(_e294.w));
        let _e298 = c;
        local_4 = vec4<f32>(_e297.x, _e297.y, _e297.z, _e298.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e307 = local_4;
    return _e307;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
