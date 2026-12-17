// SPDX-License-Identifier: MIT
// Hologram from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tint: vec3<f32> = vec3<f32>(0.2f, 0.75f, 1f);

const glt_background: vec4<f32> = vec4<f32>(0f, 0.02f, 0.05f, 1f);

const glt_scanlines: f32 = 150f;

const glt_jitter: f32 = 0.04f;

const glt_flicker: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_STEPS: f32 = 32f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    p_5 = fract((_e12 * vec2<f32>(443.897f, 441.423f)));
    let _e18 = p_5;
    let _e19 = p_5;
    let _e20 = p_5;
    p_5 = (_e18 + vec2(dot(_e19, (_e20.yx + vec2(19.19f)))));
    let _e28 = p_5;
    let _e30 = p_5;
    let _e33 = p_5;
    return fract(((_e28.x + _e30.y) * _e33.x));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e12 = c_1;
    return dot(_e12, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_premultiplied(c_2: vec4<f32>) -> vec4<f32> {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e12 = c_3;
    let _e14 = c_3;
    let _e16 = (_e12.xyz * _e14.w);
    let _e17 = c_3;
    return vec4<f32>(_e16.x, _e16.y, _e16.z, _e17.w);
}

fn glt_source(uv: vec2<f32>, m: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var m_1: f32;
    var local: vec4<f32>;

    uv_1 = uv;
    m_1 = m;
    let _e14 = m_1;
    if (_e14 > 0.5f) {
        let _e17 = uv_1;
        let _e18 = glt_getToColor(_e17);
        local = _e18;
    } else {
        let _e19 = uv_1;
        let _e20 = glt_getFromColor(_e19);
        local = _e20;
    }
    let _e22 = local;
    return _e22;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_6: f32;
    var h: f32;
    var b: f32;
    var f: f32;
    var band: f32;
    var jump: f32;
    var offset: f32;
    var q: vec2<f32>;
    var m_2: f32;
    var c_4: vec4<f32>;
    var dx: vec2<f32>;
    var l: f32;
    var cr: vec4<f32>;
    var cb: vec4<f32>;
    var lr: f32;
    var lb: f32;
    var g: vec3<f32>;
    var holo: vec3<f32>;
    var roll: f32;
    var inside: f32;
    var lines: f32;
    var vis: f32;
    var gap: f32;
    var layer: vec4<f32>;
    var plain: vec4<f32>;
    var back: vec4<f32>;
    var holoColor: vec4<f32>;
    var o: vec4<f32>;
    var local_1: vec4<f32>;

    uv_3 = uv_2;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e16 = p_6;
    let _e21 = p_6;
    h = (smoothstep(0f, 0.3f, _e16) * (1f - smoothstep(0.7f, 1f, _e21)));
    let _e29 = p_6;
    b = smoothstep(0f, 1f, (1f - (abs((_e29 - 0.5f)) / 0.22f)));
    let _e38 = p_6;
    f = floor((_e38 * glt_STEPS));
    let _e42 = uv_3;
    band = floor((_e42.y * 36f));
    let _e51 = b;
    let _e54 = h;
    let _e57 = band;
    let _e58 = f;
    let _e60 = glt_hash(vec2<f32>(_e57, _e58));
    jump = step((1f - ((0.2f + (0.6f * _e51)) * _e54)), _e60);
    let _e63 = band;
    let _e64 = f;
    let _e68 = glt_hash(vec2<f32>(_e63, (_e64 + 0.37f)));
    let _e74 = jump;
    let _e78 = b;
    offset = (((((_e68 - 0.5f) * 2f) * glt_jitter) * _e74) * (0.3f + (0.7f * _e78)));
    let _e83 = offset;
    let _e84 = uv_3;
    let _e88 = f;
    let _e95 = h;
    offset = (_e83 + ((sin(((_e84.y * 23f) + (_e88 * 1.7f))) * 0.0015f) * _e95));
    let _e98 = uv_3;
    let _e99 = offset;
    q = (_e98 + vec2<f32>(_e99, 0f));
    let _e104 = uv_3;
    let _e111 = glt_hash(vec2<f32>(floor((_e104.y * 24f)), 7f));
    let _e112 = p_6;
    m_2 = step(_e111, ((_e112 - 0.35f) / 0.3f));
    let _e119 = q;
    let _e125 = m_2;
    let _e126 = glt_source(clamp(_e119, vec2(0f), vec2(1f)), _e125);
    c_4 = _e126;
    let _e130 = b;
    dx = vec2<f32>((0.003f + (0.01f * _e130)), 0f);
    let _e136 = c_4;
    let _e138 = glt_luma(_e136.xyz);
    l = _e138;
    let _e140 = q;
    let _e141 = dx;
    let _e148 = m_2;
    let _e149 = glt_source(clamp((_e140 + _e141), vec2(0f), vec2(1f)), _e148);
    cr = _e149;
    let _e151 = q;
    let _e152 = dx;
    let _e159 = m_2;
    let _e160 = glt_source(clamp((_e151 - _e152), vec2(0f), vec2(1f)), _e159);
    cb = _e160;
    let _e162 = cr;
    let _e164 = glt_luma(_e162.xyz);
    let _e165 = cr;
    lr = (_e164 * _e165.w);
    let _e169 = cb;
    let _e171 = glt_luma(_e169.xyz);
    let _e172 = cb;
    lb = (_e171 * _e172.w);
    let _e178 = lr;
    let _e179 = l;
    let _e180 = lb;
    g = smoothstep(vec3(0.05f), vec3(0.9f), vec3<f32>(_e178, _e179, _e180));
    let _e188 = g;
    let _e194 = g;
    let _e196 = g;
    let _e198 = g;
    holo = ((glt_tint * (vec3(0.06f) + (1.25f * _e188))) + (((0.45f * _e194) * _e196) * _e198));
    let _e202 = uv_3;
    let _e205 = p_6;
    roll = fract((_e202.y + (2f * _e205)));
    let _e210 = holo;
    let _e223 = roll;
    let _e229 = roll;
    holo = (_e210 + ((vec3<f32>(0.07f, 0.2625f, 0.35f) * smoothstep(0.85f, 1f, _e223)) * (1f - smoothstep(0.98f, 1f, _e229))));
    let _e234 = holo;
    holo = clamp(_e234, vec3(0f), vec3(1f));
    let _e241 = q;
    let _e244 = q;
    inside = (step(0f, _e241.x) * step(_e244.x, 1f));
    let _e252 = uv_3;
    let _e255 = p_6;
    lines = (0.5f + (0.5f * sin(((((_e252.y * glt_scanlines) - (_e255 * 6f)) * 2f) * glt_PI))));
    let _e269 = lines;
    let _e272 = h;
    vis = mix(1f, (0.15f + (0.85f * _e269)), _e272);
    let _e275 = vis;
    let _e279 = b;
    let _e283 = f;
    let _e286 = glt_hash(vec2<f32>(_e283, 3.1f));
    let _e288 = h;
    vis = (_e275 * (1f - (((glt_flicker * (0.25f + (0.75f * _e279))) * _e286) * _e288)));
    let _e292 = uv_3;
    let _e297 = f;
    let _e301 = glt_hash(vec2<f32>(floor((_e292.y * 90f)), (_e297 + 0.71f)));
    let _e305 = b;
    gap = step(_e301, (0.27f * _e305));
    let _e309 = vis;
    let _e311 = gap;
    vis = (_e309 * (1f - _e311));
    let _e314 = holo;
    let _e315 = c_4;
    let _e317 = vis;
    let _e319 = inside;
    layer = vec4<f32>(_e314.x, _e314.y, _e314.z, ((_e315.w * _e317) * _e319));
    let _e326 = uv_3;
    let _e327 = m_2;
    let _e328 = glt_source(_e326, _e327);
    let _e329 = glt_premultiplied(_e328);
    plain = _e329;
    let _e342 = plain;
    let _e344 = layer;
    let _e349 = glt_premultiplied(vec4<f32>(0f, 0.02f, 0.05f, (1f * max(_e342.w, _e344.w))));
    back = _e349;
    let _e351 = layer;
    let _e352 = glt_premultiplied(_e351);
    let _e353 = back;
    let _e355 = layer;
    holoColor = (_e352 + (_e353 * (1f - _e355.w)));
    let _e361 = plain;
    let _e362 = holoColor;
    let _e363 = h;
    o = mix(_e361, _e362, vec4(_e363));
    let _e367 = o;
    if (_e367.w > 0f) {
        let _e371 = o;
        let _e373 = o;
        let _e376 = (_e371.xyz / vec3(_e373.w));
        let _e377 = o;
        local_1 = vec4<f32>(_e376.x, _e376.y, _e376.z, _e377.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e386 = local_1;
    return _e386;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
