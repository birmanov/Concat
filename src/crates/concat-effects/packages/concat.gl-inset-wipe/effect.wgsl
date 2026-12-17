// SPDX-License-Identifier: MIT
// InsetWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_anchor: vec2<f32> = vec2<f32>(1f, 1f);

const glt_smoothness: f32 = 0f;

const glt_borderWidth: f32 = 0f;

const glt_borderColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_reverse: bool = false;

const glt_AA: f32 = 0.001f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_premultiplied(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c_1;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var an: vec2<f32> = vec2<f32>(1f, 1f);
    var sq: vec2<f32>;
    var ext: vec2<f32>;
    var d: vec2<f32>;
    var s: f32 = 0.001f;
    var bw: f32 = 0f;
    var local: f32;
    var t: f32;
    var p_4: f32;
    var size: vec2<f32>;
    var e: f32;
    var local_1: vec4<f32>;
    var inside: vec4<f32>;
    var local_2: vec4<f32>;
    var c_2: vec4<f32>;
    var m: f32;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b = _e15;
    let _e31 = glt_ratio;
    sq = vec2<f32>(_e31, 1f);
    let _e35 = an;
    let _e37 = an;
    let _e41 = sq;
    ext = (max(_e35, (vec2(1f) - _e37)) * _e41);
    let _e44 = uv_1;
    let _e45 = an;
    let _e48 = sq;
    d = (abs((_e44 - _e45)) * _e48);
    if glt_reverse {
        let _e60 = glt_progress;
        local = (1f - _e60);
    } else {
        let _e62 = glt_progress;
        local = _e62;
    }
    let _e64 = local;
    t = _e64;
    let _e66 = t;
    let _e67 = t;
    let _e68 = t;
    let _e72 = t;
    p_4 = mix(_e66, ((_e67 * _e68) * (3f - (2f * _e72))), 0.3f);
    let _e79 = p_4;
    let _e80 = ext;
    let _e82 = bw;
    let _e83 = s;
    let _e86 = s;
    let _e87 = p_4;
    size = ((_e79 * _e80) + vec2(mix(-((_e82 + _e83)), _e86, _e87)));
    let _e92 = d;
    let _e94 = size;
    let _e97 = d;
    let _e99 = size;
    e = max((_e92.x - _e94.x), (_e97.y - _e99.y));
    if glt_reverse {
        let _e104 = a;
        local_1 = _e104;
    } else {
        let _e105 = b;
        local_1 = _e105;
    }
    let _e107 = local_1;
    inside = _e107;
    if glt_reverse {
        let _e109 = b;
        local_2 = _e109;
    } else {
        let _e110 = a;
        local_2 = _e110;
    }
    let _e112 = local_2;
    let _e113 = glt_premultiplied(_e112);
    c_2 = _e113;
    let _e115 = bw;
    if (_e115 > 0f) {
        {
            let _e119 = bw;
            let _e120 = s;
            let _e122 = bw;
            let _e123 = s;
            let _e125 = e;
            m = (1f - smoothstep((_e119 - _e120), (_e122 + _e123), _e125));
            let _e129 = glt_premultiplied(glt_borderColor);
            let _e130 = m;
            let _e132 = c_2;
            let _e139 = m;
            c_2 = ((_e129 * _e130) + (_e132 * (1f - (1f * _e139))));
        }
    }
    let _e144 = c_2;
    let _e145 = inside;
    let _e146 = glt_premultiplied(_e145);
    let _e148 = s;
    let _e150 = s;
    let _e151 = e;
    c_2 = mix(_e144, _e146, vec4((1f - smoothstep(-(_e148), _e150, _e151))));
    let _e156 = c_2;
    if (_e156.w > 0f) {
        let _e160 = c_2;
        let _e162 = c_2;
        let _e165 = (_e160.xyz / vec3(_e162.w));
        let _e166 = c_2;
        local_3 = vec4<f32>(_e165.x, _e165.y, _e165.z, _e166.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e175 = local_3;
    return _e175;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
