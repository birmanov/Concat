// SPDX-License-Identifier: MIT
// EmptySlot from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_groove: f32 = 0.012f;

const glt_tray: vec4<f32> = vec4<f32>(0.12f, 0.12f, 0.12f, 1f);

const glt_GRID: vec2<f32> = vec2<f32>(4f, 3f);

const glt_STEPS: f32 = 13f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pathCell(k: f32) -> f32 {
    var k_1: f32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var v: vec4<f32>;
    var i: f32;
    var local_2: f32;
    var local_3: f32;
    var local_4: f32;

    k_1 = k;
    let _e9 = k_1;
    if (_e9 < 4f) {
        local_1 = vec4<f32>(5f, 1f, 0f, 4f);
    } else {
        let _e17 = k_1;
        if (_e17 < 8f) {
            local = vec4<f32>(8f, 9f, 10f, 6f);
        } else {
            local = vec4<f32>(2f, 3f, 7f, 11f);
        }
        let _e31 = local;
        local_1 = _e31;
    }
    let _e33 = local_1;
    v = _e33;
    let _e35 = k_1;
    i = (_e35 - (floor((_e35 / 4f)) * 4f));
    let _e42 = i;
    if (_e42 < 0.5f) {
        let _e45 = v;
        local_4 = _e45.x;
    } else {
        let _e47 = i;
        if (_e47 < 1.5f) {
            let _e50 = v;
            local_3 = _e50.y;
        } else {
            let _e52 = i;
            if (_e52 < 2.5f) {
                let _e55 = v;
                local_2 = _e55.z;
            } else {
                let _e57 = v;
                local_2 = _e57.w;
            }
            let _e60 = local_2;
            local_3 = _e60;
        }
        let _e62 = local_3;
        local_4 = _e62;
    }
    let _e64 = local_4;
    return _e64;
}

fn glt_cellPos(id: f32) -> vec2<f32> {
    var id_1: f32;

    id_1 = id;
    let _e9 = id_1;
    let _e17 = id_1;
    return vec2<f32>((_e9 - (floor((_e9 / 4f)) * 4f)), floor((_e17 / 4f)));
}

fn glt_pathIndex(id_2: f32) -> f32 {
    var id_3: f32;
    var r: f32 = 0f;
    var k_2: i32 = 0i;

    id_3 = id_2;
    loop {
        let _e13 = k_2;
        if !((_e13 < 12i)) {
            break;
        }
        {
            let _e20 = k_2;
            let _e22 = glt_pathCell(f32(_e20));
            let _e23 = id_3;
            if (abs((_e22 - _e23)) < 0.5f) {
                let _e28 = k_2;
                r = f32(_e28);
            }
        }
        continuing {
            let _e17 = k_2;
            k_2 = (_e17 + 1i);
        }
    }
    let _e30 = r;
    return _e30;
}

fn glt_frameUv(g: vec2<f32>) -> vec2<f32> {
    var g_1: vec2<f32>;
    var p_4: vec2<f32>;
    var local_5: vec2<f32>;

    g_1 = g;
    let _e9 = g_1;
    p_4 = (_e9 / glt_GRID);
    let _e12 = glt_ratio;
    if (_e12 < 1f) {
        let _e15 = p_4;
        local_5 = _e15.yx;
    } else {
        let _e17 = p_4;
        local_5 = _e17;
    }
    let _e19 = local_5;
    return _e19;
}

fn glt_emptySlot(q: vec2<f32>, cellSize: vec2<f32>) -> vec4<f32> {
    var q_1: vec2<f32>;
    var cellSize_1: vec2<f32>;
    var d: vec2<f32>;
    var shade: f32;

    q_1 = q;
    cellSize_1 = cellSize;
    let _e11 = q_1;
    let _e13 = q_1;
    let _e17 = cellSize_1;
    d = (min(_e11, (vec2(1f) - _e13)) * _e17);
    let _e22 = d;
    let _e24 = d;
    shade = smoothstep(0f, 0.05f, min(_e22.x, _e24.y));
    let _e37 = shade;
    let _e39 = (vec3<f32>(0.12f, 0.12f, 0.12f) * mix(0.42f, 1f, _e37));
    return vec4<f32>(_e39.x, _e39.y, _e39.z, 1f);
}

fn glt_tile(c: vec4<f32>, q_2: vec2<f32>, cellSize_2: vec2<f32>, g_2: f32, lit: f32) -> vec4<f32> {
    var c_1: vec4<f32>;
    var q_3: vec2<f32>;
    var cellSize_3: vec2<f32>;
    var g_3: f32;
    var lit_1: f32;
    var d_1: vec2<f32>;
    var e: f32;
    var env: f32;
    var a: f32;

    c_1 = c;
    q_3 = q_2;
    cellSize_3 = cellSize_2;
    g_3 = g_2;
    lit_1 = lit;
    let _e17 = q_3;
    let _e19 = q_3;
    let _e23 = cellSize_3;
    d_1 = (min(_e17, (vec2(1f) - _e19)) * _e23);
    let _e26 = d_1;
    let _e28 = d_1;
    e = min(_e26.x, _e28.y);
    let _e32 = g_3;
    env = clamp((_e32 / 0.012f), 0f, 1f);
    let _e40 = e;
    let _e41 = g_3;
    let _e52 = env;
    a = mix(1f, clamp((((_e40 - (_e41 * 0.5f)) / 0.003f) + 0.5f), 0f, 1f), _e52);
    let _e55 = c_1;
    let _e57 = c_1;
    let _e59 = lit_1;
    let _e62 = env;
    let _e65 = g_3;
    let _e68 = g_3;
    let _e73 = e;
    let _e79 = (_e57.xyz * (_e59 * (1f - ((0.25f * _e62) * (1f - smoothstep((_e65 * 0.5f), ((_e68 * 0.5f) + 0.012f), _e73))))));
    c_1.x = _e79.x;
    c_1.y = _e79.y;
    c_1.z = _e79.z;
    let _e104 = c_1;
    let _e105 = a;
    return mix(vec4<f32>(0.050399996f, 0.050399996f, 0.050399996f, 1f), _e104, vec4(_e105));
}

fn glt_inside(q_4: vec2<f32>) -> bool {
    var q_5: vec2<f32>;

    q_5 = q_4;
    let _e9 = q_5;
    let _e14 = q_5;
    return (all((_e9 >= vec2(0f))) && all((_e14 <= vec2(1f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_6: vec2<f32>;
    var st: vec2<f32>;
    var cellSize_4: vec2<f32>;
    var g_4: f32;
    var T: f32;
    var s: f32;
    var f: f32;
    var cell: vec2<f32>;
    var q_6: vec2<f32>;
    var j: f32;
    var col: vec4<f32>;
    var c0_: vec2<f32>;
    var k_3: f32;
    var lq: vec2<f32>;
    var src: vec2<f32>;
    var dst: vec2<f32>;
    var x: f32;
    var lq_1: vec2<f32>;
    var ax: vec2<f32>;
    var cs: f32;
    var along: f32;
    var u: f32;
    var local_7: f32;
    var tq: vec2<f32>;
    var local_8: vec4<f32>;
    var c_2: vec4<f32>;
    var cl: vec2<f32>;
    var k_4: f32;
    var lq_2: vec2<f32>;

    uv_1 = uv;
    let _e9 = glt_ratio;
    if (_e9 < 1f) {
        let _e12 = uv_1;
        local_6 = _e12.yx;
    } else {
        let _e14 = uv_1;
        local_6 = _e14;
    }
    let _e16 = local_6;
    st = _e16;
    let _e18 = glt_ratio;
    let _e20 = glt_ratio;
    cellSize_4 = (vec2<f32>(max(_e18, (1f / _e20)), 1f) / glt_GRID);
    let _e29 = glt_progress;
    let _e35 = glt_progress;
    g_4 = ((glt_groove * smoothstep(0f, 0.04f, _e29)) * (1f - smoothstep(0.96f, 1f, _e35)));
    let _e40 = glt_progress;
    T = (_e40 * glt_STEPS);
    let _e43 = T;
    s = floor(_e43);
    let _e48 = T;
    let _e49 = s;
    f = smoothstep(0.08f, 0.92f, (_e48 - _e49));
    let _e53 = st;
    cell = min(floor((_e53 * glt_GRID)), vec2<f32>(3f, 2f));
    let _e68 = st;
    let _e70 = cell;
    q_6 = ((_e68 * glt_GRID) - _e70);
    let _e73 = cell;
    let _e79 = cell;
    let _e82 = glt_pathIndex(((_e73.y * 4f) + _e79.x));
    j = _e82;
    let _e85 = j;
    let _e86 = s;
    if (_e85 > _e86) {
        let _e88 = uv_1;
        let _e89 = glt_getFromColor(_e88);
        let _e90 = q_6;
        let _e91 = cellSize_4;
        let _e92 = g_4;
        let _e94 = glt_tile(_e89, _e90, _e91, _e92, 1f);
        col = _e94;
    } else {
        let _e95 = j;
        let _e98 = s;
        if ((_e95 + 1f) < _e98) {
            let _e100 = uv_1;
            let _e101 = glt_getToColor(_e100);
            let _e102 = q_6;
            let _e103 = cellSize_4;
            let _e104 = g_4;
            let _e106 = glt_tile(_e101, _e102, _e103, _e104, 1f);
            col = _e106;
        } else {
            let _e107 = q_6;
            let _e108 = cellSize_4;
            let _e109 = glt_emptySlot(_e107, _e108);
            col = _e109;
        }
    }
    let _e110 = s;
    if (_e110 < 0.5f) {
        {
            let _e114 = glt_pathCell(0f);
            let _e115 = glt_cellPos(_e114);
            c0_ = _e115;
            let _e118 = f;
            k_3 = (1f - _e118);
            let _e121 = st;
            let _e123 = c0_;
            let _e128 = k_3;
            lq = (((((_e121 * glt_GRID) - _e123) - vec2(0.5f)) / vec2(max(_e128, 0.0001f))) + vec2(0.5f));
            let _e137 = lq;
            let _e138 = glt_inside(_e137);
            if _e138 {
                let _e139 = c0_;
                let _e140 = lq;
                let _e142 = glt_frameUv((_e139 + _e140));
                let _e143 = glt_getFromColor(_e142);
                let _e144 = lq;
                let _e145 = cellSize_4;
                let _e146 = k_3;
                let _e148 = g_4;
                let _e151 = f;
                let _e154 = glt_tile(_e143, _e144, (_e145 * _e146), _e148, (1f + (0.3f * _e151)));
                col = _e154;
            }
        }
    } else {
        let _e155 = s;
        if (_e155 < 11.5f) {
            {
                let _e158 = s;
                let _e159 = glt_pathCell(_e158);
                let _e160 = glt_cellPos(_e159);
                src = _e160;
                let _e162 = s;
                let _e165 = glt_pathCell((_e162 - 1f));
                let _e166 = glt_cellPos(_e165);
                dst = _e166;
                let _e168 = T;
                let _e169 = s;
                x = (_e168 - _e169);
                let _e172 = st;
                let _e174 = src;
                let _e175 = dst;
                let _e178 = x;
                lq_1 = ((_e172 * glt_GRID) - mix(_e174, _e175, vec2(smoothstep(0f, 0.6f, _e178))));
                let _e184 = lq_1;
                let _e185 = glt_inside(_e184);
                if _e185 {
                    {
                        let _e186 = dst;
                        let _e187 = src;
                        ax = abs((_e186 - _e187));
                        let _e194 = x;
                        cs = cos((3.1415927f * smoothstep(0.45f, 1f, _e194)));
                        let _e199 = lq_1;
                        let _e203 = ax;
                        along = dot((_e199 - vec2(0.5f)), _e203);
                        let _e206 = along;
                        let _e207 = cs;
                        u = (_e206 / max(abs(_e207), 0.0001f));
                        let _e213 = u;
                        if (abs(_e213) <= 0.5f) {
                            {
                                let _e217 = lq_1;
                                let _e218 = ax;
                                let _e219 = cs;
                                if (_e219 > 0f) {
                                    let _e222 = u;
                                    local_7 = _e222;
                                } else {
                                    let _e223 = u;
                                    local_7 = -(_e223);
                                }
                                let _e226 = local_7;
                                let _e227 = along;
                                tq = (_e217 + (_e218 * (_e226 - _e227)));
                                let _e232 = cs;
                                if (_e232 > 0f) {
                                    let _e235 = src;
                                    let _e236 = tq;
                                    let _e238 = glt_frameUv((_e235 + _e236));
                                    let _e239 = glt_getFromColor(_e238);
                                    local_8 = _e239;
                                } else {
                                    let _e240 = dst;
                                    let _e241 = tq;
                                    let _e243 = glt_frameUv((_e240 + _e241));
                                    let _e244 = glt_getToColor(_e243);
                                    local_8 = _e244;
                                }
                                let _e246 = local_8;
                                c_2 = _e246;
                                let _e248 = c_2;
                                let _e249 = tq;
                                let _e250 = cellSize_4;
                                let _e251 = g_4;
                                let _e254 = cs;
                                let _e258 = glt_tile(_e248, _e249, _e250, _e251, (0.55f + (0.45f * abs(_e254))));
                                col = _e258;
                            }
                        }
                    }
                }
            }
        } else {
            let _e259 = s;
            if (_e259 < 12.5f) {
                {
                    let _e263 = glt_pathCell(11f);
                    let _e264 = glt_cellPos(_e263);
                    cl = _e264;
                    let _e268 = f;
                    k_4 = mix(1.25f, 1f, _e268);
                    let _e271 = st;
                    let _e273 = cl;
                    let _e278 = k_4;
                    lq_2 = (((((_e271 * glt_GRID) - _e273) - vec2(0.5f)) / vec2(_e278)) + vec2(0.5f));
                    let _e285 = lq_2;
                    let _e286 = glt_inside(_e285);
                    if _e286 {
                        let _e287 = col;
                        let _e288 = cl;
                        let _e289 = lq_2;
                        let _e291 = glt_frameUv((_e288 + _e289));
                        let _e292 = glt_getToColor(_e291);
                        let _e293 = lq_2;
                        let _e294 = cellSize_4;
                        let _e295 = k_4;
                        let _e297 = g_4;
                        let _e299 = glt_tile(_e292, _e293, (_e294 * _e295), _e297, 1f);
                        let _e300 = f;
                        col = mix(_e287, _e299, vec4(_e300));
                    }
                }
            }
        }
    }
    let _e303 = col;
    return _e303;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
