// SPDX-License-Identifier: MIT
// FilmStrip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_frames: i32 = 2i;

const glt_shrink: f32 = 0.2f;

const glt_blur: f32 = 0.5f;

const glt_weave: f32 = 0.5f;

const glt_filmColor: vec4<f32> = vec4<f32>(0.06f, 0.05f, 0.05f, 1f);

const glt_holeColor: vec4<f32> = vec4<f32>(0.96f, 0.93f, 0.85f, 1f);

const glt_FRAME_LINE: f32 = 0.08f;

const glt_HOLES: f32 = 4f;

const glt_SAMPLES: i32 = 16i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dither(cell: vec2<f32>) -> f32 {
    var cell_1: vec2<f32>;

    cell_1 = cell;
    let _e15 = cell_1;
    return fract((52.982918f * fract(dot(_e15, vec2<f32>(0.06711056f, 0.00583715f)))));
}

fn glt_film(x: f32, y: f32, base: f32, n: f32, aa: f32, holeX: f32, holeSize: vec2<f32>, holes: f32) -> vec4<f32> {
    var x_1: f32;
    var y_1: f32;
    var base_1: f32;
    var n_1: f32;
    var aa_1: f32;
    var holeX_1: f32;
    var holeSize_1: vec2<f32>;
    var holes_1: f32;
    var pitch: f32 = 1.08f;
    var jy: f32;
    var j: f32;
    var fy: f32;
    var c: vec4<f32> = glt_filmColor;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var inside: f32;
    var hy: f32;
    var hx: f32;
    var dd: vec2<f32>;
    var sd: f32;

    x_1 = x;
    y_1 = y;
    base_1 = base;
    n_1 = n;
    aa_1 = aa;
    holeX_1 = holeX;
    holeSize_1 = holeSize;
    holes_1 = holes;
    let _e32 = y_1;
    let _e33 = pitch;
    jy = floor((_e32 / _e33));
    let _e37 = base_1;
    let _e38 = jy;
    j = (_e37 + _e38);
    let _e41 = y_1;
    let _e42 = jy;
    let _e43 = pitch;
    fy = (_e41 - (_e42 * _e43));
    let _e48 = x_1;
    let _e51 = x_1;
    let _e55 = fy;
    if (((_e48 >= 0f) && (_e51 <= 1f)) && (_e55 <= 1f)) {
        {
            let _e59 = x_1;
            let _e60 = fy;
            q = vec2<f32>(_e59, _e60);
            let _e63 = j;
            let _e64 = n_1;
            if (_e63 < _e64) {
                let _e66 = q;
                let _e67 = glt_getFromColor(_e66);
                local = _e67;
            } else {
                let _e68 = q;
                let _e69 = glt_getToColor(_e68);
                local = _e69;
            }
            let _e71 = local;
            c = _e71;
        }
    }
    let _e72 = x_1;
    let _e74 = x_1;
    let _e77 = glt_ratio;
    let _e79 = fy;
    let _e81 = fy;
    inside = min((min(_e72, (1f - _e74)) * _e77), min(_e79, (1f - _e81)));
    let _e86 = c;
    let _e87 = inside;
    let _e88 = aa_1;
    c = mix(glt_filmColor, _e86, vec4(clamp(((_e87 / _e88) + 0.5f), 0f, 1f)));
    let _e97 = y_1;
    let _e98 = pitch;
    let _e99 = (_e98 / glt_HOLES);
    let _e105 = pitch;
    hy = ((_e97 - (floor((_e97 / _e99)) * _e99)) - ((0.5f * _e105) / glt_HOLES));
    let _e110 = x_1;
    let _e114 = holeX_1;
    let _e116 = glt_ratio;
    hx = ((abs((_e110 - 0.5f)) - _e114) * _e116);
    let _e119 = hx;
    let _e120 = hy;
    let _e123 = holeSize_1;
    let _e126 = holeSize_1;
    dd = ((abs(vec2<f32>(_e119, _e120)) - _e123) + vec2((0.3f * _e126.x)));
    let _e132 = dd;
    let _e137 = dd;
    let _e139 = dd;
    let _e146 = holeSize_1;
    sd = ((length(max(_e132, vec2(0f))) + min(max(_e137.x, _e139.y), 0f)) - (0.3f * _e146.x));
    let _e151 = c;
    let _e153 = sd;
    let _e154 = aa_1;
    let _e160 = holes_1;
    return mix(_e151, glt_holeColor, vec4((clamp((0.5f - (_e153 / _e154)), 0f, 1f) * _e160)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 2f;
    var pitch_1: f32 = 1.08f;
    var p_4: f32;
    var env: f32;
    var k: f32;
    var x0_: f32;
    var slip: f32;
    var speed: f32;
    var wob: f32;
    var dx: f32;
    var dy: f32;
    var frameSlip: f32;
    var base_2: f32;
    var x_2: f32;
    var y_2: f32;
    var aa_2: f32;
    var margin: f32 = 0.125f;
    var holeX_2: f32;
    var holeSize_2: vec2<f32>;
    var holes_2: f32;
    var len: f32;
    var color: vec4<f32> = vec4(0f);
    var jitter: f32;
    var i: i32 = 0i;
    var t: f32;
    var c_1: vec4<f32>;
    var local_1: vec3<f32>;

    uv_1 = uv;
    let _e23 = glt_progress;
    p_4 = _e23;
    let _e27 = p_4;
    let _e32 = p_4;
    env = (smoothstep(0f, 0.3f, _e27) * (1f - smoothstep(0.7f, 1f, _e32)));
    let _e38 = env;
    k = (1f - (glt_shrink * _e38));
    let _e42 = p_4;
    x0_ = clamp(((_e42 - 0.15f) / 0.7f), 0f, 1f);
    let _e51 = x0_;
    let _e52 = x0_;
    let _e54 = x0_;
    let _e56 = x0_;
    let _e57 = x0_;
    slip = (((_e51 * _e52) * _e54) * ((_e56 * ((_e57 * 6f) - 15f)) + 10f));
    let _e68 = x0_;
    let _e70 = x0_;
    let _e73 = x0_;
    let _e77 = x0_;
    speed = (((((30f * _e68) * _e70) * (1f - _e73)) * (1f - _e77)) / 0.7f);
    let _e83 = env;
    wob = (glt_weave * _e83);
    let _e86 = wob;
    let _e93 = p_4;
    let _e99 = p_4;
    dx = ((_e86 * smoothstep(0f, 0.1f, glt_shrink)) * ((0.006f * sin((_e93 * 47f))) + (0.004f * sin(((_e99 * 113f) + 1.3f)))));
    let _e109 = wob;
    let _e112 = p_4;
    let _e120 = speed;
    dy = (((_e109 * 0.012f) * sin(((_e112 * 71f) + 0.4f))) * (1f - (_e120 / 2.7f)));
    let _e126 = slip;
    let _e127 = n_2;
    frameSlip = (_e126 * _e127);
    let _e130 = frameSlip;
    base_2 = floor(_e130);
    let _e133 = uv_1;
    let _e137 = k;
    let _e141 = dx;
    x_2 = ((((_e133.x - 0.5f) / _e137) + 0.5f) + _e141);
    let _e144 = uv_1;
    let _e148 = k;
    let _e152 = dy;
    let _e154 = frameSlip;
    let _e155 = base_2;
    let _e157 = pitch_1;
    y_2 = (((((_e144.y - 0.5f) / _e148) + 0.5f) + _e152) + ((_e154 - _e155) * _e157));
    let _e164 = env;
    aa_2 = (((0.002f * min(1f, (10f * _e164))) * 1f) + 0.0001f);
    let _e189 = margin;
    holeX_2 = (0.5f + (0.5f * _e189));
    let _e194 = margin;
    let _e196 = glt_ratio;
    let _e199 = pitch_1;
    holeSize_2 = vec2<f32>(((0.28f * _e194) * _e196), ((0.11f * _e199) / glt_HOLES));
    let _e206 = margin;
    holes_2 = smoothstep(0f, 0.02f, _e206);
    let _e212 = speed;
    let _e214 = n_2;
    len = ((0.03f * _e212) * _e214);
    let _e220 = len;
    if (_e220 < 0.00001f) {
        {
            let _e223 = x_2;
            let _e224 = y_2;
            let _e225 = base_2;
            let _e226 = n_2;
            let _e227 = aa_2;
            let _e228 = holeX_2;
            let _e229 = holeSize_2;
            let _e230 = holes_2;
            let _e231 = glt_film(_e223, _e224, _e225, _e226, _e227, _e228, _e229, _e230);
            color = _e231;
        }
    } else {
        {
            let _e232 = uv_1;
            let _e233 = glt_ratio;
            let _e240 = glt_dither(floor(((_e232 * vec2<f32>(_e233, 1f)) * 540f)));
            jitter = _e240;
            loop {
                let _e244 = i;
                if !((_e244 < glt_SAMPLES)) {
                    break;
                }
                {
                    let _e250 = i;
                    let _e252 = jitter;
                    t = (((f32(_e250) + _e252) / 16f) - 0.5f);
                    let _e260 = x_2;
                    let _e261 = y_2;
                    let _e262 = t;
                    let _e263 = len;
                    let _e266 = base_2;
                    let _e267 = n_2;
                    let _e268 = aa_2;
                    let _e269 = holeX_2;
                    let _e270 = holeSize_2;
                    let _e271 = holes_2;
                    let _e272 = glt_film(_e260, (_e261 + (_e262 * _e263)), _e266, _e267, _e268, _e269, _e270, _e271);
                    c_1 = _e272;
                    let _e274 = color;
                    let _e275 = c_1;
                    let _e277 = c_1;
                    let _e279 = (_e275.xyz * _e277.w);
                    let _e280 = c_1;
                    color = (_e274 + vec4<f32>(_e279.x, _e279.y, _e279.z, _e280.w));
                }
                continuing {
                    let _e247 = i;
                    i = (_e247 + 1i);
                }
            }
            let _e287 = color;
            color = (_e287 / vec4(16f));
            let _e292 = color;
            let _e294 = color;
            if (_e294.w > 0f) {
                let _e298 = color;
                let _e300 = color;
                local_1 = (_e298.xyz / vec3(_e300.w));
            } else {
                local_1 = vec3(0f);
            }
            let _e307 = local_1;
            color.x = _e307.x;
            color.y = _e307.y;
            color.z = _e307.z;
        }
    }
    let _e314 = color;
    let _e316 = color;
    let _e320 = wob;
    let _e324 = p_4;
    let _e332 = (_e316.xyz * (1f - ((0.08f * _e320) * (0.5f + (0.5f * sin((_e324 * 157f)))))));
    color.x = _e332.x;
    color.y = _e332.y;
    color.z = _e332.z;
    let _e339 = color;
    return _e339;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
