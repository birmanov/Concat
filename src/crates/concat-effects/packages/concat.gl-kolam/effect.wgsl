// SPDX-License-Identifier: MIT
// Kolam from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dots: f32 = 7f;

const glt_curl: f32 = 0.2f;

const glt_wobble: f32 = 0.06f;

const glt_flour: vec4<f32> = vec4<f32>(0.97f, 0.95f, 0.9f, 1f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e10 = n_1;
    n_1 = fract((_e10 * 0.1031f));
    let _e14 = n_1;
    let _e15 = n_1;
    n_1 = (_e14 * (_e15 + 33.33f));
    let _e19 = n_1;
    let _e20 = n_1;
    let _e21 = n_1;
    n_1 = (_e19 * (_e20 + _e21));
    let _e24 = n_1;
    return fract(_e24);
}

fn glt_hash21_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    q = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = q;
    let _e18 = q;
    let _e19 = q;
    q = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = q;
    let _e29 = q;
    let _e32 = q;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_strands(u: f32, v: f32, L: f32, fam: f32, p_6: f32, aa: f32) -> vec3<f32> {
    var u_1: f32;
    var v_1: f32;
    var L_1: f32;
    var fam_1: f32;
    var p_7: f32;
    var aa_1: f32;
    var sd: f32 = 1000f;
    var k0_: f32;
    var full: f32 = 0.82f;
    var swell: f32;
    var i: i32 = -2i;
    var k: f32;
    var local: f32;
    var sg: f32;
    var h: f32;
    var off: f32;
    var slope: f32;
    var d: f32;
    var t0_: f32;
    var head: f32;
    var behind: f32;
    var w: f32;

    u_1 = u;
    v_1 = v;
    L_1 = L;
    fam_1 = fam;
    p_7 = p_6;
    aa_1 = aa;
    let _e22 = u_1;
    k0_ = floor(_e22);
    let _e31 = full;
    let _e34 = p_7;
    swell = (_e31 * smoothstep(0.25f, 1f, _e34));
    loop {
        let _e41 = i;
        if !((_e41 <= 2i)) {
            break;
        }
        {
            let _e48 = k0_;
            let _e49 = i;
            k = (_e48 + f32(_e49));
            let _e53 = k;
            if ((_e53 - (floor((_e53 / 2f)) * 2f)) < 0.5f) {
                local = 1f;
            } else {
                local = -1f;
            }
            let _e65 = local;
            sg = _e65;
            let _e67 = k;
            let _e70 = fam_1;
            let _e74 = glt_hash11_(((_e67 * 7.13f) + (_e70 * 91.7f)));
            h = _e74;
            let _e76 = sg;
            let _e78 = v_1;
            let _e82 = v_1;
            let _e85 = h;
            let _e91 = v_1;
            let _e94 = k;
            off = (((glt_curl * _e76) * cos((glt_PI * _e78))) + ((glt_wobble * sin(((_e82 * 1.9f) + (_e85 * 6.283f)))) * sin(((_e91 * 0.7f) + _e94))));
            let _e103 = v_1;
            slope = (0.62831855f * sin((glt_PI * _e103)));
            let _e108 = u_1;
            let _e109 = k;
            let _e112 = off;
            let _e117 = slope;
            let _e118 = slope;
            d = (abs((_e108 - ((_e109 + 0.5f) + _e112))) / sqrt((1f + (_e117 * _e118))));
            let _e126 = h;
            let _e129 = fam_1;
            t0_ = ((0.02f + (0.3f * _e126)) + (_e129 * 0.05f));
            let _e134 = L_1;
            let _e138 = L_1;
            let _e141 = t0_;
            let _e142 = t0_;
            let _e145 = p_7;
            head = mix((-(_e134) - 0.6f), (_e138 + 0.6f), smoothstep(_e141, (_e142 + 0.3f), _e145));
            let _e149 = head;
            let _e150 = sg;
            let _e151 = v_1;
            behind = (_e149 - (_e150 * _e151));
            let _e156 = swell;
            let _e160 = behind;
            w = (max(0.07f, _e156) * smoothstep(0f, 0.5f, _e160));
            let _e164 = w;
            let _e165 = full;
            let _e168 = p_7;
            w = max(_e164, (_e165 * smoothstep(0.9f, 1f, _e168)));
            let _e172 = sd;
            let _e173 = d;
            let _e174 = w;
            let _e180 = w;
            sd = min(_e172, ((_e173 - _e174) + (4f * (1f - smoothstep(0f, 0.02f, _e180)))));
        }
        continuing {
            let _e45 = i;
            i = (_e45 + 1i);
        }
    }
    let _e189 = aa_1;
    let _e192 = sd;
    let _e198 = aa_1;
    let _e200 = sd;
    let _e207 = sd;
    return vec3<f32>((1f - smoothstep((-2f * _e189), 0f, _e192)), (1f - smoothstep(0f, (0.045f + _e198), abs(_e200))), (1f - smoothstep(0f, 0.12f, _e207)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_1: vec2<f32>;
    var u_2: f32;
    var v_2: f32;
    var L_2: f32;
    var aa_2: f32 = 0.0119f;
    var a: vec3<f32>;
    var b: vec3<f32>;
    var band: f32;
    var rim: f32;
    var c: vec4<f32>;
    var fade: f32;
    var grain: f32;
    var rimA: f32;
    var g: vec2<f32>;
    var dotA: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e14 = glt_ratio;
    q_1 = (((_e10 - vec2(0.5f)) * vec2<f32>(_e14, 1f)) * glt_dots);
    let _e20 = q_1;
    let _e22 = q_1;
    u_2 = (((_e20.x + _e22.y) * 0.70710677f) + 0.5f);
    let _e30 = q_1;
    let _e32 = q_1;
    v_2 = (((_e30.x - _e32.y) * 0.70710677f) + 0.5f);
    let _e41 = glt_ratio;
    L_2 = (((((0.5f * _e41) + 0.5f) * glt_dots) * 0.70710677f) + 1f);
    let _e55 = u_2;
    let _e56 = v_2;
    let _e57 = L_2;
    let _e59 = glt_progress;
    let _e60 = aa_2;
    let _e61 = glt_strands(_e55, _e56, _e57, 0f, _e59, _e60);
    a = _e61;
    let _e63 = v_2;
    let _e64 = u_2;
    let _e65 = L_2;
    let _e67 = glt_progress;
    let _e68 = aa_2;
    let _e69 = glt_strands(_e63, _e64, _e65, 1f, _e67, _e68);
    b = _e69;
    let _e71 = a;
    let _e73 = b;
    band = max(_e71.x, _e73.x);
    let _e77 = a;
    let _e80 = b;
    let _e84 = b;
    let _e87 = a;
    rim = max((_e77.y * (1f - _e80.x)), (_e84.y * (1f - _e87.x)));
    let _e93 = uv_1;
    let _e94 = glt_getFromColor(_e93);
    let _e95 = uv_1;
    let _e96 = glt_getToColor(_e95);
    let _e97 = band;
    c = mix(_e94, _e96, vec4(_e97));
    let _e104 = glt_progress;
    fade = (1f - smoothstep(0.85f, 1f, _e104));
    let _e108 = c;
    let _e110 = c;
    let _e120 = a;
    let _e122 = b;
    let _e127 = band;
    let _e130 = fade;
    let _e133 = (_e110.xyz * (1f - (((0.25f * max(_e120.z, _e122.z)) * (1f - _e127)) * _e130)));
    c.x = _e133.x;
    c.y = _e133.y;
    c.z = _e133.z;
    let _e140 = uv_1;
    let _e141 = glt_ratio;
    let _e148 = glt_hash21_(floor(((_e140 * vec2<f32>(_e141, 1f)) * 300f)));
    grain = _e148;
    let _e150 = rim;
    let _e153 = grain;
    let _e157 = fade;
    rimA = ((_e150 * (0.55f + (0.45f * _e153))) * _e157);
    let _e160 = u_2;
    let _e161 = v_2;
    let _e165 = u_2;
    let _e166 = v_2;
    g = (fract(vec2<f32>(_e160, _e161)) - step(vec2(0.5f), fract(vec2<f32>(_e165, _e166))));
    let _e176 = g;
    let _e182 = glt_progress;
    dotA = ((1f - smoothstep(0.07f, 0.1f, length(_e176))) * smoothstep(0f, 0.12f, _e182));
    let _e186 = dotA;
    let _e189 = grain;
    let _e193 = band;
    dotA = (_e186 * ((0.6f + (0.4f * _e189)) * (1f - _e193)));
    let _e197 = c;
    let _e204 = c;
    let _e213 = rimA;
    let _e214 = dotA;
    return mix(_e197, vec4<f32>(0.97f, 0.95f, 0.9f, max(_e204.w, 1f)), vec4((max(_e213, _e214) * 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
