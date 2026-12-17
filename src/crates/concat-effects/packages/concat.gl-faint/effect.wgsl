// SPDX-License-Identifier: MIT
// Faint from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_separation: f32 = 0.07f;

const glt_blur: f32 = 0.6f;

const glt_color: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_TAPS: i32 = 8i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_image(uv: vec2<f32>, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var incoming_1: bool;
    var local: vec4<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    incoming_1 = incoming;
    let _e11 = incoming_1;
    if _e11 {
        let _e12 = uv_1;
        let _e13 = glt_mirror(_e12);
        let _e14 = glt_getToColor(_e13);
        local = _e14;
    } else {
        let _e15 = uv_1;
        let _e16 = glt_mirror(_e15);
        let _e17 = glt_getFromColor(_e16);
        local = _e17;
    }
    let _e19 = local;
    c = _e19;
    let _e21 = c;
    let _e23 = c;
    let _e25 = (_e21.xyz * _e23.w);
    let _e26 = c;
    return vec4<f32>(_e25.x, _e25.y, _e25.z, _e26.w);
}

fn glt_soft(uv_2: vec2<f32>, r: f32, incoming_2: bool) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var r_1: f32;
    var incoming_3: bool;
    var s: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var k: f32;
    var a: f32;

    uv_3 = uv_2;
    r_1 = r;
    incoming_3 = incoming_2;
    loop {
        let _e18 = i;
        if !((_e18 < glt_TAPS)) {
            break;
        }
        {
            let _e24 = i;
            k = (f32(_e24) + 0.5f);
            let _e30 = k;
            a = (2.39996f * _e30);
            let _e33 = s;
            let _e34 = uv_3;
            let _e35 = k;
            let _e40 = a;
            let _e42 = glt_ratio;
            let _e44 = a;
            let _e48 = r_1;
            let _e51 = incoming_3;
            let _e52 = glt_image((_e34 + ((sqrt((_e35 / 8f)) * vec2<f32>((cos(_e40) / _e42), sin(_e44))) * _e48)), _e51);
            s = (_e33 + _e52);
        }
        continuing {
            let _e21 = i;
            i = (_e21 + 1i);
        }
    }
    let _e54 = s;
    return (_e54 / vec4(8f));
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var p_4: f32;
    var incoming_4: bool;
    var local_1: f32;
    var a_1: f32;
    var local_2: f32;
    var g: f32;
    var closing: f32;
    var sway: f32;
    var off: vec2<f32>;
    var r_2: f32;
    var q: vec2<f32>;
    var d: f32;
    var R: f32;
    var v_2: f32;
    var c_1: vec4<f32>;
    var w: f32;
    var other: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var lum: f32;

    uv_5 = uv_4;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e11 = p_4;
    incoming_4 = (_e11 >= 0.5f);
    let _e15 = incoming_4;
    if _e15 {
        let _e18 = p_4;
        local_1 = (2f - (2f * _e18));
    } else {
        let _e22 = p_4;
        local_1 = (2f * _e22);
    }
    let _e25 = local_1;
    a_1 = _e25;
    let _e27 = incoming_4;
    if _e27 {
        let _e28 = a_1;
        let _e29 = a_1;
        local_2 = (_e28 * sqrt(_e29));
    } else {
        let _e32 = a_1;
        local_2 = _e32;
    }
    let _e34 = local_2;
    g = _e34;
    let _e36 = g;
    let _e38 = g;
    closing = (_e36 - (sin((12.566371f * _e38)) / 12.566371f));
    let _e46 = p_4;
    sway = sin(((9f * _e46) + 1.3f));
    let _e54 = a_1;
    let _e59 = sway;
    let _e64 = glt_ratio;
    off = (((glt_separation * smoothstep(0f, 0.5f, _e54)) * vec2<f32>(1f, (0.25f * _e59))) * vec2<f32>((1f / _e64), 1f));
    let _e73 = a_1;
    r_2 = (0.018000001f * _e73);
    let _e76 = uv_5;
    let _e80 = glt_ratio;
    q = ((_e76 - vec2(0.5f)) * vec2<f32>(_e80, 1f));
    let _e85 = q;
    let _e88 = glt_ratio;
    d = (length(_e85) / (0.5f * length(vec2<f32>(_e88, 1f))));
    let _e97 = closing;
    R = mix(1.8f, 0.05f, _e97);
    let _e101 = R;
    let _e105 = R;
    let _e108 = d;
    v_2 = smoothstep(((0.6f * _e101) - 0.02f), (_e105 + 0.001f), _e108);
    let _e111 = v_2;
    if (_e111 >= 1f) {
        return glt_color;
    }
    let _e115 = a_1;
    if (_e115 <= 0f) {
        let _e118 = uv_5;
        let _e119 = incoming_4;
        let _e120 = glt_image(_e118, _e119);
        c_1 = _e120;
    } else {
        {
            let _e122 = uv_5;
            let _e123 = off;
            let _e125 = r_2;
            let _e126 = incoming_4;
            let _e127 = glt_soft((_e122 + _e123), _e125, _e126);
            let _e128 = uv_5;
            let _e129 = off;
            let _e131 = r_2;
            let _e132 = incoming_4;
            let _e133 = glt_soft((_e128 - _e129), _e131, _e132);
            c_1 = (0.5f * (_e127 + _e133));
            let _e138 = p_4;
            w = smoothstep(0.46f, 0.54f, _e138);
            let _e141 = w;
            let _e144 = w;
            if ((_e141 > 0f) && (_e144 < 1f)) {
                {
                    let _e149 = uv_5;
                    let _e150 = off;
                    let _e152 = r_2;
                    let _e153 = incoming_4;
                    let _e155 = glt_soft((_e149 + _e150), _e152, !(_e153));
                    let _e156 = uv_5;
                    let _e157 = off;
                    let _e159 = r_2;
                    let _e160 = incoming_4;
                    let _e162 = glt_soft((_e156 - _e157), _e159, !(_e160));
                    other = (0.5f * (_e155 + _e162));
                    let _e166 = incoming_4;
                    if _e166 {
                        let _e167 = other;
                        let _e168 = c_1;
                        let _e169 = w;
                        local_3 = mix(_e167, _e168, vec4(_e169));
                    } else {
                        let _e172 = c_1;
                        let _e173 = other;
                        let _e174 = w;
                        local_3 = mix(_e172, _e173, vec4(_e174));
                    }
                    let _e178 = local_3;
                    c_1 = _e178;
                }
            }
        }
    }
    let _e179 = c_1;
    if (_e179.w > 0f) {
        let _e183 = c_1;
        let _e185 = c_1;
        let _e188 = (_e183.xyz / vec3(_e185.w));
        let _e189 = c_1;
        local_4 = vec4<f32>(_e188.x, _e188.y, _e188.z, _e189.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e198 = local_4;
    c_1 = _e198;
    let _e199 = c_1;
    lum = dot(_e199.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e207 = c_1;
    let _e209 = c_1;
    let _e211 = lum;
    let _e214 = a_1;
    let _e220 = a_1;
    let _e223 = (mix(_e209.xyz, vec3(_e211), vec3((0.5f * _e214))) * (1f - (0.3f * _e220)));
    c_1.x = _e223.x;
    c_1.y = _e223.y;
    c_1.z = _e223.z;
    let _e230 = c_1;
    let _e231 = v_2;
    return mix(_e230, glt_color, vec4(_e231));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
