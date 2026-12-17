// SPDX-License-Identifier: MIT
// ToneBurst from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_color1_: vec4<f32> = vec4<f32>(1f, 0.86f, 0.3f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(1f, 0.42f, 0.3f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.86f, 0.16f, 0.5f, 1f);

const glt_color4_: vec4<f32> = vec4<f32>(0.36f, 0.16f, 0.62f, 1f);

const glt_color5_: vec4<f32> = vec4<f32>(0.1f, 0.5f, 0.75f, 1f);

const glt_spread: f32 = 0.3f;

const glt_softness: f32 = 0.03f;

const glt_SPOTS: i32 = 7i;

const glt_TAPS: i32 = 16i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    return dot(_e14.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e16 = p_5;
    let _e18 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e16 - (floor((_e16 / _e18)) * _e18)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e17 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e17)) + vec2(0.4f)));
}

fn glt_pixel(p_6: vec2<f32>, incoming: bool) -> vec4<f32> {
    var p_7: vec2<f32>;
    var incoming_1: bool;
    var local: vec4<f32>;

    p_7 = p_6;
    incoming_1 = incoming;
    let _e16 = incoming_1;
    if _e16 {
        let _e17 = p_7;
        let _e18 = glt_getToColor(_e17);
        local = _e18;
    } else {
        let _e19 = p_7;
        let _e20 = glt_getFromColor(_e19);
        local = _e20;
    }
    let _e22 = local;
    return _e22;
}

fn glt_delay(uv: vec2<f32>, here: vec4<f32>, incoming_2: bool, sharp: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var here_1: vec4<f32>;
    var incoming_3: bool;
    var sharp_1: f32;
    var k: vec2<f32>;
    var tone: array<vec2<f32>, 7>;
    var stats: vec3<f32> = vec3<f32>(0f, 0f, 0.0001f);
    var i_2: i32 = 0i;
    var c_2: vec4<f32>;
    var mean: f32;
    var dev: f32;
    var light: vec3<f32> = vec3<f32>(0.00005f, 0.00005f, 0.0001f);
    var broad: vec2<f32>;
    var i_3: i32 = 0i;
    var d: vec2<f32>;
    var y: f32;
    var grain: f32 = 0f;
    var l: f32;
    var acc: vec3<f32>;
    var i_4: i32 = 0i;
    var q: f32;
    var a: f32;
    var c_3: vec4<f32>;
    var near: vec2<f32>;
    var i_5: i32 = 0i;
    var d_1: f32;
    var c_4: vec2<f32>;
    var far: f32;
    var w: f32;
    var dark: f32;

    uv_1 = uv;
    here_1 = here;
    incoming_3 = incoming_2;
    sharp_1 = sharp;
    let _e20 = glt_ratio;
    k = vec2<f32>(_e20, 1f);
    loop {
        let _e32 = i_2;
        if !((_e32 < glt_SPOTS)) {
            break;
        }
        {
            let _e38 = i_2;
            let _e39 = glt_spot(_e38);
            let _e40 = incoming_3;
            let _e41 = glt_pixel(_e39, _e40);
            c_2 = _e41;
            let _e43 = i_2;
            let _e45 = c_2;
            let _e46 = glt_luma(_e45);
            let _e47 = c_2;
            tone[_e43] = vec2<f32>(_e46, _e47.w);
            let _e50 = stats;
            let _e51 = i_2;
            let _e53 = tone[_e51];
            let _e55 = i_2;
            let _e57 = tone[_e55];
            let _e59 = i_2;
            let _e61 = tone[_e59];
            let _e66 = c_2;
            stats = (_e50 + (vec3<f32>(_e53.x, (_e57.x * _e61.x), 1f) * _e66.w));
        }
        continuing {
            let _e35 = i_2;
            i_2 = (_e35 + 1i);
        }
    }
    let _e70 = stats;
    let _e72 = stats;
    mean = (_e70.x / _e72.z);
    let _e76 = stats;
    let _e78 = stats;
    let _e81 = mean;
    let _e82 = mean;
    dev = (sqrt(max(((_e76.y / _e78.z) - (_e81 * _e82)), 0f)) + 0.02f);
    let _e102 = mean;
    broad = (vec2<f32>(_e102, 1f) * 0.001f);
    loop {
        let _e110 = i_3;
        if !((_e110 < glt_SPOTS)) {
            break;
        }
        {
            let _e116 = uv_1;
            let _e117 = i_3;
            let _e118 = glt_spot(_e117);
            let _e120 = k;
            d = ((_e116 - _e118) * _e120);
            let _e123 = broad;
            let _e124 = i_3;
            let _e126 = tone[_e124];
            let _e130 = i_3;
            let _e132 = tone[_e130];
            let _e137 = d;
            let _e138 = d;
            broad = (_e123 + ((vec2<f32>(_e126.x, 1f) * _e132.y) * exp((-22f * dot(_e137, _e138)))));
            let _e144 = light;
            let _e145 = i_3;
            let _e146 = glt_spot(_e145);
            let _e151 = i_3;
            let _e153 = tone[_e151];
            let _e157 = i_3;
            let _e159 = tone[_e157];
            let _e161 = mean;
            let _e164 = dev;
            light = (_e144 + ((vec3<f32>(_e146.x, _e146.y, 1f) * _e153.y) * exp(((2.5f * (_e159.x - _e161)) / _e164))));
        }
        continuing {
            let _e113 = i_3;
            i_3 = (_e113 + 1i);
        }
    }
    let _e169 = mean;
    let _e171 = broad;
    let _e173 = broad;
    let _e176 = mean;
    y = (_e169 + (1.4f * ((_e171.x / _e173.y) - _e176)));
    let _e183 = sharp_1;
    if (_e183 > 0f) {
        {
            let _e186 = here_1;
            let _e187 = glt_luma(_e186);
            l = _e187;
            let _e189 = l;
            let _e190 = l;
            let _e191 = l;
            let _e195 = here_1;
            acc = ((vec3<f32>(_e189, (_e190 * _e191), 1f) * _e195.w) + vec3<f32>(0f, 0f, 0.0001f));
            loop {
                let _e206 = i_4;
                if !((_e206 < glt_TAPS)) {
                    break;
                }
                {
                    let _e212 = i_4;
                    q = ((f32(_e212) + 0.5f) / 16f);
                    let _e221 = i_4;
                    a = (2.399963f * f32(_e221));
                    let _e225 = uv_1;
                    let _e226 = q;
                    let _e229 = a;
                    let _e231 = a;
                    let _e235 = k;
                    let _e238 = glt_fold((_e225 + (((glt_softness * sqrt(_e226)) * vec2<f32>(cos(_e229), sin(_e231))) / _e235)));
                    let _e239 = incoming_3;
                    let _e240 = glt_pixel(_e238, _e239);
                    c_3 = _e240;
                    let _e242 = c_3;
                    let _e243 = glt_luma(_e242);
                    l = _e243;
                    let _e244 = acc;
                    let _e245 = l;
                    let _e246 = l;
                    let _e247 = l;
                    let _e251 = c_3;
                    let _e256 = q;
                    acc = (_e244 + ((vec3<f32>(_e245, (_e246 * _e247), 1f) * _e251.w) * (1f - (0.7f * _e256))));
                }
                continuing {
                    let _e209 = i_4;
                    i_4 = (_e209 + 1i);
                }
            }
            let _e261 = acc;
            let _e263 = acc;
            l = (_e261.x / _e263.z);
            let _e266 = sharp_1;
            let _e267 = acc;
            let _e269 = acc;
            let _e272 = l;
            let _e273 = l;
            let _e280 = dev;
            grain = ((_e266 * sqrt(max(((_e267.y / _e269.z) - (_e272 * _e273)), 0f))) / _e280);
            let _e282 = l;
            near = (vec2<f32>(_e282, 1f) * 0.02f);
            loop {
                let _e290 = i_5;
                if !((_e290 < glt_SPOTS)) {
                    break;
                }
                {
                    let _e296 = i_5;
                    let _e298 = tone[_e296];
                    let _e300 = l;
                    let _e302 = dev;
                    d_1 = ((_e298.x - _e300) / _e302);
                    let _e305 = near;
                    let _e306 = i_5;
                    let _e308 = tone[_e306];
                    let _e312 = i_5;
                    let _e314 = tone[_e312];
                    let _e319 = d_1;
                    let _e321 = d_1;
                    near = (_e305 + ((vec2<f32>(_e308.x, 1f) * _e314.y) * exp(((-9f * _e319) * _e321))));
                }
                continuing {
                    let _e293 = i_5;
                    i_5 = (_e293 + 1i);
                }
            }
            let _e326 = y;
            let _e327 = near;
            let _e329 = near;
            let _e332 = sharp_1;
            y = mix(_e326, (_e327.x / _e329.y), _e332);
        }
    }
    let _e334 = light;
    let _e336 = light;
    c_4 = (_e334.xy / vec2(_e336.z));
    let _e341 = uv_1;
    let _e342 = c_4;
    let _e344 = k;
    let _e348 = c_4;
    let _e355 = k;
    far = (length(((_e341 - _e342) * _e344)) / length(((vec2(0.5f) + abs((_e348 - vec2(0.5f)))) * _e355)));
    let _e363 = dev;
    w = mix(0.9f, glt_spread, smoothstep(0.03f, 0.12f, _e363));
    let _e371 = y;
    let _e372 = mean;
    let _e374 = dev;
    dark = (1f - smoothstep(-1.8f, 1.8f, ((_e371 - _e372) / _e374)));
    let _e379 = dark;
    let _e380 = far;
    let _e381 = w;
    let _e385 = w;
    let _e388 = grain;
    return vec2<f32>(mix(_e379, _e380, _e381), min(((0.06f * (1f - _e385)) * _e388), 0.04f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var da: vec2<f32>;
    var db: vec2<f32>;
    var t: f32;
    var lead: f32;
    var tail: f32;
    var s: f32;
    var aa: f32;
    var col: vec4<f32>;

    uv_3 = uv_2;
    let _e14 = uv_3;
    let _e15 = glt_getFromColor(_e14);
    a_1 = _e15;
    let _e17 = uv_3;
    let _e18 = glt_getToColor(_e17);
    b = _e18;
    let _e20 = uv_3;
    let _e21 = a_1;
    let _e26 = glt_progress;
    let _e29 = glt_delay(_e20, _e21, false, (1f - smoothstep(0.38f, 0.5f, _e26)));
    da = _e29;
    let _e31 = uv_3;
    let _e32 = b;
    let _e36 = glt_progress;
    let _e38 = glt_delay(_e31, _e32, true, smoothstep(0.5f, 0.62f, _e36));
    db = _e38;
    let _e43 = glt_progress;
    t = mix(-0.02f, 2.5f, _e43);
    let _e46 = t;
    let _e47 = da;
    lead = (_e46 - _e47.x);
    let _e52 = db;
    let _e55 = t;
    tail = ((1.4f + _e52.x) - _e55);
    let _e59 = lead;
    let _e60 = lead;
    let _e61 = tail;
    s = (5f * clamp((_e59 / (_e60 + _e61)), 0f, 1f));
    let _e71 = da;
    let _e73 = db;
    aa = (0.015f + (2f * (_e71.y + _e73.y)));
    let _e80 = aa;
    let _e83 = aa;
    let _e85 = s;
    col = mix(glt_color1_, glt_color2_, vec4(smoothstep((1f - _e80), (1f + _e83), _e85)));
    let _e90 = col;
    let _e92 = aa;
    let _e95 = aa;
    let _e97 = s;
    col = mix(_e90, glt_color3_, vec4(smoothstep((2f - _e92), (2f + _e95), _e97)));
    let _e101 = col;
    let _e103 = aa;
    let _e106 = aa;
    let _e108 = s;
    col = mix(_e101, glt_color4_, vec4(smoothstep((3f - _e103), (3f + _e106), _e108)));
    let _e112 = col;
    let _e114 = aa;
    let _e117 = aa;
    let _e119 = s;
    col = mix(_e112, glt_color5_, vec4(smoothstep((4f - _e114), (4f + _e117), _e119)));
    let _e124 = col;
    let _e126 = a_1;
    let _e128 = b;
    let _e131 = s;
    col.w = (_e124.w * mix(_e126.w, _e128.w, (0.2f * _e131)));
    let _e135 = a_1;
    let _e136 = col;
    let _e140 = da;
    let _e144 = lead;
    col = mix(_e135, _e136, vec4(smoothstep(0f, (0.012f + (2f * _e140.y)), _e144)));
    let _e148 = col;
    let _e149 = b;
    let _e153 = db;
    let _e157 = tail;
    return mix(_e148, _e149, vec4(smoothstep(0f, (0.012f + (2f * _e153.y)), -(_e157))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
