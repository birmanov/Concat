// SPDX-License-Identifier: MIT
// Sandblast from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_sand: f32 = 0.7f;

const glt_frost: f32 = 0.7f;

const glt_pits: f32 = 14f;

const glt_sandColor: vec4<f32> = vec4<f32>(0.9f, 0.76f, 0.54f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sbHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_sbNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    let _e13 = i;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_sbHash(_e26);
    let _e28 = i;
    let _e33 = glt_sbHash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_sbHash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_sbHash((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_sbGrains(q: vec2<f32>, t: f32, cells: vec2<f32>, speed: f32, seed: f32) -> f32 {
    var q_1: vec2<f32>;
    var t_1: f32;
    var cells_1: vec2<f32>;
    var speed_1: f32;
    var seed_1: f32;
    var row: f32;
    var rh: f32;
    var c: vec2<f32>;
    var id: vec2<f32>;
    var f_1: vec2<f32>;
    var h: f32;
    var y0_: f32;
    var len: f32;
    var x0_: f32;
    var u: f32;
    var along: f32;
    var across: f32;

    q_1 = q;
    t_1 = t;
    cells_1 = cells;
    speed_1 = speed;
    seed_1 = seed;
    let _e17 = q_1;
    let _e19 = cells_1;
    row = floor((_e17.y * _e19.y));
    let _e24 = row;
    let _e25 = seed_1;
    let _e27 = glt_sbHash(vec2<f32>(_e24, _e25));
    rh = _e27;
    let _e29 = q_1;
    let _e31 = t_1;
    let _e32 = speed_1;
    let _e36 = rh;
    let _e41 = cells_1;
    let _e44 = rh;
    let _e48 = q_1;
    let _e50 = cells_1;
    c = vec2<f32>((((_e29.x - ((_e31 * _e32) * (0.7f + (0.6f * _e36)))) * _e41.x) + (_e44 * 13f)), (_e48.y * _e50.y));
    let _e55 = c;
    id = floor(_e55);
    let _e58 = c;
    let _e59 = id;
    f_1 = (_e58 - _e59);
    let _e62 = id;
    let _e63 = seed_1;
    let _e66 = glt_sbHash((_e62 + vec2(_e63)));
    h = _e66;
    let _e70 = id;
    let _e71 = seed_1;
    let _e77 = glt_sbHash(((_e70 + vec2(_e71)) + vec2(3.1f)));
    y0_ = (0.3f + (0.4f * _e77));
    let _e83 = id;
    let _e84 = seed_1;
    let _e90 = glt_sbHash(((_e83 + vec2(_e84)) + vec2(7.7f)));
    len = (0.35f + (0.5f * _e90));
    let _e95 = len;
    let _e97 = h;
    x0_ = ((1f - _e95) * _e97);
    let _e100 = f_1;
    let _e102 = x0_;
    let _e104 = len;
    u = clamp(((_e100.x - _e102) / _e104), 0f, 1f);
    let _e112 = u;
    let _e117 = u;
    along = (smoothstep(0f, 0.08f, _e112) * (1f - smoothstep(0.85f, 1f, _e117)));
    let _e125 = f_1;
    let _e127 = y0_;
    across = (1f - smoothstep(0.12f, 0.3f, abs((_e125.y - _e127))));
    let _e134 = id;
    let _e135 = seed_1;
    let _e141 = glt_sbHash(((_e134 + vec2(_e135)) + vec2(1.3f)));
    let _e143 = along;
    let _e145 = across;
    let _e149 = u;
    return (((step(0.45f, _e141) * _e143) * _e145) * mix(0.3f, 1f, _e149));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var q_2: vec2<f32>;
    var band: f32;
    var f_2: f32;
    var s: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var scratch: f32;
    var matte: f32;
    var l: f32;
    var frosted: vec3<f32>;
    var old: vec3<f32>;
    var c_1: vec2<f32>;
    var ci: vec2<f32>;
    var rag: f32;
    var d: f32 = 9f;
    var j: i32 = -1i;
    var i_1: i32;
    var id_1: vec2<f32>;
    var o: vec2<f32>;
    var onset: f32;
    var r: f32;
    var through: f32;
    var shade: f32;
    var chip: f32;
    var bare: vec3<f32>;
    var act: f32;
    var col: vec3<f32>;
    var a: f32;
    var g1_: f32;
    var g2_: f32;
    var grains: f32;
    var stream: f32;
    var sa: f32;
    var sc: vec3<f32>;
    var outA: f32;
    var outC: vec3<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_8 = _e9;
    let _e11 = uv_1;
    let _e13 = glt_ratio;
    let _e15 = uv_1;
    q_2 = vec2<f32>((_e11.x * _e13), _e15.y);
    let _e19 = q_2;
    let _e23 = p_8;
    let _e27 = uv_1;
    let _e32 = glt_sbNoise(vec2<f32>(((_e19.x * 0.8f) - (_e23 * 1.5f)), (_e27.y * 4.5f)));
    let _e35 = q_2;
    let _e39 = p_8;
    let _e43 = uv_1;
    let _e48 = glt_sbNoise(vec2<f32>(((_e35.x * 2.2f) - (_e39 * 3f)), (_e43.y * 12f)));
    band = ((_e32 * 0.7f) + (_e48 * 0.3f));
    let _e54 = uv_1;
    let _e59 = band;
    f_2 = clamp((((0.25f * _e54.x) + (1.5f * (0.5f - _e59))) + 0.38f), 0f, 1f);
    let _e69 = f_2;
    let _e72 = f_2;
    let _e77 = p_8;
    s = smoothstep((_e69 * 0.45f), ((_e72 * 0.45f) + 0.55f), _e77);
    let _e80 = uv_1;
    let _e81 = glt_getFromColor(_e80);
    from_ = _e81;
    let _e83 = uv_1;
    let _e84 = glt_getToColor(_e83);
    to = _e84;
    let _e86 = q_2;
    let _e90 = uv_1;
    let _e95 = glt_sbNoise(vec2<f32>((_e86.x * 6f), (_e90.y * 140f)));
    let _e98 = q_2;
    let _e104 = glt_sbHash(floor((_e98 * vec2<f32>(90f, 260f))));
    scratch = ((_e95 * 0.6f) + (_e104 * 0.4f));
    let _e111 = s;
    let _e116 = scratch;
    matte = ((glt_frost * smoothstep(0.02f, 0.4f, _e111)) * (0.75f + (0.25f * _e116)));
    let _e121 = from_;
    l = dot(_e121.xyz, vec3<f32>(0.3f, 0.59f, 0.11f));
    let _e131 = l;
    let _e150 = scratch;
    frosted = (mix(vec3((0.5f + (0.45f * _e131))), vec3<f32>(0.9f, 0.76f, 0.54f), vec3(0.18f)) + vec3(((_e150 - 0.5f) * 0.12f)));
    let _e158 = from_;
    let _e160 = frosted;
    let _e161 = matte;
    old = mix(_e158.xyz, _e160, vec3(_e161));
    let _e165 = q_2;
    c_1 = (_e165 * glt_pits);
    let _e168 = c_1;
    ci = floor(_e168);
    let _e173 = c_1;
    let _e179 = glt_sbNoise(((_e173 * 3f) + vec2(7f)));
    rag = (0.8f + (0.4f * _e179));
    loop {
        let _e188 = j;
        if !((_e188 <= 1i)) {
            break;
        }
        {
            i_1 = -1i;
            loop {
                let _e198 = i_1;
                if !((_e198 <= 1i)) {
                    break;
                }
                {
                    let _e205 = ci;
                    let _e206 = i_1;
                    let _e208 = j;
                    id_1 = (_e205 + vec2<f32>(f32(_e206), f32(_e208)));
                    let _e213 = id_1;
                    let _e218 = id_1;
                    let _e222 = glt_sbHash((_e218 + vec2(0.5f)));
                    let _e223 = id_1;
                    let _e227 = glt_sbHash((_e223 + vec2(9.1f)));
                    o = ((_e213 + vec2(0.2f)) + (0.6f * vec2<f32>(_e222, _e227)));
                    let _e234 = id_1;
                    let _e238 = glt_sbHash((_e234 + vec2(4.7f)));
                    onset = (0.25f + (0.55f * _e238));
                    let _e243 = onset;
                    let _e245 = s;
                    let _e253 = s;
                    r = ((1.1f * pow(smoothstep(_e243, 1f, _e245), 0.7f)) + (0.5f * smoothstep(0.85f, 1f, _e253)));
                    let _e258 = d;
                    let _e259 = c_1;
                    let _e260 = o;
                    let _e263 = rag;
                    let _e265 = r;
                    d = min(_e258, ((length((_e259 - _e260)) * _e263) - _e265));
                }
                continuing {
                    let _e202 = i_1;
                    i_1 = (_e202 + 1i);
                }
            }
        }
        continuing {
            let _e192 = j;
            j = (_e192 + 1i);
        }
    }
    let _e272 = d;
    through = (1f - smoothstep(-0.06f, 0f, _e272));
    let _e279 = d;
    let _e281 = through;
    let _e286 = s;
    shade = ((smoothstep(-0.22f, 0f, _e279) * _e281) * (1f - smoothstep(0.8f, 1f, _e286)));
    let _e294 = d;
    let _e298 = through;
    let _e303 = s;
    chip = (((1f - smoothstep(0f, 0.12f, _e294)) * (1f - _e298)) * smoothstep(0.2f, 0.3f, _e303));
    let _e307 = to;
    let _e311 = shade;
    bare = (_e307.xyz * (1f - (0.45f * _e311)));
    let _e316 = old;
    let _e320 = chip;
    old = mix(_e316, vec3(1f), vec3((0.3f * _e320)));
    let _e326 = s;
    let _e331 = s;
    act = (smoothstep(0f, 0.12f, _e326) * (1f - smoothstep(0.6f, 1f, _e331)));
    let _e336 = bare;
    let _e344 = act;
    bare = mix(_e336, vec3<f32>(0.9f, 0.76f, 0.54f), vec3(((0.12f * _e344) * 1f)));
    let _e354 = old;
    let _e355 = bare;
    let _e356 = through;
    col = mix(_e354, _e355, vec3(_e356));
    let _e360 = from_;
    let _e362 = to;
    let _e364 = through;
    a = mix(_e360.w, _e362.w, _e364);
    let _e367 = q_2;
    let _e368 = p_8;
    let _e374 = glt_sbGrains(_e367, _e368, vec2<f32>(4f, 60f), 9f, 1f);
    g1_ = _e374;
    let _e376 = q_2;
    let _e377 = p_8;
    let _e383 = glt_sbGrains(_e376, _e377, vec2<f32>(2.5f, 32f), 6f, 17f);
    g2_ = _e383;
    let _e385 = g1_;
    let _e386 = g2_;
    grains = max(_e385, _e386);
    let _e389 = q_2;
    let _e393 = p_8;
    let _e397 = uv_1;
    let _e402 = glt_sbNoise(vec2<f32>(((_e389.x * 2.5f) - (_e393 * 30f)), (_e397.y * 50f)));
    stream = _e402;
    let _e404 = act;
    let _e407 = stream;
    let _e409 = grains;
    sa = (clamp(((_e404 * glt_sand) * ((0.4f * _e407) + _e409)), 0f, 1f) * 1f);
    let _e430 = grains;
    sc = (vec3<f32>(0.9f, 0.76f, 0.54f) * (0.8f + (0.3f * _e430)));
    let _e435 = sa;
    let _e436 = a;
    let _e438 = sa;
    outA = (_e435 + (_e436 * (1f - _e438)));
    let _e443 = sc;
    let _e444 = sa;
    let _e446 = col;
    let _e447 = a;
    let _e450 = sa;
    let _e454 = outA;
    outC = (((_e443 * _e444) + ((_e446 * _e447) * (1f - _e450))) / vec3(max(_e454, 0.0001f)));
    let _e460 = outC;
    let _e461 = outA;
    return vec4<f32>(_e460.x, _e460.y, _e460.z, _e461);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
