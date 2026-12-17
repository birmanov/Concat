// SPDX-License-Identifier: MIT
// BandWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bands: i32 = 8i;

const glt_vertical: bool = false;

const glt_smoothness: f32 = 0.02f;

const glt_stagger: f32 = 0.1f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_bandMask(i: f32, n: f32, a: f32, l: f32, s: f32) -> f32 {
    var i_1: f32;
    var n_1: f32;
    var a_1: f32;
    var l_1: f32;
    var s_1: f32;
    var local: f32;
    var k: f32;
    var g: f32 = 0.1f;
    var t: f32;
    var local_1: f32;
    var x: f32;
    var c: f32;

    i_1 = i;
    n_1 = n;
    a_1 = a;
    l_1 = l;
    s_1 = s;
    if glt_vertical {
        let _e18 = i_1;
        local = _e18;
    } else {
        let _e19 = n_1;
        let _e22 = i_1;
        local = ((_e19 - 1f) - _e22);
    }
    let _e25 = local;
    k = _e25;
    let _e32 = glt_progress;
    let _e33 = g;
    let _e34 = k;
    let _e36 = n_1;
    let _e44 = g;
    t = clamp(((_e32 - ((_e33 * _e34) / max((_e36 - 1f), 1f))) / (1f - _e44)), 0f, 1f);
    let _e51 = t;
    let _e52 = t;
    let _e53 = t;
    let _e57 = t;
    t = mix(_e51, ((_e52 * _e53) * (3f - (2f * _e57))), 0.5f);
    let _e63 = i_1;
    if ((_e63 - (floor((_e63 / 2f)) * 2f)) > 0.5f) {
        let _e71 = l_1;
        let _e72 = a_1;
        local_1 = (_e71 - _e72);
    } else {
        let _e74 = a_1;
        local_1 = _e74;
    }
    let _e76 = local_1;
    x = _e76;
    let _e78 = s_1;
    let _e80 = l_1;
    let _e81 = s_1;
    let _e83 = t;
    c = mix(-(_e78), (_e80 + _e81), _e83);
    let _e87 = c;
    let _e88 = s_1;
    let _e90 = c;
    let _e91 = s_1;
    let _e93 = x;
    return (1f - smoothstep((_e87 - _e88), (_e90 + _e91), _e93));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_2: i32;
    var n_2: f32;
    var local_3: f32;
    var along: f32;
    var local_4: f32;
    var across: f32;
    var local_5: f32;
    var l_2: f32;
    var local_6: f32;
    var aaAcross: f32;
    var s_2: f32 = 0.02f;
    var f: f32;
    var i_2: f32;
    var m: f32;
    var fr: f32;
    var edge: f32;
    var local_7: f32;
    var j: f32;
    var a_2: vec4<f32>;
    var b: vec4<f32>;
    var c_1: vec4<f32>;
    var local_8: vec4<f32>;

    uv_1 = uv;
    if false {
        local_2 = 1i;
    } else {
        local_2 = glt_bands;
    }
    let _e15 = local_2;
    n_2 = f32(_e15);
    if glt_vertical {
        let _e18 = uv_1;
        local_3 = _e18.y;
    } else {
        let _e20 = uv_1;
        let _e22 = glt_ratio;
        local_3 = (_e20.x * _e22);
    }
    let _e25 = local_3;
    along = _e25;
    if glt_vertical {
        let _e27 = uv_1;
        local_4 = _e27.x;
    } else {
        let _e29 = uv_1;
        local_4 = _e29.y;
    }
    let _e32 = local_4;
    across = _e32;
    if glt_vertical {
        local_5 = 1f;
    } else {
        let _e35 = glt_ratio;
        local_5 = _e35;
    }
    let _e37 = local_5;
    l_2 = _e37;
    if glt_vertical {
        let _e39 = glt_ratio;
        local_6 = (glt_AA / _e39);
    } else {
        local_6 = glt_AA;
    }
    let _e42 = local_6;
    aaAcross = _e42;
    let _e48 = across;
    let _e49 = n_2;
    f = (_e48 * _e49);
    let _e52 = f;
    let _e55 = n_2;
    i_2 = clamp(floor(_e52), 0f, (_e55 - 1f));
    let _e60 = i_2;
    let _e61 = n_2;
    let _e62 = along;
    let _e63 = l_2;
    let _e64 = s_2;
    let _e65 = glt_bandMask(_e60, _e61, _e62, _e63, _e64);
    m = _e65;
    let _e67 = f;
    let _e68 = i_2;
    fr = (_e67 - _e68);
    let _e71 = fr;
    let _e73 = fr;
    let _e76 = n_2;
    edge = (min(_e71, (1f - _e73)) / _e76);
    let _e79 = edge;
    let _e80 = aaAcross;
    if (_e79 < _e80) {
        {
            let _e82 = fr;
            if (_e82 < 0.5f) {
                let _e85 = i_2;
                local_7 = (_e85 - 1f);
            } else {
                let _e88 = i_2;
                local_7 = (_e88 + 1f);
            }
            let _e92 = local_7;
            let _e94 = n_2;
            j = clamp(_e92, 0f, (_e94 - 1f));
            let _e99 = j;
            let _e100 = n_2;
            let _e101 = along;
            let _e102 = l_2;
            let _e103 = s_2;
            let _e104 = glt_bandMask(_e99, _e100, _e101, _e102, _e103);
            let _e105 = m;
            let _e109 = aaAcross;
            let _e110 = edge;
            m = mix(_e104, _e105, (0.5f + (0.5f * smoothstep(0f, _e109, _e110))));
        }
    }
    let _e115 = m;
    if (_e115 <= 0f) {
        let _e118 = uv_1;
        let _e119 = glt_getFromColor(_e118);
        return _e119;
    }
    let _e120 = m;
    if (_e120 >= 1f) {
        let _e123 = uv_1;
        let _e124 = glt_getToColor(_e123);
        return _e124;
    }
    let _e125 = uv_1;
    let _e126 = glt_getFromColor(_e125);
    a_2 = _e126;
    let _e128 = uv_1;
    let _e129 = glt_getToColor(_e128);
    b = _e129;
    let _e131 = a_2;
    let _e133 = a_2;
    let _e135 = (_e131.xyz * _e133.w);
    let _e136 = a_2;
    let _e142 = b;
    let _e144 = b;
    let _e146 = (_e142.xyz * _e144.w);
    let _e147 = b;
    let _e153 = m;
    c_1 = mix(vec4<f32>(_e135.x, _e135.y, _e135.z, _e136.w), vec4<f32>(_e146.x, _e146.y, _e146.z, _e147.w), vec4(_e153));
    let _e157 = c_1;
    if (_e157.w > 0f) {
        let _e161 = c_1;
        let _e163 = c_1;
        let _e166 = (_e161.xyz / vec3(_e163.w));
        let _e167 = c_1;
        local_8 = vec4<f32>(_e166.x, _e166.y, _e166.z, _e167.w);
    } else {
        local_8 = vec4(0f);
    }
    let _e176 = local_8;
    return _e176;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
