// SPDX-License-Identifier: MIT
// XorSquares from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 32f;

const glt_spacing: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e7 = c_1;
    let _e9 = c_1;
    let _e11 = (_e7.xyz * _e9.w);
    let _e12 = c_1;
    return vec4<f32>(_e11.x, _e11.y, _e11.z, _e12.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec2<f32>;
    var n: f32;
    var g: vec2<f32>;
    var c_2: vec2<f32>;
    var m: vec2<f32>;
    var d: vec2<f32>;
    var v: f32 = 0f;
    var b: f32 = 1f;
    var i: i32 = 0i;
    var local: f32;
    var local_1: f32;
    var way: vec2<f32>;
    var paint: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var o: vec2<f32>;
    var f: vec2<f32>;
    var r: f32;
    var lag: f32;
    var run: f32;
    var col: vec4<f32>;
    var i_2: i32 = 0i;
    var t: f32;
    var local_2: vec4<f32>;
    var next: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    a = vec2<f32>(_e7, 1f);
    let _e14 = glt_ratio;
    n = (32f / min(_e14, 1f));
    let _e19 = uv_1;
    let _e23 = a;
    let _e25 = n;
    g = ((((_e19 - vec2(0.5f)) * _e23) * _e25) + vec2(0.003f));
    let _e31 = g;
    c_2 = floor(abs(_e31));
    let _e35 = c_2;
    let _e37 = vec2(32f);
    m = (_e35 - (floor((_e35 / _e37)) * _e37));
    let _e43 = m;
    let _e45 = m;
    d = min(_e43, (vec2(31f) - _e45));
    loop {
        let _e56 = i;
        if !((_e56 < 4i)) {
            break;
        }
        {
            let _e63 = d;
            let _e65 = vec2(2f);
            m = (_e63 - (floor((_e63 / _e65)) * _e65));
            let _e70 = v;
            let _e71 = b;
            let _e72 = m;
            let _e74 = m;
            v = (_e70 + (_e71 * abs((_e72.x - _e74.y))));
            let _e80 = d;
            d = floor((_e80 * 0.5f));
            let _e84 = b;
            b = (_e84 * 2f);
        }
        continuing {
            let _e60 = i;
            i = (_e60 + 1i);
        }
    }
    let _e87 = v;
    v = (_e87 / 15f);
    let _e90 = g;
    if (_e90.x < 0f) {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e98 = local;
    let _e99 = g;
    if (_e99.y < 0f) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e107 = local_1;
    way = vec2<f32>(_e98, _e107);
    loop {
        let _e115 = i_1;
        if !((_e115 < 4i)) {
            break;
        }
        {
            let _e122 = i_1;
            let _e123 = f32(_e122);
            let _e129 = i_1;
            o = (vec2<f32>((_e123 - (floor((_e123 / 2f)) * 2f)), floor((f32(_e129) / 2f))) + vec2(0.5f));
            let _e139 = paint;
            let _e141 = way;
            let _e142 = c_2;
            let _e149 = o;
            let _e152 = n;
            let _e155 = a;
            let _e165 = glt_getToColor(clamp(((((_e141 * ((floor((_e142 / vec2(2f))) * 2f) + _e149)) / vec2(_e152)) / _e155) + vec2(0.5f)), vec2(0f), vec2(1f)));
            let _e166 = glt_premultiply(_e165);
            paint = (_e139 + (0.25f * _e166));
        }
        continuing {
            let _e119 = i_1;
            i_1 = (_e119 + 1i);
        }
    }
    let _e169 = g;
    let _e171 = c_2;
    f = abs(((abs(_e169) - _e171) - vec2(0.5f)));
    let _e178 = f;
    let _e180 = f;
    r = max(_e178.x, _e180.y);
    lag = mix(0.1f, 0.5f, glt_spacing);
    let _e190 = lag;
    run = (0.92f - _e190);
    let _e193 = uv_1;
    let _e194 = glt_getFromColor(_e193);
    let _e195 = glt_premultiply(_e194);
    col = _e195;
    loop {
        let _e199 = i_2;
        if !((_e199 < 2i)) {
            break;
        }
        {
            let _e208 = glt_progress;
            let _e209 = lag;
            let _e210 = i_2;
            let _e214 = run;
            let _e215 = v;
            t = smoothstep(0f, 0.08f, ((_e208 - (_e209 * f32(_e210))) - (_e214 * _e215)));
            let _e220 = i_2;
            if (_e220 == 0i) {
                let _e223 = paint;
                local_2 = _e223;
            } else {
                let _e224 = uv_1;
                let _e225 = glt_getToColor(_e224);
                let _e226 = glt_premultiply(_e225);
                local_2 = _e226;
            }
            let _e228 = local_2;
            next = _e228;
            let _e230 = col;
            let _e231 = next;
            let _e233 = t;
            let _e235 = r;
            col = mix(_e230, _e231, vec4(clamp((((0.56f * _e233) - _e235) / 0.05f), 0f, 1f)));
        }
        continuing {
            let _e203 = i_2;
            i_2 = (_e203 + 1i);
        }
    }
    let _e244 = col;
    let _e246 = col;
    let _e251 = (_e244.xyz / vec3(max(_e246.w, 0.00001f)));
    let _e252 = col;
    return vec4<f32>(_e251.x, _e251.y, _e251.z, _e252.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
