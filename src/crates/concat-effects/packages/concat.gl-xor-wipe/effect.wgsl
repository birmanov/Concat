// SPDX-License-Identifier: MIT
// XorWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rim: f32 = 0.06f;

const glt_SHARP: f32 = 300f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e7 = x_1;
    x_1 = clamp(_e7, 0f, 1f);
    let _e11 = x_1;
    let _e12 = x_1;
    let _e16 = x_1;
    return ((_e11 * _e12) * (3f - (2f * _e16)));
}

fn glt_seed(i: i32) -> vec2<f32> {
    var i_1: i32;
    var local: vec2<f32>;
    var local_1: vec2<f32>;
    var local_2: vec2<f32>;
    var local_3: vec2<f32>;

    i_1 = i;
    let _e7 = i_1;
    if (_e7 == 0i) {
        local_3 = vec2<f32>(0.3f, 0.38f);
    } else {
        let _e13 = i_1;
        if (_e13 == 1i) {
            local_2 = vec2<f32>(0.74f, 0.62f);
        } else {
            let _e19 = i_1;
            if (_e19 == 2i) {
                local_1 = vec2<f32>(0.52f, 0.18f);
            } else {
                let _e25 = i_1;
                if (_e25 == 3i) {
                    local = vec2<f32>(0.18f, 0.8f);
                } else {
                    local = vec2<f32>(0.86f, 0.22f);
                }
                let _e35 = local;
                local_1 = _e35;
            }
            let _e37 = local_1;
            local_2 = _e37;
        }
        let _e39 = local_2;
        local_3 = _e39;
    }
    let _e41 = local_3;
    return _e41;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec2<f32>;
    var P: vec2<f32>;
    var par: f32 = 1f;
    var shade: f32 = 0f;
    var line: f32 = 0f;
    var i_2: i32 = 0i;
    var S: vec2<f32>;
    var r: f32;
    var d: f32;
    var born: f32;
    var c: f32;
    var k: f32;
    var col: vec4<f32>;
    var env: f32;

    uv_1 = uv;
    let _e7 = glt_ratio;
    a = vec2<f32>(_e7, 1f);
    let _e11 = uv_1;
    let _e12 = a;
    P = (_e11 * _e12);
    loop {
        let _e23 = i_2;
        if !((_e23 < 5i)) {
            break;
        }
        {
            let _e30 = i_2;
            let _e31 = glt_seed(_e30);
            let _e32 = a;
            S = (_e31 * _e32);
            let _e35 = S;
            let _e36 = a;
            let _e37 = S;
            let _e44 = glt_progress;
            let _e45 = i_2;
            let _e52 = glt_ease(((_e44 - (f32(_e45) * 0.12f)) / 0.52f));
            r = (((length(max(_e35, (_e36 - _e37))) + 0.01f) + glt_rim) * _e52);
            let _e55 = r;
            let _e56 = P;
            let _e57 = S;
            d = (_e55 - length((_e56 - _e57)));
            let _e62 = r;
            born = min((_e62 * glt_SHARP), 1f);
            let _e67 = d;
            let _e74 = born;
            c = (clamp(((_e67 * glt_SHARP) + 0.5f), 0f, 1f) * _e74);
            let _e77 = par;
            let _e80 = c;
            par = (_e77 * (1f - (2f * _e80)));
            let _e87 = r;
            let _e92 = d;
            k = (1f - smoothstep(0f, (min(glt_rim, (0.5f * _e87)) + 0.0001f), _e92));
            let _e96 = shade;
            let _e97 = c;
            let _e98 = k;
            let _e100 = k;
            shade = (_e96 + ((_e97 * _e98) * _e100));
            let _e103 = line;
            let _e105 = d;
            let _e113 = born;
            line = (_e103 + (max((1f - ((abs(_e105) * glt_SHARP) * 0.5f)), 0f) * _e113));
        }
        continuing {
            let _e27 = i_2;
            i_2 = (_e27 + 1i);
        }
    }
    let _e116 = uv_1;
    let _e117 = glt_getFromColor(_e116);
    let _e118 = uv_1;
    let _e119 = glt_getToColor(_e118);
    let _e122 = par;
    col = mix(_e117, _e119, vec4((0.5f - (0.5f * _e122))));
    let _e129 = glt_progress;
    let _e132 = glt_progress;
    env = ((4f * _e129) * (1f - _e132));
    let _e136 = col;
    let _e138 = col;
    let _e142 = shade;
    let _e146 = env;
    let _e149 = (_e138.xyz * (1f - ((0.35f * min(_e142, 1f)) * _e146)));
    col.x = _e149.x;
    col.y = _e149.y;
    col.z = _e149.z;
    let _e156 = col;
    let _e158 = col;
    let _e163 = line;
    let _e167 = env;
    let _e170 = mix(_e158.xyz, vec3(1f), vec3(((0.35f * min(_e163, 1f)) * _e167)));
    col.x = _e170.x;
    col.y = _e170.y;
    col.z = _e170.z;
    let _e177 = col;
    return _e177;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
