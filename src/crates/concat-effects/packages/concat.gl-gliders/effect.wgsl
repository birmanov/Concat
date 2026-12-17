// SPDX-License-Identifier: MIT
// Gliders from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_glow: f32 = 0.85f;

const glt_cellColor: vec4<f32> = vec4<f32>(1f, 0.95f, 0.7f, 1f);

const glt_ROWS: f32 = 12f;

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

    n_1 = n;
    let _e8 = n_1;
    n_1 = fract((_e8 * 0.1031f));
    let _e12 = n_1;
    let _e13 = n_1;
    n_1 = (_e12 * (_e13 + 33.33f));
    let _e17 = n_1;
    let _e18 = n_1;
    let _e19 = n_1;
    n_1 = (_e17 * (_e18 + _e19));
    let _e22 = n_1;
    return fract(_e22);
}

fn glt_alive(rel: vec2<f32>, phase: f32) -> f32 {
    var rel_1: vec2<f32>;
    var phase_1: f32;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var m: f32;
    var local_3: f32;
    var local_4: f32;
    var local_5: f32;
    var row: f32;
    var local_6: f32;
    var local_7: f32;
    var local_8: f32;
    var bit: f32;

    rel_1 = rel;
    phase_1 = phase;
    let _e10 = rel_1;
    let _e14 = rel_1;
    let _e19 = rel_1;
    let _e24 = rel_1;
    if ((((_e10.x < 0f) || (_e14.y < 0f)) || (_e19.x > 3f)) || (_e24.y > 3f)) {
        return 0f;
    }
    let _e30 = phase_1;
    if (_e30 < 0.5f) {
        local_2 = 1858f;
    } else {
        let _e34 = phase_1;
        if (_e34 < 1.5f) {
            local_1 = 9808f;
        } else {
            let _e38 = phase_1;
            if (_e38 < 2.5f) {
                local = 25920f;
            } else {
                local = 27680f;
            }
            let _e44 = local;
            local_1 = _e44;
        }
        let _e46 = local_1;
        local_2 = _e46;
    }
    let _e48 = local_2;
    m = _e48;
    let _e50 = rel_1;
    if (_e50.y < 0.5f) {
        local_5 = 1f;
    } else {
        let _e55 = rel_1;
        if (_e55.y < 1.5f) {
            local_4 = 16f;
        } else {
            let _e60 = rel_1;
            if (_e60.y < 2.5f) {
                local_3 = 256f;
            } else {
                local_3 = 4096f;
            }
            let _e67 = local_3;
            local_4 = _e67;
        }
        let _e69 = local_4;
        local_5 = _e69;
    }
    let _e71 = local_5;
    row = _e71;
    let _e73 = rel_1;
    if (_e73.x < 0.5f) {
        local_8 = 1f;
    } else {
        let _e78 = rel_1;
        if (_e78.x < 1.5f) {
            local_7 = 2f;
        } else {
            let _e83 = rel_1;
            if (_e83.x < 2.5f) {
                local_6 = 4f;
            } else {
                local_6 = 8f;
            }
            let _e90 = local_6;
            local_7 = _e90;
        }
        let _e92 = local_7;
        local_8 = _e92;
    }
    let _e94 = local_8;
    bit = _e94;
    let _e96 = m;
    let _e97 = row;
    let _e98 = bit;
    let _e101 = floor((_e96 / (_e97 * _e98)));
    return (_e101 - (floor((_e101 / 2f)) * 2f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var cols: f32;
    var cell: vec2<f32>;
    var f: vec2<f32>;
    var lane: f32;
    var local_9: f32;
    var m_1: f32;
    var b0_: vec2<f32>;
    var start: f32;
    var gens: f32;
    var gen: f32;
    var born: f32 = 10000f;
    var j: i32 = 0i;
    var k: f32;
    var p_4: i32;
    var g: f32;
    var gc: f32;
    var kc: f32;
    var local_10: f32;
    var live: f32;
    var env: f32;
    var local_11: vec4<f32>;
    var col: vec4<f32>;
    var age: f32;
    var e: vec2<f32>;
    var edge: f32;
    var inner: vec2<f32>;
    var sq: f32;

    uv_1 = uv;
    let _e8 = glt_ratio;
    cols = floor(((glt_ROWS * _e8) + 0.5f));
    let _e14 = uv_1;
    let _e16 = cols;
    let _e19 = cols;
    let _e26 = uv_1;
    cell = vec2<f32>(min(floor((_e14.x * _e16)), (_e19 - 1f)), (11f - min(floor((_e26.y * glt_ROWS)), 11f)));
    let _e37 = uv_1;
    let _e38 = cols;
    f = fract((_e37 * vec2<f32>(_e38, glt_ROWS)));
    let _e44 = cell;
    let _e46 = cell;
    lane = (4f * floor((((_e44.x - _e46.y) + 2f) / 4f)));
    let _e56 = lane;
    if (_e56 >= 0f) {
        local_9 = -4f;
    } else {
        let _e61 = lane;
        local_9 = (-(_e61) - 4f);
    }
    let _e66 = local_9;
    m_1 = _e66;
    let _e68 = lane;
    let _e69 = m_1;
    let _e71 = m_1;
    b0_ = vec2<f32>((_e68 + _e69), _e71);
    let _e75 = lane;
    let _e78 = glt_hash((_e75 + 11f));
    start = (0.17f * _e78);
    let _e82 = cols;
    gens = ((4f * min(_e82, glt_ROWS)) + 22f);
    let _e89 = glt_progress;
    let _e90 = start;
    let _e93 = start;
    let _e96 = gens;
    gen = (3f + (((_e89 - _e90) / (0.95f - _e93)) * (_e96 - 3f)));
    loop {
        let _e106 = j;
        if !((_e106 < 4i)) {
            break;
        }
        {
            let _e113 = cell;
            let _e115 = b0_;
            let _e120 = j;
            k = (((_e113.y - _e115.y) - 3f) + f32(_e120));
            p_4 = 0i;
            loop {
                let _e126 = p_4;
                if !((_e126 < 4i)) {
                    break;
                }
                {
                    let _e134 = k;
                    let _e136 = p_4;
                    g = ((4f * _e134) + f32(_e136));
                    let _e140 = k;
                    let _e143 = cell;
                    let _e144 = b0_;
                    let _e146 = k;
                    let _e149 = p_4;
                    let _e151 = glt_alive(((_e143 - _e144) - vec2(_e146)), f32(_e149));
                    if ((_e140 >= 0f) && (_e151 > 0.5f)) {
                        let _e155 = born;
                        let _e156 = g;
                        born = min(_e155, _e156);
                    }
                }
                continuing {
                    let _e130 = p_4;
                    p_4 = (_e130 + 1i);
                }
            }
        }
        continuing {
            let _e110 = j;
            j = (_e110 + 1i);
        }
    }
    let _e158 = gen;
    gc = floor(_e158);
    let _e161 = gc;
    kc = floor((_e161 / 4f));
    let _e166 = gen;
    if (_e166 >= 0f) {
        let _e169 = cell;
        let _e170 = b0_;
        let _e172 = kc;
        let _e175 = gc;
        let _e177 = kc;
        let _e180 = glt_alive(((_e169 - _e170) - vec2(_e172)), (_e175 - (4f * _e177)));
        local_10 = _e180;
    } else {
        local_10 = 0f;
    }
    let _e183 = local_10;
    live = _e183;
    let _e187 = glt_progress;
    let _e192 = glt_progress;
    env = (smoothstep(0f, 0.04f, _e187) * (1f - smoothstep(0.94f, 1f, _e192)));
    let _e197 = born;
    let _e198 = gen;
    if (_e197 <= _e198) {
        let _e200 = uv_1;
        let _e201 = glt_getToColor(_e200);
        local_11 = _e201;
    } else {
        let _e202 = uv_1;
        let _e203 = glt_getFromColor(_e202);
        local_11 = _e203;
    }
    let _e205 = local_11;
    col = _e205;
    let _e207 = gen;
    let _e208 = born;
    age = clamp(((_e207 - _e208) / 12f), 0f, 1f);
    let _e216 = col;
    let _e218 = col;
    let _e223 = age;
    let _e226 = born;
    let _e227 = gen;
    let _e230 = env;
    let _e233 = (_e218.xyz * (1f + (((0.35f * (1f - _e223)) * step(_e226, _e227)) * _e230)));
    col.x = _e233.x;
    col.y = _e233.y;
    col.z = _e233.z;
    let _e240 = f;
    let _e242 = f;
    let _e246 = glt_ratio;
    let _e247 = cols;
    e = ((min(_e240, (vec2(1f) - _e242)) * vec2<f32>((_e246 / _e247), 0.083333336f)) * 1080f);
    let _e258 = e;
    let _e260 = e;
    edge = clamp((1.2f - min(_e258.x, _e260.y)), 0f, 1f);
    let _e268 = col;
    let _e270 = col;
    let _e274 = env;
    let _e276 = edge;
    let _e279 = (_e270.xyz * (1f - ((0.25f * _e274) * _e276)));
    col.x = _e279.x;
    col.y = _e279.y;
    col.z = _e279.z;
    let _e286 = f;
    let _e291 = glt_ratio;
    let _e292 = cols;
    inner = ((abs((_e286 - vec2(0.5f))) * vec2<f32>((_e291 / _e292), 0.083333336f)) * 1080f);
    let _e309 = inner;
    let _e311 = inner;
    sq = clamp((38.7f - max(_e309.x, _e311.y)), 0f, 1f);
    let _e319 = col;
    let _e321 = col;
    let _e329 = col;
    let _e336 = live;
    let _e338 = sq;
    let _e341 = mix(_e321.xyz, mix(vec3<f32>(1f, 0.95f, 0.7f), (_e329.xyz * 1.8f), vec3(0.25f)), vec3(((glt_glow * _e336) * _e338)));
    col.x = _e341.x;
    col.y = _e341.y;
    col.z = _e341.z;
    let _e348 = col;
    return _e348;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
