// SPDX-License-Identifier: MIT
// ComicPanels from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gutter: f32 = 0.03f;

const glt_gutterColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_borderColor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_seed: f32 = 0f;

const glt_PI: f32 = 3.1415927f;

const glt_INK: f32 = 0.005f;

const glt_EDGE: f32 = 0.0012f;

const glt_PUNCH: f32 = 0.3f;

const glt_START: f32 = 0.05f;

const glt_END: f32 = 0.97f;

const glt_SPIKES: f32 = 11f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e16 = v_1;
    v3_ = fract((vec3<f32>(_e16.xyx) * 0.1031f));
    let _e23 = v3_;
    let _e24 = v3_;
    let _e25 = v3_;
    v3_ = (_e23 + vec3(dot(_e24, (_e25.yzx + vec3(33.33f)))));
    let _e33 = v3_;
    let _e35 = v3_;
    let _e38 = v3_;
    return fract(((_e33.x + _e35.y) * _e38.z));
}

fn glt_cols(r: f32) -> f32 {
    var r_1: f32;
    var h: f32;
    var local: f32;
    var local_1: f32;
    var n: f32;

    r_1 = r;
    let _e16 = r_1;
    let _e27 = glt_hash(vec2<f32>(((_e16 * 7f) + 3f), 11f));
    h = _e27;
    let _e29 = h;
    if (_e29 < 0.15f) {
        local_1 = 1f;
    } else {
        let _e33 = h;
        if (_e33 < 0.6f) {
            local = 2f;
        } else {
            local = 3f;
        }
        let _e39 = local;
        local_1 = _e39;
    }
    let _e41 = local_1;
    n = _e41;
    let _e43 = r_1;
    if (_e43 == 1f) {
        let _e46 = n;
        n = max(_e46, 2f);
    }
    let _e49 = glt_ratio;
    if (_e49 < 0.8f) {
        let _e52 = n;
        n = min(_e52, 2f);
    }
    let _e55 = n;
    return _e55;
}

fn glt_rowDist(k: f32, p_4: vec2<f32>) -> f32 {
    var k_1: f32;
    var p_5: vec2<f32>;
    var y: f32;
    var s: f32;

    k_1 = k;
    p_5 = p_4;
    let _e18 = k_1;
    if (_e18 < 0.5f) {
        let _e21 = p_5;
        return _e21.y;
    }
    let _e23 = k_1;
    if (_e23 > 2.5f) {
        let _e26 = p_5;
        return (_e26.y - 1f);
    }
    let _e30 = k_1;
    let _e31 = k_1;
    let _e40 = glt_hash(vec2<f32>(((_e31 * 5f) + 1f), 0f));
    y = ((_e30 + ((_e40 - 0.5f) * 0.35f)) / 3f);
    let _e49 = k_1;
    let _e60 = glt_hash(vec2<f32>(((_e49 * 9f) + 4f), 5f));
    s = ((_e60 - 0.5f) * 0.24f);
    let _e66 = p_5;
    let _e68 = y;
    let _e70 = s;
    let _e71 = p_5;
    let _e73 = glt_ratio;
    let _e80 = s;
    let _e81 = s;
    let _e83 = glt_ratio;
    let _e84 = glt_ratio;
    return (((_e66.y - _e68) - (_e70 * ((_e71.x / _e73) - 0.5f))) / sqrt((1f + ((_e80 * _e81) / (_e83 * _e84)))));
}

fn glt_colDist(r_2: f32, j: f32, n_1: f32, p_6: vec2<f32>) -> f32 {
    var r_3: f32;
    var j_1: f32;
    var n_2: f32;
    var p_7: vec2<f32>;
    var x: f32;
    var s_1: f32;

    r_3 = r_2;
    j_1 = j;
    n_2 = n_1;
    p_7 = p_6;
    let _e22 = j_1;
    if (_e22 < 0.5f) {
        let _e25 = p_7;
        return _e25.x;
    }
    let _e27 = j_1;
    let _e28 = n_2;
    if (_e27 > (_e28 - 0.5f)) {
        let _e32 = p_7;
        let _e34 = glt_ratio;
        return (_e32.x - _e34);
    }
    let _e36 = j_1;
    let _e37 = r_3;
    let _e40 = j_1;
    let _e50 = glt_hash(vec2<f32>(((_e37 * 3f) + (_e40 * 13f)), 2f));
    let _e56 = n_2;
    x = ((_e36 + ((_e50 - 0.5f) * 0.45f)) / _e56);
    let _e59 = r_3;
    let _e62 = j_1;
    let _e72 = glt_hash(vec2<f32>(((_e59 * 11f) + (_e62 * 5f)), 7f));
    s_1 = ((_e72 - 0.5f) * 0.5f);
    let _e78 = p_7;
    let _e80 = glt_ratio;
    let _e81 = x;
    let _e82 = s_1;
    let _e83 = p_7;
    let _e92 = glt_ratio;
    let _e93 = glt_ratio;
    let _e95 = s_1;
    let _e97 = s_1;
    return ((_e78.x - (_e80 * (_e81 + (_e82 * (_e83.y - 0.5f))))) / sqrt((1f + (((_e92 * _e93) * _e95) * _e97))));
}

fn glt_panelDist(r_4: f32, c: f32, n_3: f32, p_8: vec2<f32>) -> f32 {
    var r_5: f32;
    var c_1: f32;
    var n_4: f32;
    var p_9: vec2<f32>;

    r_5 = r_4;
    c_1 = c;
    n_4 = n_3;
    p_9 = p_8;
    let _e22 = r_5;
    let _e23 = p_9;
    let _e24 = glt_rowDist(_e22, _e23);
    let _e25 = r_5;
    let _e28 = p_9;
    let _e29 = glt_rowDist((_e25 + 1f), _e28);
    let _e32 = r_5;
    let _e33 = c_1;
    let _e34 = n_4;
    let _e35 = p_9;
    let _e36 = glt_colDist(_e32, _e33, _e34, _e35);
    let _e37 = r_5;
    let _e38 = c_1;
    let _e41 = n_4;
    let _e42 = p_9;
    let _e43 = glt_colDist(_e37, (_e38 + 1f), _e41, _e42);
    return min(min(_e24, -(_e29)), min(_e36, -(_e43)));
}

fn glt_panelCenter(r_6: f32, c_2: f32, n_5: f32) -> vec2<f32> {
    var r_7: f32;
    var c_3: f32;
    var n_6: f32;
    var y0_: f32;
    var y1_: f32;
    var y_1: f32;
    var x0_: f32;
    var x1_: f32;

    r_7 = r_6;
    c_3 = c_2;
    n_6 = n_5;
    let _e20 = r_7;
    let _e22 = glt_ratio;
    let _e26 = glt_rowDist(_e20, vec2<f32>((0.5f * _e22), 0f));
    let _e27 = r_7;
    let _e31 = glt_ratio;
    let _e35 = glt_rowDist((_e27 + 1f), vec2<f32>((0.5f * _e31), 0f));
    y0_ = (_e26 + _e35);
    let _e38 = r_7;
    let _e40 = glt_ratio;
    let _e44 = glt_rowDist(_e38, vec2<f32>((0.5f * _e40), 1f));
    let _e45 = r_7;
    let _e49 = glt_ratio;
    let _e53 = glt_rowDist((_e45 + 1f), vec2<f32>((0.5f * _e49), 1f));
    y1_ = (_e44 + _e53);
    let _e56 = y0_;
    let _e57 = y0_;
    let _e58 = y1_;
    y_1 = (_e56 / (_e57 - _e58));
    let _e62 = r_7;
    let _e63 = c_3;
    let _e64 = n_6;
    let _e66 = y_1;
    let _e68 = glt_colDist(_e62, _e63, _e64, vec2<f32>(0f, _e66));
    let _e69 = r_7;
    let _e70 = c_3;
    let _e73 = n_6;
    let _e75 = y_1;
    let _e77 = glt_colDist(_e69, (_e70 + 1f), _e73, vec2<f32>(0f, _e75));
    x0_ = (_e68 + _e77);
    let _e80 = r_7;
    let _e81 = c_3;
    let _e82 = n_6;
    let _e84 = y_1;
    let _e86 = glt_colDist(_e80, _e81, _e82, vec2<f32>(1f, _e84));
    let _e87 = r_7;
    let _e88 = c_3;
    let _e91 = n_6;
    let _e93 = y_1;
    let _e95 = glt_colDist(_e87, (_e88 + 1f), _e91, vec2<f32>(1f, _e93));
    x1_ = (_e86 + _e95);
    let _e98 = x0_;
    let _e99 = x0_;
    let _e100 = x1_;
    let _e103 = y_1;
    return vec2<f32>((_e98 / (_e99 - _e100)), _e103);
}

fn glt_panelTime(k_2: f32, total: f32) -> f32 {
    var k_3: f32;
    var total_1: f32;
    var t0_: f32;

    k_3 = k_2;
    total_1 = total;
    let _e23 = k_3;
    let _e25 = total_1;
    t0_ = (glt_START + ((0.62f * _e23) / max((_e25 - 1f), 1f)));
    let _e33 = glt_progress;
    let _e34 = t0_;
    return clamp(((_e33 - _e34) / glt_PUNCH), 0f, 1f);
}

fn glt_lift(t: f32) -> f32 {
    var t_1: f32;
    var u: f32;

    t_1 = t;
    let _e18 = t_1;
    let _e21 = t_1;
    u = (1f - ((1f - _e18) * (1f - _e21)));
    let _e26 = u;
    return sin((glt_PI * _e26));
}

fn glt_panelImage(p_10: vec2<f32>, center: vec2<f32>, t_2: f32) -> vec4<f32> {
    var p_11: vec2<f32>;
    var center_1: vec2<f32>;
    var t_3: f32;
    var k_4: f32;
    var q: vec2<f32>;
    var uv: vec2<f32>;
    var v_2: vec2<f32>;
    var a: f32;
    var i: f32;
    var spike: f32;
    var burst: f32;
    var d: f32;
    var w: f32 = 0.0069999998f;
    var c_4: vec4<f32>;

    p_11 = p_10;
    center_1 = center;
    t_3 = t_2;
    let _e20 = t_3;
    let _e21 = glt_lift(_e20);
    k_4 = _e21;
    let _e23 = center_1;
    let _e24 = p_11;
    let _e25 = center_1;
    let _e29 = k_4;
    q = (_e23 + ((_e24 - _e25) / vec2((1f + (0.1f * _e29)))));
    let _e36 = q;
    let _e38 = glt_ratio;
    let _e41 = q;
    uv = vec2<f32>((_e36.x / _e38), (1f - _e41.y));
    let _e46 = t_3;
    if (_e46 <= 0f) {
        let _e49 = uv;
        let _e50 = glt_getFromColor(_e49);
        return _e50;
    }
    let _e51 = t_3;
    if (_e51 >= 1f) {
        let _e54 = uv;
        let _e55 = glt_getToColor(_e54);
        return _e55;
    }
    let _e56 = p_11;
    let _e57 = center_1;
    v_2 = (_e56 - _e57);
    let _e60 = v_2;
    let _e62 = v_2;
    let _e73 = center_1;
    a = ((((atan2(_e60.y, (_e62.x + 0.000001f)) + glt_PI) / 6.2831855f) * glt_SPIKES) + (_e73.x * 7f));
    let _e79 = a;
    i = floor(_e79);
    let _e84 = a;
    let _e85 = i;
    let _e94 = i;
    let _e99 = center_1;
    let _e105 = glt_hash(vec2<f32>((_e94 - (floor((_e94 / glt_SPIKES)) * glt_SPIKES)), ((_e99.y * 13f) + glt_seed)));
    spike = ((1f - abs(((2f * (_e84 - _e85)) - 1f))) * (0.5f + (0.5f * _e105)));
    let _e112 = glt_ratio;
    let _e119 = t_3;
    burst = ((1.5f * max(1f, (_e112 / 1.8f))) * smoothstep(0.06f, 0.42f, _e119));
    let _e123 = v_2;
    let _e125 = burst;
    let _e128 = spike;
    d = (length(_e123) - (_e125 * (0.62f + (0.38f * _e128))));
    let _e138 = uv;
    let _e139 = glt_getToColor(_e138);
    let _e140 = w;
    let _e143 = w;
    let _e146 = d;
    c_4 = mix(_e139, glt_borderColor, vec4(smoothstep((-(_e140) - glt_EDGE), (-(_e143) + glt_EDGE), _e146)));
    let _e151 = c_4;
    let _e152 = uv;
    let _e153 = glt_getFromColor(_e152);
    let _e156 = d;
    return mix(_e151, _e153, vec4(smoothstep(-0.0012f, glt_EDGE, _e156)));
}

fn glt_drawPanel(color: vec4<f32>, img: vec4<f32>, d_1: f32, g: f32, ink: f32, fade: f32) -> vec4<f32> {
    var color_1: vec4<f32>;
    var img_1: vec4<f32>;
    var d_2: f32;
    var g_1: f32;
    var ink_1: f32;
    var fade_1: f32;
    var c_5: vec4<f32>;

    color_1 = color;
    img_1 = img;
    d_2 = d_1;
    g_1 = g;
    ink_1 = ink;
    fade_1 = fade;
    let _e26 = img_1;
    let _e28 = g_1;
    let _e29 = ink_1;
    let _e32 = g_1;
    let _e33 = ink_1;
    let _e36 = d_2;
    let _e38 = fade_1;
    c_5 = mix(glt_borderColor, _e26, vec4(mix(1f, smoothstep(((_e28 + _e29) - glt_EDGE), ((_e32 + _e33) + glt_EDGE), _e36), _e38)));
    let _e43 = color_1;
    let _e44 = c_5;
    let _e46 = g_1;
    let _e48 = g_1;
    let _e50 = d_2;
    let _e52 = fade_1;
    return mix(_e43, _e44, vec4(mix(1f, smoothstep((_e46 - glt_EDGE), (_e48 + glt_EDGE), _e50), _e52)));
}

fn glt_transition(uv_1: vec2<f32>) -> vec4<f32> {
    var uv_2: vec2<f32>;
    var p_12: vec2<f32>;
    var open: f32;
    var g_2: f32;
    var ink_2: f32;
    var fade_2: f32;
    var n0_: f32;
    var n1_: f32;
    var n2_: f32;
    var total_2: f32;
    var local_2: f32;
    var local_3: f32;
    var r_8: f32;
    var local_4: f32;
    var local_5: f32;
    var n_7: f32;
    var local_6: f32;
    var local_7: f32;
    var c_6: f32;
    var local_8: f32;
    var local_9: f32;
    var first: f32;
    var t_4: f32;
    var color_2: vec4<f32> = glt_gutterColor;
    var spacing: f32;
    var kFirst: f32;
    var i_1: i32 = 0i;
    var pk: f32;
    var pt: f32;
    var local_10: f32;
    var local_11: f32;
    var pr: f32;
    var local_12: f32;
    var local_13: f32;
    var pn: f32;
    var local_14: f32;
    var local_15: f32;
    var pc: f32;
    var k_5: f32;
    var center_2: vec2<f32>;
    var s_2: f32;
    var sq: vec2<f32>;
    var sd: f32;
    var q_1: vec2<f32>;

    uv_2 = uv_1;
    let _e16 = uv_2;
    let _e18 = glt_ratio;
    let _e21 = uv_2;
    p_12 = vec2<f32>((_e16.x * _e18), (1f - _e21.y));
    let _e28 = glt_progress;
    let _e33 = glt_progress;
    open = (smoothstep(0f, 0.14f, _e28) * (1f - smoothstep(0.8f, 1f, _e33)));
    let _e41 = open;
    g_2 = (0.015f * _e41);
    let _e44 = open;
    ink_2 = (glt_INK * _e44);
    let _e47 = open;
    fade_2 = clamp((_e47 * 6f), 0f, 1f);
    let _e55 = glt_cols(0f);
    n0_ = _e55;
    let _e58 = glt_cols(1f);
    n1_ = _e58;
    let _e61 = glt_cols(2f);
    n2_ = _e61;
    let _e63 = n0_;
    let _e64 = n1_;
    let _e66 = n2_;
    total_2 = ((_e63 + _e64) + _e66);
    let _e70 = p_12;
    let _e71 = glt_rowDist(1f, _e70);
    if (_e71 < 0f) {
        local_3 = 0f;
    } else {
        let _e76 = p_12;
        let _e77 = glt_rowDist(2f, _e76);
        if (_e77 < 0f) {
            local_2 = 1f;
        } else {
            local_2 = 2f;
        }
        let _e83 = local_2;
        local_3 = _e83;
    }
    let _e85 = local_3;
    r_8 = _e85;
    let _e87 = r_8;
    if (_e87 == 0f) {
        let _e90 = n0_;
        local_5 = _e90;
    } else {
        let _e91 = r_8;
        if (_e91 == 1f) {
            let _e94 = n1_;
            local_4 = _e94;
        } else {
            let _e95 = n2_;
            local_4 = _e95;
        }
        let _e97 = local_4;
        local_5 = _e97;
    }
    let _e99 = local_5;
    n_7 = _e99;
    let _e101 = r_8;
    let _e103 = n_7;
    let _e104 = p_12;
    let _e105 = glt_colDist(_e101, 1f, _e103, _e104);
    if (_e105 < 0f) {
        local_7 = 0f;
    } else {
        let _e109 = r_8;
        let _e111 = n_7;
        let _e112 = p_12;
        let _e113 = glt_colDist(_e109, 2f, _e111, _e112);
        let _e116 = n_7;
        if ((_e113 < 0f) || (_e116 < 2.5f)) {
            local_6 = 1f;
        } else {
            local_6 = 2f;
        }
        let _e123 = local_6;
        local_7 = _e123;
    }
    let _e125 = local_7;
    c_6 = _e125;
    let _e127 = c_6;
    let _e128 = n_7;
    c_6 = min(_e127, (_e128 - 1f));
    let _e132 = r_8;
    if (_e132 == 0f) {
        local_9 = 0f;
    } else {
        let _e136 = r_8;
        if (_e136 == 1f) {
            let _e139 = n0_;
            local_8 = _e139;
        } else {
            let _e140 = n0_;
            let _e141 = n1_;
            local_8 = (_e140 + _e141);
        }
        let _e144 = local_8;
        local_9 = _e144;
    }
    let _e146 = local_9;
    first = _e146;
    let _e148 = first;
    let _e149 = c_6;
    let _e151 = total_2;
    let _e152 = glt_panelTime((_e148 + _e149), _e151);
    t_4 = _e152;
    let _e155 = t_4;
    let _e158 = t_4;
    if ((_e155 <= 0f) || (_e158 >= 1f)) {
        {
            let _e162 = color_2;
            let _e163 = p_12;
            let _e164 = r_8;
            let _e165 = c_6;
            let _e166 = n_7;
            let _e167 = glt_panelCenter(_e164, _e165, _e166);
            let _e168 = t_4;
            let _e169 = glt_panelImage(_e163, _e167, _e168);
            let _e170 = r_8;
            let _e171 = c_6;
            let _e172 = n_7;
            let _e173 = p_12;
            let _e174 = glt_panelDist(_e170, _e171, _e172, _e173);
            let _e175 = g_2;
            let _e176 = ink_2;
            let _e177 = fade_2;
            let _e178 = glt_drawPanel(_e162, _e169, _e174, _e175, _e176, _e177);
            color_2 = _e178;
        }
    }
    let _e184 = total_2;
    spacing = (0.62f / max((_e184 - 1f), 1f));
    let _e191 = glt_progress;
    let _e194 = spacing;
    kFirst = (floor(((((_e191 - glt_START) - glt_PUNCH) / _e194) - 0.01f)) + 1f);
    loop {
        let _e204 = i_1;
        if !((_e204 < 4i)) {
            break;
        }
        {
            let _e211 = kFirst;
            let _e212 = i_1;
            pk = (_e211 + f32(_e212));
            let _e216 = pk;
            let _e219 = pk;
            let _e220 = total_2;
            if ((_e216 < 0f) || (_e219 > (_e220 - 0.5f))) {
                continue;
            }
            let _e225 = pk;
            let _e226 = total_2;
            let _e227 = glt_panelTime(_e225, _e226);
            pt = _e227;
            let _e229 = pt;
            let _e232 = pt;
            if ((_e229 <= 0f) || (_e232 >= 1f)) {
                continue;
            }
            let _e236 = pk;
            let _e237 = n0_;
            if (_e236 < _e237) {
                local_11 = 0f;
            } else {
                let _e240 = pk;
                let _e241 = n0_;
                let _e242 = n1_;
                if (_e240 < (_e241 + _e242)) {
                    local_10 = 1f;
                } else {
                    local_10 = 2f;
                }
                let _e248 = local_10;
                local_11 = _e248;
            }
            let _e250 = local_11;
            pr = _e250;
            let _e252 = pr;
            if (_e252 == 0f) {
                let _e255 = n0_;
                local_13 = _e255;
            } else {
                let _e256 = pr;
                if (_e256 == 1f) {
                    let _e259 = n1_;
                    local_12 = _e259;
                } else {
                    let _e260 = n2_;
                    local_12 = _e260;
                }
                let _e262 = local_12;
                local_13 = _e262;
            }
            let _e264 = local_13;
            pn = _e264;
            let _e266 = pk;
            let _e267 = pr;
            if (_e267 == 0f) {
                local_15 = 0f;
            } else {
                let _e271 = pr;
                if (_e271 == 1f) {
                    let _e274 = n0_;
                    local_14 = _e274;
                } else {
                    let _e275 = n0_;
                    let _e276 = n1_;
                    local_14 = (_e275 + _e276);
                }
                let _e279 = local_14;
                local_15 = _e279;
            }
            let _e281 = local_15;
            pc = (_e266 - _e281);
            let _e284 = pt;
            let _e285 = glt_lift(_e284);
            k_5 = _e285;
            let _e287 = pr;
            let _e288 = pc;
            let _e289 = pn;
            let _e290 = glt_panelCenter(_e287, _e288, _e289);
            center_2 = _e290;
            let _e294 = k_5;
            s_2 = (1f + (0.08f * _e294));
            let _e298 = center_2;
            let _e299 = p_12;
            let _e303 = k_5;
            let _e306 = center_2;
            let _e308 = s_2;
            sq = (_e298 + (((_e299 - (vec2<f32>(0.012f, 0.018f) * _e303)) - _e306) / vec2(_e308)));
            let _e313 = pr;
            let _e314 = pc;
            let _e315 = pn;
            let _e316 = sq;
            let _e317 = glt_panelDist(_e313, _e314, _e315, _e316);
            let _e318 = g_2;
            sd = (_e317 - _e318);
            let _e321 = color_2;
            let _e323 = color_2;
            let _e327 = k_5;
            let _e329 = fade_2;
            let _e334 = sd;
            let _e338 = (_e323.xyz * (1f - (((0.4f * _e327) * _e329) * smoothstep(-0.02f, 0.01f, _e334))));
            color_2.x = _e338.x;
            color_2.y = _e338.y;
            color_2.z = _e338.z;
            let _e345 = center_2;
            let _e346 = p_12;
            let _e347 = center_2;
            let _e349 = s_2;
            q_1 = (_e345 + ((_e346 - _e347) / vec2(_e349)));
            let _e354 = color_2;
            let _e355 = q_1;
            let _e356 = center_2;
            let _e357 = pt;
            let _e358 = glt_panelImage(_e355, _e356, _e357);
            let _e359 = pr;
            let _e360 = pc;
            let _e361 = pn;
            let _e362 = q_1;
            let _e363 = glt_panelDist(_e359, _e360, _e361, _e362);
            let _e364 = g_2;
            let _e365 = ink_2;
            let _e367 = glt_drawPanel(_e354, _e358, _e363, _e364, _e365, 1f);
            color_2 = _e367;
        }
        continuing {
            let _e208 = i_1;
            i_1 = (_e208 + 1i);
        }
    }
    let _e368 = color_2;
    return _e368;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
