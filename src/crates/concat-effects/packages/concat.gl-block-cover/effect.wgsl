// SPDX-License-Identifier: MIT
// BlockCover from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blocks: i32 = 16i;

const glt_color: vec4<f32> = vec4<f32>(0.95f, 0.32f, 0.26f, 1f);

const glt_pop: f32 = 0.5f;

const glt_smoothness: f32 = 0.03f;

const glt_duration: f32 = 0.14f;

const glt_cut: f32 = 0.45f;

const glt_hold: f32 = 0.02f;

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
    let _e12 = p_5;
    p3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_;
    let _e31 = p3_;
    let _e34 = p3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_backOut(t: f32, c: f32) -> f32 {
    var t_1: f32;
    var c_1: f32;
    var u: f32;

    t_1 = t;
    c_1 = c;
    let _e14 = t_1;
    u = (_e14 - 1f);
    let _e19 = c_1;
    let _e22 = u;
    let _e24 = u;
    let _e26 = u;
    let _e29 = c_1;
    let _e30 = u;
    let _e32 = u;
    return ((1f + ((((_e19 + 1f) * _e22) * _e24) * _e26)) + ((_e29 * _e30) * _e32));
}

fn glt_timing(cell: vec2<f32>) -> vec2<f32> {
    var cell_1: vec2<f32>;

    cell_1 = cell;
    let _e17 = cell_1;
    let _e21 = glt_hash((_e17 + vec2(0.5f)));
    let _e33 = cell_1;
    let _e37 = glt_hash((_e33 + vec2(71.7f)));
    return vec2<f32>((0.28999996f * _e21), (0.47f + (0.39000005f * _e37)));
}

fn glt_blockScale(cell_2: vec2<f32>, c_2: f32) -> f32 {
    var cell_3: vec2<f32>;
    var c_3: f32;
    var t_2: vec2<f32>;
    var a: f32;
    var b: f32;
    var local: f32;

    cell_3 = cell_2;
    c_3 = c_2;
    let _e14 = cell_3;
    let _e15 = glt_timing(_e14);
    t_2 = _e15;
    let _e17 = glt_progress;
    let _e18 = t_2;
    a = clamp(((_e17 - _e18.x) / glt_duration), 0f, 1f);
    let _e26 = glt_progress;
    let _e27 = t_2;
    b = clamp(((_e26 - _e27.y) / glt_duration), 0f, 1f);
    let _e35 = b;
    if (_e35 > 0f) {
        let _e39 = b;
        let _e42 = b;
        local = ((1f - _e39) * (1f - _e42));
    } else {
        let _e45 = a;
        let _e46 = c_3;
        let _e47 = glt_backOut(_e45, _e46);
        local = _e47;
    }
    let _e49 = local;
    return _e49;
}

fn glt_coverage(q: vec2<f32>, cell_4: vec2<f32>, s: f32, sm: f32) -> f32 {
    var q_1: vec2<f32>;
    var cell_5: vec2<f32>;
    var s_1: f32;
    var sm_1: f32;
    var h: f32;
    var d: vec2<f32>;
    var local_1: f32;

    q_1 = q;
    cell_5 = cell_4;
    s_1 = s;
    sm_1 = sm;
    let _e18 = s_1;
    let _e20 = sm_1;
    h = (_e18 * (0.5f + _e20));
    let _e24 = q_1;
    let _e25 = cell_5;
    d = abs(((_e24 - _e25) - vec2(0.5f)));
    let _e32 = s_1;
    if (_e32 > 0f) {
        let _e36 = h;
        let _e37 = sm_1;
        let _e39 = h;
        let _e40 = d;
        let _e42 = d;
        local_1 = (1f - smoothstep((_e36 - _e37), _e39, max(_e40.x, _e42.y)));
    } else {
        local_1 = 0f;
    }
    let _e49 = local_1;
    return _e49;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var nLong: f32 = 16f;
    var local_2: vec2<f32>;
    var n: vec2<f32>;
    var q_2: vec2<f32>;
    var cell_6: vec2<f32>;
    var sm_2: f32 = 0.03f;
    var c_4: f32 = 1f;
    var s_2: f32;
    var cover: f32;
    var u_1: f32;
    var reach: f32;
    var o: vec2<f32>;
    var j: i32 = -1i;
    var i: i32;
    var nb: vec2<f32>;
    var inside: vec2<f32>;
    var t_3: vec2<f32>;
    var local_3: vec4<f32>;
    var under: vec4<f32>;

    uv_1 = uv;
    let _e17 = glt_ratio;
    if (_e17 >= 1f) {
        let _e20 = nLong;
        let _e22 = nLong;
        let _e23 = glt_ratio;
        local_2 = vec2<f32>(_e20, max(1f, floor(((_e22 / _e23) + 0.5f))));
    } else {
        let _e31 = nLong;
        let _e32 = glt_ratio;
        let _e38 = nLong;
        local_2 = vec2<f32>(max(1f, floor(((_e31 * _e32) + 0.5f))), _e38);
    }
    let _e41 = local_2;
    n = _e41;
    let _e43 = uv_1;
    let _e44 = n;
    q_2 = (_e43 * _e44);
    let _e47 = q_2;
    cell_6 = floor(_e47);
    let _e61 = cell_6;
    let _e62 = c_4;
    let _e63 = glt_blockScale(_e61, _e62);
    s_2 = _e63;
    let _e65 = s_2;
    if (_e65 >= 1f) {
        return glt_color;
    }
    let _e68 = q_2;
    let _e69 = cell_6;
    let _e70 = s_2;
    let _e71 = sm_2;
    let _e72 = glt_coverage(_e68, _e69, _e70, _e71);
    cover = _e72;
    let _e76 = c_4;
    let _e79 = c_4;
    u_1 = ((-2f * _e76) / (3f * (_e79 + 1f)));
    let _e86 = u_1;
    let _e88 = c_4;
    let _e89 = glt_backOut((1f + _e86), _e88);
    let _e91 = sm_2;
    reach = (_e89 * (0.5f + _e91));
    let _e95 = q_2;
    let _e96 = cell_6;
    o = abs(((_e95 - _e96) - vec2(0.5f)));
    let _e103 = o;
    let _e105 = o;
    let _e109 = reach;
    if (max(_e103.x, _e105.y) > (1f - _e109)) {
        {
            loop {
                let _e115 = j;
                if !((_e115 <= 1i)) {
                    break;
                }
                {
                    i = -1i;
                    loop {
                        let _e125 = i;
                        if !((_e125 <= 1i)) {
                            break;
                        }
                        {
                            let _e132 = cell_6;
                            let _e133 = i;
                            let _e135 = j;
                            nb = (_e132 + vec2<f32>(f32(_e133), f32(_e135)));
                            let _e142 = nb;
                            let _e144 = nb;
                            let _e145 = n;
                            inside = (step(vec2(0f), _e142) * step(_e144, (_e145 - vec2(1f))));
                            let _e152 = inside;
                            let _e154 = inside;
                            let _e159 = i;
                            let _e162 = j;
                            if (((_e152.x * _e154.y) > 0f) && ((_e159 != 0i) || (_e162 != 0i))) {
                                {
                                    let _e167 = cover;
                                    let _e168 = q_2;
                                    let _e169 = nb;
                                    let _e170 = nb;
                                    let _e171 = c_4;
                                    let _e172 = glt_blockScale(_e170, _e171);
                                    let _e173 = sm_2;
                                    let _e174 = glt_coverage(_e168, _e169, _e172, _e173);
                                    cover = max(_e167, _e174);
                                }
                            }
                        }
                        continuing {
                            let _e129 = i;
                            i = (_e129 + 1i);
                        }
                    }
                }
                continuing {
                    let _e119 = j;
                    j = (_e119 + 1i);
                }
            }
        }
    }
    let _e176 = cell_6;
    let _e177 = glt_timing(_e176);
    t_3 = _e177;
    let _e179 = glt_progress;
    let _e181 = t_3;
    let _e184 = t_3;
    if (_e179 < (0.5f * ((_e181.x + glt_duration) + _e184.y))) {
        let _e189 = uv_1;
        let _e190 = glt_getFromColor(_e189);
        local_3 = _e190;
    } else {
        let _e191 = uv_1;
        let _e192 = glt_getToColor(_e191);
        local_3 = _e192;
    }
    let _e194 = local_3;
    under = _e194;
    let _e196 = under;
    let _e197 = cover;
    return mix(_e196, glt_color, vec4(_e197));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
