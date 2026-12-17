// SPDX-License-Identifier: MIT
// Venn from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tint: f32 = 0.65f;

const glt_color1_: vec4<f32> = vec4<f32>(1f, 0.25f, 0.6f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(0.2f, 0.95f, 0.5f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.3f, 0.45f, 1f, 1f);

const glt_AA: f32 = 0.003f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e10 = t_1;
    t_1 = clamp(_e10, 0f, 1f);
    let _e14 = t_1;
    let _e15 = t_1;
    let _e19 = t_1;
    return ((_e14 * _e15) * (3f - (2f * _e19)));
}

fn glt_back(t_2: f32) -> f32 {
    var t_3: f32;

    t_3 = t_2;
    let _e10 = t_3;
    t_3 = (clamp(_e10, 0f, 1f) - 1f);
    let _e17 = t_3;
    let _e18 = t_3;
    let _e21 = t_3;
    return (1f + ((_e17 * _e18) * ((2.6f * _e21) + 1.6f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: vec2<f32>;
    var sc: f32;
    var t_4: f32;
    var cover: f32;
    var w: f32;
    var spread: f32;
    var a: vec4<f32>;
    var inter: f32 = -1000f;
    var i: i32 = 0i;
    var f: f32;
    var r: f32;
    var an: f32;
    var d: f32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e14 = glt_ratio;
    p_4 = ((_e10 - vec2(0.5f)) * vec2<f32>(_e14, 1f));
    let _e19 = glt_ratio;
    sc = min(_e19, 1f);
    let _e23 = glt_progress;
    t_4 = _e23;
    let _e26 = glt_ratio;
    cover = ((0.5f * length(vec2<f32>(_e26, 1f))) + 0.006f);
    let _e36 = t_4;
    w = clamp(((_e36 - 0.4f) / 0.6f), 0f, 1f);
    let _e47 = t_4;
    let _e52 = glt_ease(((_e47 - 0.12f) / 0.45f));
    let _e54 = sc;
    let _e57 = w;
    spread = ((mix(0.3f, 0.17f, _e52) * _e54) * (1f - _e57));
    let _e61 = uv_1;
    let _e62 = glt_getFromColor(_e61);
    a = _e62;
    loop {
        let _e69 = i;
        if !((_e69 < 3i)) {
            break;
        }
        {
            let _e76 = i;
            f = f32(_e76);
            let _e80 = sc;
            let _e82 = t_4;
            let _e84 = f;
            let _e89 = glt_back(((_e82 - (0.06f * _e84)) / 0.22f));
            let _e95 = cover;
            let _e96 = w;
            r = mix((((0.26f * _e80) * _e89) - 0.006f), _e95, pow(_e96, 2.5f));
            let _e103 = f;
            let _e106 = t_4;
            an = ((1.5708f + (2.0944f * _e103)) + _e106);
            let _e109 = p_4;
            let _e110 = spread;
            let _e111 = an;
            let _e113 = an;
            let _e119 = r;
            d = (length((_e109 - (_e110 * vec2<f32>(cos(_e111), sin(_e113))))) - _e119);
            let _e122 = i;
            if (_e122 == 0i) {
                local_1 = glt_color1_;
            } else {
                let _e125 = i;
                if (_e125 == 1i) {
                    local = glt_color2_;
                } else {
                    local = glt_color3_;
                }
                let _e129 = local;
                local_1 = _e129;
            }
            let _e131 = local_1;
            col = _e131;
            let _e133 = a;
            let _e135 = a;
            let _e137 = col;
            let _e141 = a;
            let _e151 = col;
            let _e157 = d;
            let _e162 = mix(_e135.xyz, (_e137.xyz * (0.25f + (0.75f * dot(_e141.xyz, vec3<f32>(0.3f, 0.55f, 0.15f))))), vec3(((glt_tint * _e151.w) * (1f - smoothstep(-0.003f, glt_AA, _e157)))));
            a.x = _e162.x;
            a.y = _e162.y;
            a.z = _e162.z;
            let _e169 = inter;
            let _e170 = d;
            inter = max(_e169, _e170);
        }
        continuing {
            let _e73 = i;
            i = (_e73 + 1i);
        }
    }
    let _e172 = a;
    let _e173 = uv_1;
    let _e174 = glt_getToColor(_e173);
    let _e178 = inter;
    return mix(_e172, _e174, vec4((1f - smoothstep(-0.003f, glt_AA, _e178))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
