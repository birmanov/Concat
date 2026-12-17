// SPDX-License-Identifier: MIT
// TwinDragons from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 120f;

const glt_vividness: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_vivid(c: vec4<f32>, k: f32) -> vec4<f32> {
    var c_1: vec4<f32>;
    var k_1: f32;
    var g: f32;

    c_1 = c;
    k_1 = k;
    let _e9 = c_1;
    g = dot(_e9.xyz, vec3(0.333f));
    let _e15 = g;
    let _e16 = c_1;
    let _e18 = g;
    let _e22 = k_1;
    let _e32 = clamp((vec3(_e15) + ((_e16.xyz - vec3(_e18)) * (1f + (glt_vividness * _e22)))), vec3(0f), vec3(1f));
    let _e33 = c_1;
    return vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w);
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_dragon(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec2<f32>;
    var z: vec2<f32>;
    var u: f32;
    var pw: vec2<f32> = vec2<f32>(1f, 0f);
    var mid: vec2<f32> = vec2(0.5f);
    var q: vec2<f32>;
    var low: f32 = 0f;
    var size: f32 = 1f;
    var l: i32 = 0i;
    var d: f32;
    var base: vec2<f32>;
    var late: bool;
    var local: vec4<f32>;
    var c_2: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    a = vec2<f32>(_e7, 1f);
    let _e11 = uv_1;
    let _e15 = a;
    z = floor((((_e11 - vec2(0.5f)) * _e15) * glt_cells));
    let _e20 = glt_progress;
    let _e22 = glt_progress;
    u = min(_e20, (1f - _e22));
    let _e33 = uv_1;
    q = _e33;
    loop {
        let _e41 = l;
        if !((_e41 < 11i)) {
            break;
        }
        {
            let _e48 = z;
            let _e50 = z;
            let _e52 = (_e48.x + _e50.y);
            d = (_e52 - (floor((_e52 / 2f)) * 2f));
            let _e59 = z;
            let _e61 = d;
            let _e63 = z;
            let _e66 = z;
            let _e68 = z;
            let _e71 = d;
            z = (vec2<f32>(((_e59.x - _e61) + _e63.y), ((_e66.y - _e68.x) + _e71)) * 0.5f);
            let _e76 = low;
            let _e77 = d;
            let _e78 = size;
            low = (_e76 + (_e77 * _e78));
            let _e81 = size;
            size = (_e81 * 2f);
            let _e84 = mid;
            let _e86 = pw;
            mid = (_e84 + (0.5f * _e86));
            let _e89 = pw;
            let _e91 = pw;
            let _e94 = pw;
            let _e96 = pw;
            pw = vec2<f32>((_e89.x - _e91.y), (_e94.x + _e96.y));
            let _e100 = z;
            let _e102 = pw;
            let _e105 = z;
            let _e107 = pw;
            let _e111 = z;
            let _e113 = pw;
            let _e116 = z;
            let _e118 = pw;
            base = vec2<f32>(((_e100.x * _e102.x) - (_e105.y * _e107.y)), ((_e111.x * _e113.y) + (_e116.y * _e118.x)));
            let _e124 = u;
            let _e127 = l;
            let _e133 = l;
            let _e137 = low;
            let _e139 = size;
            if (_e124 > ((0.014f + (0.034f * f32(_e127))) + (((0.03f + (0.006f * f32(_e133))) * _e137) / _e139))) {
                let _e143 = base;
                let _e144 = mid;
                let _e149 = a;
                let _e154 = glt_fold(((((_e143 + _e144) / vec2(120f)) / _e149) + vec2(0.5f)));
                q = _e154;
            }
        }
        continuing {
            let _e45 = l;
            l = (_e45 + 1i);
        }
    }
    let _e155 = glt_progress;
    let _e158 = low;
    let _e162 = size;
    late = (_e155 > (0.44f + ((0.12f * (_e158 + 0.5f)) / _e162)));
    let _e167 = late;
    if _e167 {
        let _e168 = q;
        let _e169 = glt_getToColor(_e168);
        local = _e169;
    } else {
        let _e170 = q;
        let _e171 = glt_getFromColor(_e170);
        local = _e171;
    }
    let _e173 = local;
    let _e176 = u;
    let _e178 = glt_vivid(_e173, smoothstep(0f, 0.35f, _e176));
    c_2 = _e178;
    let _e180 = c_2;
    let _e182 = c_2;
    let _e184 = (_e180.xyz * _e182.w);
    let _e185 = c_2;
    return vec4<f32>(_e184.x, _e184.y, _e184.z, _e185.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var e: vec2<f32>;
    var s: vec4<f32>;

    uv_3 = uv_2;
    let _e8 = glt_ratio;
    let _e15 = glt_progress;
    let _e17 = glt_progress;
    e = ((vec2(0.0011f) / vec2<f32>(_e8, 1f)) * smoothstep(0f, 0.1f, min(_e15, (1f - _e17))));
    let _e23 = uv_3;
    let _e24 = e;
    let _e30 = glt_dragon((_e23 + (_e24 * vec2<f32>(0.5f, 1f))));
    let _e31 = uv_3;
    let _e32 = e;
    let _e39 = glt_dragon((_e31 + (_e32 * vec2<f32>(-1f, 0.5f))));
    let _e41 = uv_3;
    let _e42 = e;
    let _e48 = glt_dragon((_e41 - (_e42 * vec2<f32>(0.5f, 1f))));
    let _e50 = uv_3;
    let _e51 = e;
    let _e58 = glt_dragon((_e50 - (_e51 * vec2<f32>(-1f, 0.5f))));
    s = (((_e30 + _e39) + _e48) + _e58);
    let _e61 = s;
    let _e63 = s;
    let _e68 = (_e61.xyz / vec3(max(_e63.w, 0.00001f)));
    let _e70 = s;
    return vec4<f32>(_e68.x, _e68.y, _e68.z, (0.25f * _e70.w));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
