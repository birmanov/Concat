// SPDX-License-Identifier: MIT
// Doorway from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reflection: f32 = 0.4f;

const glt_perspective: f32 = 0.4f;

const glt_depth: f32 = 3f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_leafHit(x: f32, w: f32, eye: f32, a: f32) -> vec2<f32> {
    var x_1: f32;
    var w_1: f32;
    var eye_1: f32;
    var a_1: f32;
    var c: f32;
    var s: f32;
    var t: f32;
    var hit: vec2<f32>;

    x_1 = x;
    w_1 = w;
    eye_1 = eye;
    a_1 = a;
    let _e15 = a_1;
    c = cos(_e15);
    let _e18 = a_1;
    s = sin(_e18);
    let _e21 = eye_1;
    let _e22 = c;
    let _e25 = w_1;
    let _e27 = s;
    let _e30 = s;
    let _e31 = x_1;
    let _e33 = w_1;
    let _e37 = eye_1;
    let _e38 = c;
    t = (((_e21 * _e22) - ((0.5f * _e25) * _e27)) / ((_e30 * (_e31 - (0.5f * _e33))) + (_e37 * _e38)));
    let _e44 = w_1;
    let _e46 = t;
    let _e47 = x_1;
    let _e49 = w_1;
    let _e54 = eye_1;
    let _e55 = t;
    hit = vec2<f32>(((0.5f * _e44) + (_e46 * (_e47 - (0.5f * _e49)))), (_e54 * (_e55 - 1f)));
    let _e61 = t;
    let _e62 = hit;
    let _e64 = c;
    let _e66 = hit;
    let _e68 = s;
    return vec2<f32>(_e61, ((_e62.x * _e64) - (_e66.y * _e68)));
}

fn glt_project(p_4: vec2<f32>, w_2: f32, eye_2: f32) -> f32 {
    var p_5: vec2<f32>;
    var w_3: f32;
    var eye_3: f32;

    p_5 = p_4;
    w_3 = w_2;
    eye_3 = eye_2;
    let _e14 = w_3;
    let _e16 = p_5;
    let _e19 = w_3;
    let _e22 = eye_3;
    let _e24 = eye_3;
    let _e25 = p_5;
    return ((0.5f * _e14) + (((_e16.x - (0.5f * _e19)) * _e22) / (_e24 + _e25.y)));
}

fn glt_easeInOut(t_1: f32) -> f32 {
    var t_2: f32;
    var local: f32;

    t_2 = t_1;
    let _e9 = t_2;
    if (_e9 < 0.5f) {
        let _e13 = t_2;
        let _e15 = t_2;
        let _e17 = t_2;
        local = (((4f * _e13) * _e15) * _e17);
    } else {
        let _e22 = t_2;
        let _e26 = t_2;
        let _e30 = t_2;
        local = (1f - (((4f * (1f - _e22)) * (1f - _e26)) * (1f - _e30)));
    }
    let _e35 = local;
    return _e35;
}

fn glt_room(uv: vec2<f32>, x_2: f32, edgeL: f32, edgeR: f32, close: f32, dolly: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var x_3: f32;
    var edgeL_1: f32;
    var edgeR_1: f32;
    var close_1: f32;
    var dolly_1: f32;
    var size: f32;
    var p_6: vec2<f32>;
    var soft: f32;
    var m: vec2<f32>;
    var c_1: vec4<f32>;
    var r: vec2<f32>;
    var f: f32;
    var wl: f32;
    var shadow: f32;
    var light: f32;

    uv_1 = uv;
    x_3 = x_2;
    edgeL_1 = edgeL;
    edgeR_1 = edgeR;
    close_1 = close;
    dolly_1 = dolly;
    let _e23 = dolly_1;
    size = mix(3f, 1f, _e23);
    let _e26 = uv_1;
    let _e30 = size;
    p_6 = (((_e26 - vec2(0.5f)) * _e30) + vec2(0.5f));
    let _e37 = size;
    soft = ((0.004f * (_e37 - 1f)) + 0.000001f);
    let _e44 = soft;
    let _e46 = soft;
    let _e47 = p_6;
    let _e51 = soft;
    let _e53 = soft;
    let _e55 = p_6;
    m = (smoothstep(vec2(-(_e44)), vec2(_e46), _e47) * smoothstep(vec2(-(_e51)), vec2(_e53), (vec2(1f) - _e55)));
    let _e63 = p_6;
    let _e69 = glt_getToColor(clamp(_e63, vec2(0f), vec2(1f)));
    let _e70 = m;
    let _e72 = m;
    c_1 = (_e69 * (_e70.x * _e72.y));
    let _e77 = p_6;
    if (_e77.y < 0f) {
        {
            let _e81 = p_6;
            let _e85 = p_6;
            r = vec2<f32>(_e81.x, ((-1.2f * _e85.y) - 0.02f));
            let _e93 = r;
            let _e97 = m;
            let _e102 = r;
            f = (((glt_reflection * (1f - _e93.y)) * _e97.x) * smoothstep(0f, 0.01f, _e102.y));
            let _e107 = c_1;
            let _e108 = r;
            let _e114 = glt_getToColor(clamp(_e108, vec2(0f), vec2(1f)));
            let _e115 = f;
            let _e118 = m;
            c_1 = (_e107 + ((_e114 * _e115) * (1f - _e118.y)));
        }
    }
    let _e125 = close_1;
    wl = (0.03f + (0.12f * _e125));
    let _e131 = wl;
    let _e132 = x_3;
    let _e133 = edgeL_1;
    let _e139 = wl;
    let _e140 = edgeR_1;
    let _e141 = x_3;
    shadow = ((1f - smoothstep(0f, _e131, (_e132 - _e133))) + (1f - smoothstep(0f, _e139, (_e140 - _e141))));
    let _e149 = close_1;
    let _e151 = close_1;
    let _e156 = close_1;
    let _e158 = shadow;
    light = ((1f + ((0.6f * _e149) * _e151)) * (1f - ((0.7f * _e156) * min(_e158, 1f))));
    let _e165 = c_1;
    let _e167 = light;
    let _e169 = c_1;
    let _e172 = min((_e165.xyz * _e167), vec3(_e169.w));
    let _e173 = c_1;
    return vec4<f32>(_e172.x, _e172.y, _e172.z, _e173.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var w_4: f32;
    var x_4: f32;
    var eye_4: f32;
    var swing: f32;
    var a_2: f32;
    var dolly_2: f32;
    var hw: f32;
    var front: vec2<f32>;
    var thick: f32;
    var edgeL_2: f32;
    var backL: f32;
    var close_2: f32;
    var back: vec4<f32>;
    var left: bool;
    var local_1: f32;
    var lx: f32;
    var hit_1: vec2<f32>;
    var s_1: f32;
    var v: f32;
    var local_2: f32;
    var leaf: vec4<f32>;
    var local_3: f32;
    var side: vec4<f32>;
    var aa: f32;
    var c_2: vec4<f32>;

    uv_3 = uv_2;
    let _e9 = glt_ratio;
    w_4 = _e9;
    let _e11 = uv_3;
    let _e13 = w_4;
    x_4 = (_e11.x * _e13);
    let _e16 = w_4;
    eye_4 = (max(_e16, 1f) * 1f);
    let _e28 = glt_progress;
    let _e29 = glt_progress;
    let _e33 = glt_progress;
    swing = ((_e28 * _e29) * (3f - (2f * _e33)));
    let _e39 = eye_4;
    let _e41 = w_4;
    let _e50 = swing;
    a_2 = (min((atan(((2f * _e39) / _e41)) + 0.1f), 1.5707964f) * _e50);
    let _e53 = glt_progress;
    let _e54 = glt_easeInOut(_e53);
    let _e55 = glt_progress;
    dolly_2 = mix(_e54, _e55, 0.3f);
    let _e60 = w_4;
    hw = (0.5f * _e60);
    let _e63 = hw;
    let _e64 = a_2;
    let _e66 = a_2;
    front = (_e63 * vec2<f32>(cos(_e64), -(sin(_e66))));
    let _e73 = w_4;
    let _e78 = swing;
    thick = ((0.02f * _e73) * (1f - smoothstep(0.8f, 1f, _e78)));
    let _e83 = front;
    let _e84 = w_4;
    let _e85 = eye_4;
    let _e86 = glt_project(_e83, _e84, _e85);
    edgeL_2 = _e86;
    let _e88 = front;
    let _e89 = thick;
    let _e90 = a_2;
    let _e92 = a_2;
    let _e97 = w_4;
    let _e98 = eye_4;
    let _e99 = glt_project((_e88 + (_e89 * vec2<f32>(sin(_e90), cos(_e92)))), _e97, _e98);
    backL = _e99;
    let _e102 = swing;
    close_2 = (1f - _e102);
    let _e105 = uv_3;
    let _e106 = x_4;
    let _e107 = backL;
    let _e108 = w_4;
    let _e109 = backL;
    let _e111 = close_2;
    let _e112 = dolly_2;
    let _e113 = glt_room(_e105, _e106, _e107, (_e108 - _e109), _e111, _e112);
    back = _e113;
    let _e115 = x_4;
    let _e116 = hw;
    left = (_e115 < _e116);
    let _e119 = left;
    if _e119 {
        let _e120 = x_4;
        local_1 = _e120;
    } else {
        let _e121 = w_4;
        let _e122 = x_4;
        local_1 = (_e121 - _e122);
    }
    let _e125 = local_1;
    lx = _e125;
    let _e127 = lx;
    let _e128 = w_4;
    let _e129 = eye_4;
    let _e130 = a_2;
    let _e131 = glt_leafHit(_e127, _e128, _e129, _e130);
    hit_1 = _e131;
    let _e133 = hit_1;
    let _e136 = hw;
    s_1 = clamp(_e133.y, 0f, _e136);
    let _e140 = uv_3;
    let _e144 = hit_1;
    v = (0.5f + ((_e140.y - 0.5f) * _e144.x));
    let _e149 = left;
    if _e149 {
        let _e150 = s_1;
        let _e151 = w_4;
        local_2 = (_e150 / _e151);
    } else {
        let _e154 = s_1;
        let _e155 = w_4;
        local_2 = (1f - (_e154 / _e155));
    }
    let _e159 = local_2;
    let _e160 = v;
    let _e167 = glt_getFromColor(clamp(vec2<f32>(_e159, _e160), vec2(0f), vec2(1f)));
    leaf = _e167;
    let _e169 = leaf;
    let _e171 = leaf;
    let _e176 = a_2;
    let _e182 = a_2;
    let _e185 = s_1;
    let _e186 = hw;
    let _e190 = (_e171.xyz * ((1f - (0.5f * (1f - cos(_e176)))) - ((0.25f * sin(_e182)) * (_e185 / _e186))));
    leaf.x = _e190.x;
    leaf.y = _e190.y;
    leaf.z = _e190.z;
    let _e197 = left;
    if _e197 {
        local_3 = 0.499f;
    } else {
        local_3 = 0.501f;
    }
    let _e201 = local_3;
    let _e202 = v;
    let _e209 = glt_getFromColor(clamp(vec2<f32>(_e201, _e202), vec2(0f), vec2(1f)));
    side = _e209;
    let _e211 = side;
    let _e213 = side;
    let _e217 = side;
    let _e220 = min((_e213.xyz * 1.5f), vec3(_e217.w));
    side.x = _e220.x;
    side.y = _e220.y;
    side.z = _e220.z;
    let _e230 = a_2;
    let _e231 = close_2;
    aa = ((0.003f * min(1f, (20f * min(_e230, _e231)))) + 0.000001f);
    let _e239 = back;
    let _e240 = side;
    let _e241 = aa;
    let _e243 = aa;
    let _e244 = backL;
    let _e245 = lx;
    c_2 = mix(_e239, _e240, vec4(smoothstep(-(_e241), _e243, (_e244 - _e245))));
    let _e251 = c_2;
    let _e252 = leaf;
    let _e253 = aa;
    let _e255 = aa;
    let _e256 = edgeL_2;
    let _e257 = lx;
    return mix(_e251, _e252, vec4(smoothstep(-(_e253), _e255, (_e256 - _e257))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
