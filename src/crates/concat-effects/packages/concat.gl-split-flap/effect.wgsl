// SPDX-License-Identifier: MIT
// SplitFlap from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: vec2<i32> = vec2<i32>(8i, 6i);

const glt_stagger: f32 = 0.6f;

const glt_randomness: f32 = 0.3f;

const glt_flaps: i32 = 1i;

const glt_gap: f32 = 0.004f;

const glt_perspective: f32 = 0.35f;

const glt_shading: f32 = 0.4f;

const glt_background: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.001f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e15 = v_1;
    v3_ = fract((vec3<f32>(_e15.xyx) * 0.1031f));
    let _e22 = v3_;
    let _e23 = v3_;
    let _e24 = v3_;
    v3_ = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = v3_;
    let _e34 = v3_;
    let _e37 = v3_;
    return fract(((_e32.x + _e34.y) * _e37.z));
}

fn glt_cellTime(cell: vec2<f32>, grid: vec2<f32>) -> f32 {
    var cell_1: vec2<f32>;
    var grid_1: vec2<f32>;
    var wave: f32;
    var order: f32;
    var delay: f32 = 0.6f;

    cell_1 = cell;
    grid_1 = grid;
    let _e17 = cell_1;
    let _e20 = grid_1;
    let _e24 = cell_1;
    let _e29 = grid_1;
    let _e34 = grid_1;
    wave = ((_e17.x + (0.5f * ((_e20.y - 1f) - _e24.y))) / max(((_e29.x - 1f) + (0.5f * (_e34.y - 1f))), 1f));
    let _e44 = wave;
    let _e45 = cell_1;
    let _e49 = glt_hash12_((_e45 + vec2(17f)));
    order = mix(_e44, _e49, glt_randomness);
    let _e57 = glt_progress;
    let _e58 = order;
    let _e59 = delay;
    let _e63 = delay;
    return clamp(((_e57 - (_e58 * _e59)) / (1f - _e63)), 0f, 1f);
}

fn glt_flapIndex(t: f32, n: f32) -> f32 {
    var t_1: f32;
    var n_1: f32;

    t_1 = t;
    n_1 = n;
    let _e17 = t_1;
    let _e18 = n_1;
    let _e21 = n_1;
    return min(floor((_e17 * _e18)), (_e21 - 1f));
}

fn glt_flapAngle(t_2: f32, n_2: f32) -> f32 {
    var t_3: f32;
    var n_3: f32;
    var u: f32;

    t_3 = t_2;
    n_3 = n_2;
    let _e17 = t_3;
    let _e18 = n_3;
    let _e20 = t_3;
    let _e21 = n_3;
    let _e22 = glt_flapIndex(_e20, _e21);
    u = ((_e17 * _e18) - _e22);
    let _e25 = u;
    let _e29 = u;
    return ((glt_PI * _e25) * (0.3f + (0.7f * _e29)));
}

fn glt_card(i: f32, n_4: f32, cell_2: vec2<f32>, grid_2: vec2<f32>, lc: vec2<f32>) -> vec4<f32> {
    var i_1: f32;
    var n_5: f32;
    var cell_3: vec2<f32>;
    var grid_3: vec2<f32>;
    var lc_1: vec2<f32>;
    var src: vec2<f32>;

    i_1 = i;
    n_5 = n_4;
    cell_3 = cell_2;
    grid_3 = grid_2;
    lc_1 = lc;
    let _e23 = i_1;
    if (_e23 < 0.5f) {
        let _e26 = cell_3;
        let _e27 = lc_1;
        let _e29 = grid_3;
        let _e31 = glt_getFromColor(((_e26 + _e27) / _e29));
        return _e31;
    }
    let _e32 = cell_3;
    src = _e32;
    let _e34 = i_1;
    let _e35 = n_5;
    if (_e34 < (_e35 - 0.5f)) {
        let _e39 = cell_3;
        let _e42 = i_1;
        let _e47 = glt_hash12_(((_e39 * 3.7f) + vec2((_e42 * 11.3f))));
        let _e48 = cell_3;
        let _e51 = i_1;
        let _e59 = glt_hash12_((((_e48 * 5.3f) + vec2((_e51 * 7.9f))) + vec2(1.7f)));
        let _e61 = grid_3;
        src = floor((vec2<f32>(_e47, _e59) * _e61));
    }
    let _e64 = src;
    let _e65 = lc_1;
    let _e67 = grid_3;
    let _e69 = glt_getToColor(((_e64 + _e65) / _e67));
    return _e69;
}

fn glt_cardMask(x: f32, f: f32, cellSize: vec2<f32>, g: f32) -> f32 {
    var x_1: f32;
    var f_1: f32;
    var cellSize_1: vec2<f32>;
    var g_1: f32;
    var e: f32;
    var d: f32;

    x_1 = x;
    f_1 = f;
    cellSize_1 = cellSize;
    g_1 = g;
    let _e21 = g_1;
    if (_e21 <= 0f) {
        return 1f;
    }
    let _e26 = g_1;
    e = (glt_EDGE * min(1f, (_e26 / 0.004f)));
    let _e34 = x_1;
    let _e36 = x_1;
    let _e39 = cellSize_1;
    let _e43 = f_1;
    let _e46 = f_1;
    let _e49 = cellSize_1;
    d = min((min(_e34, (1f - _e36)) * _e39.x), (min((2f * _e43), (0.5f - _e46)) * _e49.y));
    let _e55 = g_1;
    let _e57 = e;
    let _e60 = g_1;
    let _e62 = e;
    let _e64 = d;
    return smoothstep(((0.5f * _e55) - _e57), ((0.5f * _e60) + _e62), _e64);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var grid_4: vec2<f32> = vec2<f32>(8f, 6f);
    var n_6: f32 = 1f;
    var cellSize_2: vec2<f32>;
    var cell_4: vec2<f32>;
    var l: vec2<f32>;
    var g_2: f32;
    var w: f32;
    var upper: bool;
    var t_4: f32;
    var k: f32;
    var a: f32;
    var started: bool;
    var landed: bool;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var color: vec4<f32>;
    var local_3: f32;
    var nearest: f32 = -1f;
    var d_1: i32 = -1i;
    var nc: vec2<f32>;
    var local_4: f32;
    var nt: f32;
    var local_5: f32;
    var na: f32;
    var fc: f32;
    var fs: f32;
    var f_2: f32;
    var z: f32;
    var lx: f32;
    var front: bool;
    var local_6: f32;
    var lc_2: vec2<f32>;
    var m: f32;
    var local_7: f32;
    var img: vec4<f32>;
    var local_8: f32;
    var lambert: f32;

    uv_1 = uv;
    let _e34 = glt_ratio;
    let _e37 = grid_4;
    let _e39 = glt_ratio;
    cellSize_2 = ((vec2<f32>(_e34, 1f) / _e37) / vec2(min(_e39, 1f)));
    let _e45 = uv_1;
    let _e46 = grid_4;
    cell_4 = floor((_e45 * _e46));
    let _e50 = uv_1;
    let _e51 = grid_4;
    let _e53 = cell_4;
    l = ((_e50 * _e51) - _e53);
    let _e58 = glt_progress;
    let _e64 = glt_progress;
    g_2 = ((glt_gap * smoothstep(0f, 0.12f, _e58)) * (1f - smoothstep(0.88f, 1f, _e64)));
    let _e69 = l;
    w = (_e69.y - 0.5f);
    let _e74 = w;
    upper = (_e74 >= 0f);
    let _e78 = cell_4;
    let _e79 = grid_4;
    let _e80 = glt_cellTime(_e78, _e79);
    t_4 = _e80;
    let _e82 = t_4;
    let _e83 = n_6;
    let _e84 = glt_flapIndex(_e82, _e83);
    k = _e84;
    let _e86 = t_4;
    let _e87 = n_6;
    let _e88 = glt_flapAngle(_e86, _e87);
    a = _e88;
    let _e90 = t_4;
    let _e91 = n_6;
    let _e93 = k;
    started = ((_e90 * _e91) > _e93);
    let _e96 = t_4;
    landed = (_e96 >= 1f);
    let _e100 = k;
    let _e101 = upper;
    if _e101 {
        let _e102 = started;
        if _e102 {
            local = 1f;
        } else {
            local = 0f;
        }
        let _e106 = local;
        local_2 = _e106;
    } else {
        let _e107 = landed;
        if _e107 {
            local_1 = 1f;
        } else {
            local_1 = 0f;
        }
        let _e111 = local_1;
        local_2 = _e111;
    }
    let _e113 = local_2;
    let _e115 = n_6;
    let _e116 = cell_4;
    let _e117 = grid_4;
    let _e118 = l;
    let _e119 = glt_card((_e100 + _e113), _e115, _e116, _e117, _e118);
    color = _e119;
    let _e121 = started;
    let _e122 = landed;
    if (_e121 && !(_e122)) {
        let _e125 = color;
        let _e127 = color;
        let _e133 = upper;
        if _e133 {
            let _e134 = a;
            local_3 = cos(_e134);
        } else {
            let _e136 = a;
            local_3 = -(cos(_e136));
        }
        let _e140 = local_3;
        let _e145 = (_e127.xyz * (1f - (0.17999999f * max(_e140, 0f))));
        color.x = _e145.x;
        color.y = _e145.y;
        color.z = _e145.z;
    }
    let _e152 = color;
    let _e153 = l;
    let _e155 = w;
    let _e157 = cellSize_2;
    let _e158 = g_2;
    let _e159 = glt_cardMask(_e153.x, abs(_e155), _e157, _e158);
    color = mix(glt_background, _e152, vec4(_e159));
    loop {
        let _e168 = d_1;
        if !((_e168 <= 1i)) {
            break;
        }
        {
            let _e175 = cell_4;
            let _e176 = d_1;
            nc = (_e175 + vec2<f32>(f32(_e176), 0f));
            let _e182 = nc;
            let _e186 = nc;
            let _e188 = grid_4;
            if ((_e182.x < 0f) || (_e186.x > (_e188.x - 1f))) {
                continue;
            }
            let _e194 = d_1;
            if (_e194 == 0i) {
                let _e197 = t_4;
                local_4 = _e197;
            } else {
                let _e198 = nc;
                let _e199 = grid_4;
                let _e200 = glt_cellTime(_e198, _e199);
                local_4 = _e200;
            }
            let _e202 = local_4;
            nt = _e202;
            let _e204 = d_1;
            if (_e204 == 0i) {
                let _e207 = a;
                local_5 = _e207;
            } else {
                let _e208 = nt;
                let _e209 = n_6;
                let _e210 = glt_flapAngle(_e208, _e209);
                local_5 = _e210;
            }
            let _e212 = local_5;
            na = _e212;
            let _e214 = na;
            fc = cos(_e214);
            let _e217 = na;
            fs = sin(_e217);
            let _e220 = fc;
            let _e224 = w;
            let _e227 = fc;
            if ((abs(_e220) < 0.00001f) || ((_e224 >= 0f) != (_e227 > 0f))) {
                continue;
            }
            let _e232 = w;
            let _e233 = fc;
            f_2 = (_e232 / _e233);
            let _e236 = f_2;
            if (_e236 > 0.5f) {
                continue;
            }
            let _e239 = f_2;
            let _e240 = fs;
            z = (_e239 * _e240);
            let _e243 = z;
            let _e244 = nearest;
            if (_e243 <= _e244) {
                continue;
            }
            let _e247 = l;
            let _e249 = d_1;
            let _e255 = z;
            lx = (0.5f + (((_e247.x - f32(_e249)) - 0.5f) * (1f - (glt_perspective * _e255))));
            let _e261 = lx;
            let _e264 = lx;
            if ((_e261 < 0f) || (_e264 > 1f)) {
                continue;
            }
            let _e268 = fc;
            front = (_e268 > 0f);
            let _e272 = lx;
            let _e273 = front;
            if _e273 {
                let _e275 = f_2;
                local_6 = (0.5f + _e275);
            } else {
                let _e278 = f_2;
                local_6 = (0.5f - _e278);
            }
            let _e281 = local_6;
            lc_2 = vec2<f32>(_e272, _e281);
            let _e284 = lx;
            let _e285 = f_2;
            let _e286 = cellSize_2;
            let _e287 = g_2;
            let _e288 = glt_cardMask(_e284, _e285, _e286, _e287);
            m = _e288;
            let _e290 = m;
            if (_e290 <= 0f) {
                continue;
            }
            let _e293 = nt;
            let _e294 = n_6;
            let _e295 = glt_flapIndex(_e293, _e294);
            let _e296 = front;
            if _e296 {
                local_7 = 0f;
            } else {
                local_7 = 1f;
            }
            let _e300 = local_7;
            let _e302 = n_6;
            let _e303 = nc;
            let _e304 = grid_4;
            let _e305 = lc_2;
            let _e306 = glt_card((_e295 + _e300), _e302, _e303, _e304, _e305);
            img = _e306;
            let _e308 = front;
            if _e308 {
                let _e310 = fc;
                let _e313 = fs;
                local_8 = ((0.92f * _e310) - (0.4f * _e313));
            } else {
                let _e317 = fs;
                let _e320 = fc;
                local_8 = ((0.4f * _e317) - (0.92f * _e320));
            }
            let _e324 = local_8;
            lambert = (_e324 / 0.92f);
            let _e328 = img;
            let _e330 = img;
            let _e336 = lambert;
            let _e341 = (_e330.xyz * mix(0.6f, 1f, clamp(_e336, 0f, 1f)));
            img.x = _e341.x;
            img.y = _e341.y;
            img.z = _e341.z;
            let _e348 = color;
            let _e349 = img;
            let _e350 = m;
            color = mix(_e348, _e349, vec4(_e350));
            let _e353 = z;
            nearest = _e353;
        }
        continuing {
            let _e172 = d_1;
            d_1 = (_e172 + 1i);
        }
    }
    let _e354 = color;
    return _e354;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
