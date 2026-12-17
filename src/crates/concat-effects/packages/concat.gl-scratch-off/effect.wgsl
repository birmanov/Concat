// SPDX-License-Identifier: MIT
// ScratchOff from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_brushSize: f32 = 0.2f;

const glt_roughness: f32 = 0.55f;

const glt_foilColor: vec4<f32> = vec4<f32>(0.84f, 0.86f, 0.9f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash1_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    return fract((sin(dot(_e8, vec2<f32>(127.1f, 311.7f))) * 43758.547f));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var u: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    u = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e25 = i;
    let _e26 = glt_hash1_(_e25);
    let _e27 = i;
    let _e32 = glt_hash1_((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = u;
    let _e36 = i;
    let _e41 = glt_hash1_((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_hash1_((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = u;
    let _e51 = u;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_sdSegment(p_8: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;
    var h: f32;

    p_9 = p_8;
    a_1 = a;
    b_1 = b;
    let _e12 = p_9;
    let _e13 = a_1;
    pa = (_e12 - _e13);
    let _e16 = b_1;
    let _e17 = a_1;
    ba = (_e16 - _e17);
    let _e20 = pa;
    let _e21 = ba;
    let _e23 = ba;
    let _e24 = ba;
    h = clamp((dot(_e20, _e21) / max(dot(_e23, _e24), 0.0001f)), 0f, 1f);
    let _e33 = pa;
    let _e34 = ba;
    let _e35 = h;
    return length((_e33 - (_e34 * _e35)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var ang: f32 = -0.52f;
    var ca: f32;
    var sa: f32;
    var c: vec2<f32>;
    var q: vec2<f32>;
    var totalT: f32;
    var minDist: f32 = 10f;
    var i_1: i32 = 0i;
    var fi: f32;
    var segT: f32;
    var y0_: f32;
    var y1_: f32;
    var local: f32;
    var dir: f32;
    var a_2: vec2<f32>;
    var b_2: vec2<f32>;
    var n1_: f32;
    var n2_: f32;
    var ragged: f32;
    var endBoost: f32;
    var effectiveR: f32;
    var edgeVal: f32;
    var revealed: f32;
    var rimFade: f32;
    var foilRim: f32;
    var crumbNoise: f32;
    var crumbZone: f32;
    var crumbs: f32;
    var brushGrain: f32;
    var silverRgb: vec3<f32>;
    var lipShadow: f32;
    var shadedTo: vec4<f32>;
    var col: vec4<f32>;
    var foilMask: f32;
    var refAlpha: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    fromCol = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    toCol = _e12;
    let _e17 = ang;
    ca = cos(_e17);
    let _e20 = ang;
    sa = sin(_e20);
    let _e23 = uv_1;
    c = (_e23 - vec2(0.5f));
    let _e28 = c;
    let _e30 = ca;
    let _e32 = c;
    let _e34 = sa;
    let _e37 = c;
    let _e39 = sa;
    let _e41 = c;
    let _e43 = ca;
    q = vec2<f32>(((_e28.x * _e30) - (_e32.y * _e34)), ((_e37.x * _e39) + (_e41.y * _e43)));
    let _e48 = glt_progress;
    totalT = (_e48 * 8f);
    loop {
        let _e56 = i_1;
        if !((_e56 < 8i)) {
            break;
        }
        {
            let _e63 = i_1;
            fi = f32(_e63);
            let _e66 = totalT;
            let _e67 = fi;
            segT = clamp((_e66 - _e67), 0f, 1f);
            let _e73 = segT;
            if (_e73 > 0.0001f) {
                {
                    let _e79 = fi;
                    y0_ = mix(0.82f, -0.82f, (_e79 / 7f));
                    let _e87 = fi;
                    y1_ = mix(0.82f, -0.82f, (min((_e87 + 1f), 7f) / 7f));
                    let _e96 = fi;
                    if ((_e96 - (floor((_e96 / 2f)) * 2f)) < 0.5f) {
                        local = 1f;
                    } else {
                        local = -1f;
                    }
                    let _e108 = local;
                    dir = _e108;
                    let _e112 = dir;
                    let _e114 = y0_;
                    a_2 = vec2<f32>((-0.92f * _e112), _e114);
                    let _e118 = dir;
                    let _e120 = y0_;
                    let _e121 = y1_;
                    b_2 = vec2<f32>((0.92f * _e118), mix(_e120, _e121, 0.55f));
                    let _e126 = minDist;
                    let _e127 = q;
                    let _e128 = a_2;
                    let _e129 = a_2;
                    let _e130 = b_2;
                    let _e131 = segT;
                    let _e134 = glt_sdSegment(_e127, _e128, mix(_e129, _e130, vec2(_e131)));
                    minDist = min(_e126, _e134);
                }
            }
        }
        continuing {
            let _e60 = i_1;
            i_1 = (_e60 + 1i);
        }
    }
    let _e136 = q;
    let _e143 = glt_vnoise(((_e136 * 18f) + vec2<f32>(3.1f, 7.4f)));
    n1_ = _e143;
    let _e145 = q;
    let _e152 = glt_vnoise(((_e145 * 48f) + vec2<f32>(11.3f, 2.7f)));
    n2_ = _e152;
    let _e154 = n1_;
    let _e159 = n2_;
    ragged = ((((_e154 - 0.5f) * 0.055f) + ((_e159 - 0.5f) * 0.024f)) * glt_roughness);
    let _e170 = glt_progress;
    endBoost = (0.65f * smoothstep(0.82f, 0.99f, _e170));
    let _e176 = glt_progress;
    let _e179 = endBoost;
    effectiveR = ((glt_brushSize * smoothstep(0f, 0.025f, _e176)) + _e179);
    let _e182 = minDist;
    let _e183 = effectiveR;
    let _e185 = ragged;
    edgeVal = ((_e182 - _e183) + _e185);
    let _e191 = edgeVal;
    revealed = smoothstep(0.012f, -0.012f, _e191);
    let _e194 = revealed;
    let _e198 = glt_progress;
    revealed = mix(_e194, 1f, smoothstep(0.95f, 1f, _e198));
    let _e204 = glt_progress;
    rimFade = (1f - smoothstep(0.9f, 1f, _e204));
    let _e210 = edgeVal;
    let _e217 = glt_progress;
    let _e220 = rimFade;
    foilRim = ((smoothstep(0.036f, 0f, abs((_e210 - 0.01f))) * smoothstep(0f, 0.02f, _e217)) * _e220);
    let _e223 = uv_1;
    let _e225 = glt_ratio;
    let _e231 = glt_hash1_(floor((_e223 * vec2<f32>((120f * _e225), 120f))));
    crumbNoise = _e231;
    let _e236 = edgeVal;
    let _e242 = edgeVal;
    crumbZone = (smoothstep(0f, -0.06f, _e236) * smoothstep(-0.14f, -0.02f, _e242));
    let _e247 = crumbNoise;
    let _e249 = crumbZone;
    let _e254 = glt_progress;
    crumbs = ((step(0.91f, _e247) * _e249) * (1f - smoothstep(0.88f, 1f, _e254)));
    let _e261 = q;
    let _e265 = n1_;
    let _e273 = n2_;
    brushGrain = ((0.8f + (0.25f * sin(((_e261.x * 260f) + (_e265 * 8f))))) + (0.15f * _e273));
    let _e283 = brushGrain;
    let _e287 = n2_;
    let _e288 = n2_;
    let _e290 = n2_;
    silverRgb = ((vec3<f32>(0.84f, 0.86f, 0.9f) * _e283) + (vec3(0.18f) * ((_e287 * _e288) * _e290)));
    let _e298 = edgeVal;
    let _e303 = edgeVal;
    let _e306 = rimFade;
    lipShadow = ((smoothstep(-0.035f, 0f, _e298) * smoothstep(0.012f, -0.005f, _e303)) * _e306);
    let _e309 = toCol;
    let _e313 = lipShadow;
    let _e316 = (_e309.xyz * (1f - (0.3f * _e313)));
    let _e317 = toCol;
    shadedTo = vec4<f32>(_e316.x, _e316.y, _e316.z, _e317.w);
    let _e324 = fromCol;
    let _e325 = shadedTo;
    let _e326 = revealed;
    col = mix(_e324, _e325, vec4(_e326));
    let _e330 = foilRim;
    let _e333 = crumbs;
    foilMask = clamp(max((_e330 * 0.92f), (_e333 * 0.85f)), 0f, 1f);
    let _e341 = fromCol;
    let _e343 = toCol;
    refAlpha = max(_e341.w, _e343.w);
    let _e347 = col;
    let _e349 = col;
    let _e351 = silverRgb;
    let _e352 = foilMask;
    let _e359 = refAlpha;
    let _e362 = mix(_e349.xyz, _e351, vec3(((_e352 * 1f) * _e359)));
    col.x = _e362.x;
    col.y = _e362.y;
    col.z = _e362.z;
    let _e370 = col;
    let _e372 = foilMask;
    let _e379 = refAlpha;
    col.w = max(_e370.w, ((_e372 * 1f) * _e379));
    let _e382 = col;
    return _e382;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
