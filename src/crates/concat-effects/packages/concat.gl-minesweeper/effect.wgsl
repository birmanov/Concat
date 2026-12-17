// SPDX-License-Identifier: MIT
// Minesweeper from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 10f;

const glt_mines: f32 = 0.12f;

const glt_highlight: vec4<f32> = vec4<f32>(1f, 1f, 1f, 0.55f);

const glt_shade: vec4<f32> = vec4<f32>(0.36f, 0.38f, 0.42f, 0.6f);

const glt_plate: vec4<f32> = vec4<f32>(0.8f, 0.8f, 0.8f, 0.7f);

const glt_one: vec4<f32> = vec4<f32>(0.1f, 0.2f, 0.95f, 1f);

const glt_two: vec4<f32> = vec4<f32>(0.05f, 0.5f, 0.1f, 1f);

const glt_three: vec4<f32> = vec4<f32>(0.88f, 0.08f, 0.08f, 1f);

const glt_flash: vec4<f32> = vec4<f32>(0.95f, 0.15f, 0.1f, 0.7f);

const glt_OPEN: f32 = 0.05f;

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
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    p3_ = fract((vec3<f32>(_e15.xyx) * 0.1031f));
    let _e22 = p3_;
    let _e23 = p3_;
    let _e24 = p3_;
    p3_ = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = p3_;
    let _e34 = p3_;
    let _e37 = p3_;
    return fract(((_e32.x + _e34.y) * _e37.z));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e15 = p_7;
    i = floor(_e15);
    let _e18 = p_7;
    f = fract(_e18);
    let _e21 = f;
    let _e22 = f;
    let _e26 = f;
    f = ((_e21 * _e22) * (vec2(3f) - (2f * _e26)));
    let _e31 = i;
    let _e32 = glt_hash(_e31);
    let _e33 = i;
    let _e38 = glt_hash((_e33 + vec2<f32>(1f, 0f)));
    let _e39 = f;
    let _e42 = i;
    let _e47 = glt_hash((_e42 + vec2<f32>(0f, 1f)));
    let _e48 = i;
    let _e53 = glt_hash((_e48 + vec2<f32>(1f, 1f)));
    let _e54 = f;
    let _e57 = f;
    return mix(mix(_e32, _e38, _e39.x), mix(_e47, _e53, _e54.x), _e57.y);
}

fn glt_isMine(c: vec2<f32>, grid: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;
    var grid_1: vec2<f32>;
    var inside: vec2<f32>;

    c_1 = c;
    grid_1 = grid;
    let _e19 = c_1;
    let _e21 = c_1;
    let _e22 = grid_1;
    inside = (step(vec2(0f), _e19) * step(_e21, (_e22 - vec2(1f))));
    let _e29 = c_1;
    let _e33 = glt_hash((_e29 + vec2(71.3f)));
    let _e35 = inside;
    let _e38 = inside;
    return ((step(_e33, glt_mines) * _e35.x) * _e38.y);
}

fn glt_floodTime(c_2: vec2<f32>, grid_2: vec2<f32>) -> f32 {
    var c_3: vec2<f32>;
    var grid_3: vec2<f32>;
    var t: f32 = 1f;
    var k: i32 = 0i;
    var fk: f32;
    var click: vec2<f32>;
    var d: vec2<f32>;
    var dist: f32;
    var n: f32;

    c_3 = c_2;
    grid_3 = grid_2;
    loop {
        let _e21 = k;
        if !((_e21 < 6i)) {
            break;
        }
        {
            let _e28 = k;
            fk = f32(_e28);
            let _e31 = fk;
            let _e34 = glt_hash(vec2<f32>(_e31, 3.1f));
            let _e35 = fk;
            let _e38 = glt_hash(vec2<f32>(_e35, 8.7f));
            let _e40 = grid_3;
            let _e44 = grid_3;
            click = floor((((vec2<f32>(_e34, _e38) * _e40) * 0.8f) + (_e44 * 0.1f)));
            let _e50 = c_3;
            let _e51 = click;
            d = abs((_e50 - _e51));
            let _e55 = d;
            let _e57 = d;
            let _e61 = d;
            let _e63 = d;
            let _e68 = grid_3;
            let _e70 = grid_3;
            dist = ((max(_e55.x, _e57.y) + (0.6f * min(_e61.x, _e63.y))) / max(_e68.x, _e70.y));
            let _e75 = c_3;
            let _e78 = grid_3;
            let _e82 = fk;
            let _e87 = glt_vnoise((((_e75 * 3.3f) / vec2(_e78.y)) + vec2((_e82 * 5f))));
            n = _e87;
            let _e89 = t;
            let _e91 = fk;
            let _e96 = dist;
            let _e100 = n;
            let _e102 = n;
            t = min(_e89, ((0.02f + (_e91 * 0.11f)) + ((0.75f * _e96) * (1f + ((2f * _e100) * _e102)))));
        }
        continuing {
            let _e25 = k;
            k = (_e25 + 1i);
        }
    }
    let _e108 = t;
    let _e111 = c_3;
    let _e115 = glt_hash((_e111 + vec2(5.1f)));
    return min(_e108, (0.64f + (0.12f * _e115)));
}

fn glt_mineTime(c_4: vec2<f32>, flood: f32) -> f32 {
    var c_5: vec2<f32>;
    var flood_1: f32;

    c_5 = c_4;
    flood_1 = flood;
    let _e17 = flood_1;
    let _e21 = c_5;
    let _e25 = glt_hash((_e21 + vec2(13.7f)));
    return mix(_e17, 0.94f, (0.35f + (0.6f * _e25)));
}

fn glt_digitBit(d_1: f32, q: vec2<f32>) -> f32 {
    var d_2: f32;
    var q_1: vec2<f32>;
    var code: f32 = 29850f;

    d_2 = d_1;
    q_1 = q;
    let _e17 = q_1;
    let _e21 = q_1;
    let _e26 = q_1;
    let _e31 = q_1;
    if ((((_e17.x < 0f) || (_e21.x > 2f)) || (_e26.y < 0f)) || (_e31.y > 4f)) {
        return 0f;
    }
    let _e39 = d_2;
    if (_e39 > 1.5f) {
        code = 29671f;
    }
    let _e43 = d_2;
    if (_e43 > 2.5f) {
        code = 31207f;
    }
    let _e47 = d_2;
    if (_e47 > 3.5f) {
        code = 18925f;
    }
    let _e51 = d_2;
    if (_e51 > 4.5f) {
        code = 31183f;
    }
    let _e55 = d_2;
    if (_e55 > 5.5f) {
        code = 31695f;
    }
    let _e59 = d_2;
    if (_e59 > 6.5f) {
        code = 18727f;
    }
    let _e63 = d_2;
    if (_e63 > 7.5f) {
        code = 31727f;
    }
    let _e67 = code;
    let _e68 = q_1;
    let _e72 = q_1;
    let _e77 = floor((_e67 / exp2(((_e68.y * 3f) + _e72.x))));
    return (_e77 - (floor((_e77 / 2f)) * 2f));
}

fn glt_digitMask(d_3: f32, q_2: vec2<f32>, e: vec2<f32>) -> f32 {
    var d_4: f32;
    var q_3: vec2<f32>;
    var e_1: vec2<f32>;
    var g: vec2<f32>;
    var i_1: vec2<f32>;
    var w: vec2<f32>;
    var r: vec2<f32>;

    d_4 = d_3;
    q_3 = q_2;
    e_1 = e;
    let _e19 = q_3;
    g = ((_e19 * vec2<f32>(3f, 5f)) - vec2(0.5f));
    let _e28 = g;
    i_1 = floor(_e28);
    let _e32 = e_1;
    let _e36 = e_1;
    let _e39 = g;
    let _e40 = i_1;
    w = smoothstep((vec2(0.5f) - _e32), (vec2(0.5f) + _e36), (_e39 - _e40));
    let _e44 = i_1;
    let _e47 = i_1;
    r = vec2<f32>(_e44.x, (4f - _e47.y));
    let _e52 = d_4;
    let _e53 = r;
    let _e54 = glt_digitBit(_e52, _e53);
    let _e55 = d_4;
    let _e56 = r;
    let _e61 = glt_digitBit(_e55, (_e56 + vec2<f32>(1f, 0f)));
    let _e62 = w;
    let _e65 = d_4;
    let _e66 = r;
    let _e71 = glt_digitBit(_e65, (_e66 - vec2<f32>(0f, 1f)));
    let _e72 = d_4;
    let _e73 = r;
    let _e79 = glt_digitBit(_e72, (_e73 + vec2<f32>(1f, -1f)));
    let _e80 = w;
    let _e83 = w;
    return mix(mix(_e54, _e61, _e62.x), mix(_e71, _e79, _e80.x), _e83.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var nr: f32 = 10f;
    var grid_4: vec2<f32>;
    var p_8: vec2<f32>;
    var c_6: vec2<f32>;
    var f_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var e_2: f32;
    var mine: f32;
    var ft: f32;
    var local: f32;
    var t0_: f32;
    var o: f32;
    var count: f32 = 0f;
    var closedMines: f32 = 0f;
    var j: i32 = -1i;
    var i_2: i32;
    var n_1: vec2<f32>;
    var tn: f32;
    var numbered: f32;
    var amp: f32;
    var bw: f32 = 0.11f;
    var lt: f32;
    var rb: f32;
    var band: f32;
    var lit: f32;
    var closed: vec3<f32>;
    var fin: f32;
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var edge: vec2<f32>;
    var line: f32;
    var opened: vec3<f32>;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var ink: vec4<f32>;
    var q_4: vec2<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e21 = nr;
    let _e22 = glt_ratio;
    let _e28 = nr;
    grid_4 = vec2<f32>(max(1f, floor(((_e21 * _e22) + 0.5f))), _e28);
    let _e31 = uv_1;
    let _e32 = grid_4;
    p_8 = (_e31 * _e32);
    let _e35 = p_8;
    c_6 = floor(_e35);
    let _e38 = p_8;
    f_1 = fract(_e38);
    let _e41 = uv_1;
    let _e42 = glt_getFromColor(_e41);
    a = _e42;
    let _e44 = uv_1;
    let _e45 = glt_getToColor(_e44);
    b = _e45;
    let _e48 = nr;
    e_2 = (0.0012f * _e48);
    let _e51 = c_6;
    let _e52 = grid_4;
    let _e53 = glt_isMine(_e51, _e52);
    mine = _e53;
    let _e55 = c_6;
    let _e56 = grid_4;
    let _e57 = glt_floodTime(_e55, _e56);
    ft = _e57;
    let _e59 = mine;
    if (_e59 > 0.5f) {
        let _e62 = c_6;
        let _e63 = ft;
        let _e64 = glt_mineTime(_e62, _e63);
        local = _e64;
    } else {
        let _e65 = ft;
        local = _e65;
    }
    let _e67 = local;
    t0_ = _e67;
    let _e69 = t0_;
    let _e70 = t0_;
    let _e72 = glt_progress;
    o = smoothstep(_e69, (_e70 + glt_OPEN), _e72);
    loop {
        let _e82 = j;
        if !((_e82 <= 1i)) {
            break;
        }
        i_2 = -1i;
        loop {
            let _e92 = i_2;
            if !((_e92 <= 1i)) {
                break;
            }
            {
                let _e99 = c_6;
                let _e100 = i_2;
                let _e102 = j;
                n_1 = (_e99 + vec2<f32>(f32(_e100), f32(_e102)));
                let _e107 = n_1;
                let _e108 = grid_4;
                let _e109 = glt_isMine(_e107, _e108);
                if (_e109 > 0.5f) {
                    {
                        let _e112 = n_1;
                        let _e113 = n_1;
                        let _e114 = grid_4;
                        let _e115 = glt_floodTime(_e113, _e114);
                        let _e116 = glt_mineTime(_e112, _e115);
                        tn = _e116;
                        let _e118 = count;
                        count = (_e118 + 1f);
                        let _e121 = closedMines;
                        let _e123 = tn;
                        let _e124 = tn;
                        let _e126 = glt_progress;
                        closedMines = (_e121 + (1f - smoothstep(_e123, (_e124 + glt_OPEN), _e126)));
                    }
                }
            }
            continuing {
                let _e96 = i_2;
                i_2 = (_e96 + 1i);
            }
        }
        continuing {
            let _e86 = j;
            j = (_e86 + 1i);
        }
    }
    let _e131 = mine;
    let _e134 = count;
    let _e137 = closedMines;
    let _e139 = count;
    numbered = ((((1f - _e131) * step(0.5f, _e134)) * _e137) / max(_e139, 1f));
    let _e146 = glt_progress;
    amp = smoothstep(0f, 0.08f, _e146);
    let _e151 = f_1;
    let _e154 = f_1;
    lt = min(_e151.x, (1f - _e154.y));
    let _e160 = f_1;
    let _e163 = f_1;
    rb = min((1f - _e160.x), _e163.y);
    let _e168 = bw;
    let _e169 = e_2;
    let _e171 = bw;
    let _e172 = e_2;
    let _e174 = lt;
    let _e175 = rb;
    band = (1f - smoothstep((_e168 - _e169), (_e171 + _e172), min(_e174, _e175)));
    let _e180 = e_2;
    let _e182 = e_2;
    let _e183 = rb;
    let _e184 = lt;
    lit = smoothstep(-(_e180), _e182, (_e183 - _e184));
    let _e188 = a;
    let _e201 = band;
    let _e203 = lit;
    let _e205 = amp;
    closed = mix(_e188.xyz, vec3<f32>(1f, 1f, 1f), vec3((((0.55f * _e201) * _e203) * _e205)));
    let _e210 = closed;
    let _e222 = band;
    let _e225 = lit;
    let _e228 = amp;
    closed = mix(_e210, vec3<f32>(0.36f, 0.38f, 0.42f), vec3((((0.6f * _e222) * (1f - _e225)) * _e228)));
    let _e235 = glt_progress;
    fin = (1f - smoothstep(0.7f, 1f, _e235));
    let _e241 = f_1;
    let _e243 = c_6;
    lo = mix(vec2(1f), _e241, step(vec2(1f), _e243));
    let _e251 = f_1;
    let _e254 = c_6;
    let _e255 = grid_4;
    hi = mix(vec2(1f), (vec2(1f) - _e251), step(_e254, (_e255 - vec2(2f))));
    let _e262 = lo;
    let _e263 = hi;
    edge = min(_e262, _e263);
    let _e269 = e_2;
    let _e271 = edge;
    let _e273 = edge;
    line = (1f - smoothstep(0f, (2f * _e269), min(_e271.x, _e273.y)));
    let _e279 = b;
    let _e294 = line;
    let _e296 = fin;
    opened = mix(_e279.xyz, vec3<f32>(0.36f, 0.38f, 0.42f), vec3(((0.36f * _e294) * _e296)));
    let _e301 = opened;
    let _e313 = numbered;
    opened = mix(_e301, vec3<f32>(0.8f, 0.8f, 0.8f), vec3((0.7f * _e313)));
    let _e317 = count;
    if (_e317 < 1.5f) {
        local_2 = glt_one;
    } else {
        let _e320 = count;
        if (_e320 < 2.5f) {
            local_1 = glt_two;
        } else {
            local_1 = glt_three;
        }
        let _e324 = local_1;
        local_2 = _e324;
    }
    let _e326 = local_2;
    ink = _e326;
    let _e328 = f_1;
    q_4 = ((_e328 - vec2<f32>(0.24f, 0.17f)) / vec2<f32>(0.52f, 0.66f));
    let _e338 = opened;
    let _e339 = ink;
    let _e341 = ink;
    let _e343 = numbered;
    let _e345 = count;
    let _e346 = q_4;
    let _e347 = e_2;
    let _e352 = glt_digitMask(_e345, _e346, (_e347 * vec2<f32>(5.8f, 7.6f)));
    opened = mix(_e338, _e339.xyz, vec3(((_e341.w * _e343) * _e352)));
    let _e356 = closed;
    let _e357 = opened;
    let _e358 = o;
    col = mix(_e356, _e357, vec3(_e358));
    let _e362 = col;
    let _e376 = mine;
    let _e378 = o;
    let _e381 = o;
    col = mix(_e362, vec3<f32>(0.95f, 0.15f, 0.1f), vec3((((2.8f * _e376) * _e378) * (1f - _e381))));
    let _e386 = col;
    let _e387 = a;
    let _e389 = b;
    let _e391 = o;
    return vec4<f32>(_e386.x, _e386.y, _e386.z, mix(_e387.w, _e389.w, _e391));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
