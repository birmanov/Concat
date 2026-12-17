// SPDX-License-Identifier: MIT
// SpiralBlockWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid: vec2<i32> = vec2<i32>(8i, 6i);

const glt_inward: bool = true;

const glt_clockwise: bool = true;

const glt_smoothness: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_spiralIndex(c: vec2<f32>, n: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;
    var n_1: vec2<f32>;
    var k: f32;
    var s: vec2<f32>;
    var l: vec2<f32>;
    var before: f32;
    var along: f32;

    c_1 = c;
    n_1 = n;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e16 = n_1;
    let _e20 = c_1;
    let _e23 = n_1;
    let _e27 = c_1;
    k = min(min(_e11.x, _e13.y), min(((_e16.x - 1f) - _e20.x), ((_e23.y - 1f) - _e27.y)));
    let _e33 = n_1;
    let _e35 = k;
    s = (_e33 - vec2((2f * _e35)));
    let _e40 = c_1;
    let _e41 = k;
    l = (_e40 - vec2(_e41));
    let _e45 = n_1;
    let _e47 = n_1;
    let _e50 = s;
    let _e52 = s;
    before = ((_e45.x * _e47.y) - (_e50.x * _e52.y));
    let _e58 = l;
    if (_e58.y == 0f) {
        let _e62 = l;
        along = _e62.x;
    } else {
        let _e64 = l;
        let _e66 = s;
        if (_e64.x == (_e66.x - 1f)) {
            let _e71 = s;
            let _e75 = l;
            along = ((_e71.x - 1f) + _e75.y);
        } else {
            let _e78 = l;
            let _e80 = s;
            if (_e78.y == (_e80.y - 1f)) {
                let _e86 = s;
                let _e89 = s;
                let _e94 = l;
                along = ((((2f * _e86.x) + _e89.y) - 3f) - _e94.x);
            } else {
                let _e98 = s;
                let _e104 = s;
                let _e110 = l;
                along = (((2f * (_e98.x - 1f)) + (2f * (_e104.y - 1f))) - _e110.y);
            }
        }
    }
    let _e113 = before;
    let _e114 = along;
    return (_e113 + _e114);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: vec2<f32> = vec2<f32>(8f, 6f);
    var c_2: vec2<f32>;
    var count: f32;
    var i: f32;
    var w: f32;
    var o: f32;
    var x: f32;
    var local: f32;
    var m: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var col: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e23 = uv_1;
    let _e26 = uv_1;
    let _e30 = n_2;
    let _e33 = n_2;
    c_2 = min(floor((vec2<f32>(_e23.x, (1f - _e26.y)) * _e30)), (_e33 - vec2(1f)));
    if false {
        {
            let _e42 = c_2;
            c_2 = _e42.yx;
            let _e44 = n_2;
            n_2 = _e44.yx;
        }
    }
    let _e46 = n_2;
    let _e48 = n_2;
    count = (_e46.x * _e48.y);
    let _e52 = c_2;
    let _e53 = n_2;
    let _e54 = glt_spiralIndex(_e52, _e53);
    i = _e54;
    if false {
        let _e58 = count;
        let _e61 = i;
        i = ((_e58 - 1f) - _e61);
    }
    let _e66 = count;
    w = (0.05f * _e66);
    let _e71 = w;
    o = max((0.5f * (1f - _e71)), 0f);
    let _e77 = glt_progress;
    let _e78 = count;
    let _e82 = o;
    let _e85 = w;
    let _e88 = i;
    let _e90 = o;
    x = (((_e77 * (((_e78 - 1f) + (2f * _e82)) + _e85)) - _e88) - _e90);
    let _e93 = w;
    if (_e93 > 0f) {
        let _e97 = w;
        let _e98 = x;
        local = smoothstep(0f, _e97, _e98);
    } else {
        let _e101 = x;
        local = step(0f, _e101);
    }
    let _e104 = local;
    m = _e104;
    let _e106 = m;
    if (_e106 <= 0f) {
        let _e109 = uv_1;
        let _e110 = glt_getFromColor(_e109);
        return _e110;
    }
    let _e111 = m;
    if (_e111 >= 1f) {
        let _e114 = uv_1;
        let _e115 = glt_getToColor(_e114);
        return _e115;
    }
    let _e116 = uv_1;
    let _e117 = glt_getFromColor(_e116);
    a = _e117;
    let _e119 = uv_1;
    let _e120 = glt_getToColor(_e119);
    b = _e120;
    let _e122 = a;
    let _e124 = a;
    let _e126 = (_e122.xyz * _e124.w);
    let _e127 = a;
    let _e133 = b;
    let _e135 = b;
    let _e137 = (_e133.xyz * _e135.w);
    let _e138 = b;
    let _e144 = m;
    col = mix(vec4<f32>(_e126.x, _e126.y, _e126.z, _e127.w), vec4<f32>(_e137.x, _e137.y, _e137.z, _e138.w), vec4(_e144));
    let _e148 = col;
    if (_e148.w > 0f) {
        let _e152 = col;
        let _e154 = col;
        let _e157 = (_e152.xyz / vec3(_e154.w));
        let _e158 = col;
        local_1 = vec4<f32>(_e157.x, _e157.y, _e157.z, _e158.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e167 = local_1;
    return _e167;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
