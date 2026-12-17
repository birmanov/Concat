// SPDX-License-Identifier: MIT
// CellDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 8f;

const glt_smoothness: f32 = 0.1f;

const glt_border: f32 = 0.006f;

const glt_borderColor: vec4<f32> = vec4<f32>(1f, 0.95f, 0.8f, 1f);

const glt_seed: f32 = 0f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash22_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = p3_;
    let _e22 = p3_;
    let _e23 = p3_;
    p3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = p3_;
    let _e33 = p3_;
    let _e36 = p3_;
    return fract(((_e31.xx + _e33.yz) * _e36.zy));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var n: f32 = 8f;
    var p_6: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var offset: vec2<f32> = vec2<f32>(0f, 0f);
    var mg: vec2<f32> = vec2(0f);
    var mr: vec2<f32> = vec2(0f);
    var md: f32 = 8f;
    var y: i32 = -1i;
    var x: i32;
    var g: vec2<f32>;
    var r: vec2<f32>;
    var d: f32;
    var edge: f32 = 8f;
    var y_1: i32 = -2i;
    var x_1: i32;
    var g_1: vec2<f32>;
    var r_1: vec2<f32>;
    var dr: vec2<f32>;
    var h: f32;
    var w: f32 = 0.1f;
    var start: f32;
    var local: f32;
    var m: f32;
    var c: vec4<f32>;
    var open: f32;
    var bw: f32;
    var l: f32;
    var ba: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b = _e15;
    let _e21 = uv_1;
    let _e22 = glt_ratio;
    let _e26 = n;
    p_6 = ((_e21 * vec2<f32>(_e22, 1f)) * _e26);
    let _e29 = p_6;
    i = floor(_e29);
    let _e32 = p_6;
    let _e33 = i;
    f = (_e32 - _e33);
    loop {
        let _e56 = y;
        if !((_e56 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e66 = x;
                if !((_e66 <= 1i)) {
                    break;
                }
                {
                    let _e73 = x;
                    let _e75 = y;
                    g = vec2<f32>(f32(_e73), f32(_e75));
                    let _e79 = g;
                    let _e80 = i;
                    let _e81 = g;
                    let _e83 = offset;
                    let _e85 = glt_hash22_(((_e80 + _e81) + _e83));
                    let _e87 = f;
                    r = ((_e79 + _e85) - _e87);
                    let _e90 = r;
                    let _e91 = r;
                    d = dot(_e90, _e91);
                    let _e94 = d;
                    let _e95 = md;
                    if (_e94 < _e95) {
                        {
                            let _e97 = d;
                            md = _e97;
                            let _e98 = r;
                            mr = _e98;
                            let _e99 = g;
                            mg = _e99;
                        }
                    }
                }
                continuing {
                    let _e70 = x;
                    x = (_e70 + 1i);
                }
            }
        }
        continuing {
            let _e60 = y;
            y = (_e60 + 1i);
        }
    }
    loop {
        let _e105 = y_1;
        if !((_e105 <= 2i)) {
            break;
        }
        {
            x_1 = -2i;
            loop {
                let _e115 = x_1;
                if !((_e115 <= 2i)) {
                    break;
                }
                {
                    let _e122 = mg;
                    let _e123 = x_1;
                    let _e125 = y_1;
                    g_1 = (_e122 + vec2<f32>(f32(_e123), f32(_e125)));
                    let _e130 = g_1;
                    let _e131 = i;
                    let _e132 = g_1;
                    let _e134 = offset;
                    let _e136 = glt_hash22_(((_e131 + _e132) + _e134));
                    let _e138 = f;
                    r_1 = ((_e130 + _e136) - _e138);
                    let _e141 = r_1;
                    let _e142 = mr;
                    dr = (_e141 - _e142);
                    let _e145 = dr;
                    let _e146 = dr;
                    if (dot(_e145, _e146) > 0.00001f) {
                        {
                            let _e150 = edge;
                            let _e152 = mr;
                            let _e153 = r_1;
                            let _e156 = dr;
                            edge = min(_e150, dot((0.5f * (_e152 + _e153)), normalize(_e156)));
                        }
                    }
                }
                continuing {
                    let _e119 = x_1;
                    x_1 = (_e119 + 1i);
                }
            }
        }
        continuing {
            let _e109 = y_1;
            y_1 = (_e109 + 1i);
        }
    }
    let _e160 = edge;
    let _e161 = n;
    edge = (_e160 / _e161);
    let _e163 = i;
    let _e164 = mg;
    let _e166 = offset;
    let _e171 = glt_hash22_((((_e163 + _e164) + _e166) + vec2(97.13f)));
    h = _e171.x;
    let _e179 = h;
    let _e181 = w;
    start = (_e179 * (1f - _e181));
    let _e185 = w;
    if (_e185 > 0f) {
        let _e188 = start;
        let _e189 = start;
        let _e190 = w;
        let _e192 = glt_progress;
        local = smoothstep(_e188, (_e189 + _e190), _e192);
    } else {
        let _e194 = start;
        let _e195 = glt_progress;
        local = step(_e194, _e195);
    }
    let _e198 = local;
    m = _e198;
    let _e200 = a;
    let _e202 = a;
    let _e204 = (_e200.xyz * _e202.w);
    let _e205 = a;
    let _e211 = b;
    let _e213 = b;
    let _e215 = (_e211.xyz * _e213.w);
    let _e216 = b;
    let _e222 = m;
    c = mix(vec4<f32>(_e204.x, _e204.y, _e204.z, _e205.w), vec4<f32>(_e215.x, _e215.y, _e215.z, _e216.w), vec4(_e222));
    let _e228 = glt_progress;
    let _e233 = glt_progress;
    open = (smoothstep(0f, 0.2f, _e228) * (1f - smoothstep(0.8f, 1f, _e233)));
    let _e241 = open;
    bw = (0.006f * _e241);
    let _e244 = bw;
    if (_e244 > 0f) {
        {
            let _e249 = bw;
            let _e253 = bw;
            let _e256 = edge;
            l = (1f - smoothstep(((0.5f * _e249) - glt_AA), ((0.5f * _e253) + glt_AA), _e256));
            let _e265 = l;
            let _e268 = bw;
            ba = ((1f * _e265) * min(1f, (_e268 / 0.003f)));
            let _e282 = ba;
            let _e283 = (vec3<f32>(1f, 0.95f, 0.8f) * _e282);
            let _e284 = ba;
            let _e289 = c;
            let _e291 = ba;
            c = (vec4<f32>(_e283.x, _e283.y, _e283.z, _e284) + (_e289 * (1f - _e291)));
        }
    }
    let _e295 = c;
    if (_e295.w > 0f) {
        let _e299 = c;
        let _e301 = c;
        let _e304 = (_e299.xyz / vec3(_e301.w));
        let _e305 = c;
        local_1 = vec4<f32>(_e304.x, _e304.y, _e304.z, _e305.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e314 = local_1;
    return _e314;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
