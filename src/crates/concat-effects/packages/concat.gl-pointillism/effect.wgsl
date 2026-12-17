// SPDX-License-Identifier: MIT
// Pointillism from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dotScale: f32 = 62f;

const glt_swirl: f32 = 0.35f;

const glt_canvasColor: vec4<f32> = vec4<f32>(0.95f, 0.92f, 0.84f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash22_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.xx + _e30.yz) * _e33.zy));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var morph: f32;
    var baseCol: vec4<f32>;
    var grid: vec2<f32>;
    var swirlShift: vec2<f32>;
    var sp: vec2<f32>;
    var baseCell: vec2<f32>;
    var local: vec2<f32>;
    var bestDist: f32 = 10f;
    var bestSite: vec2<f32> = vec2(0f);
    var bestRand: vec2<f32> = vec2(0f);
    var y: i32 = -1i;
    var x: i32;
    var neighbor: vec2<f32>;
    var cell: vec2<f32>;
    var rnd: vec2<f32>;
    var site: vec2<f32>;
    var diff: vec2<f32>;
    var ang: f32;
    var ca: f32;
    var sa: f32;
    var rotDiff: vec2<f32>;
    var d: f32;
    var dabUv: vec2<f32>;
    var cellMorph: f32;
    var dabCol: vec4<f32>;
    var luma: f32;
    var pureHue: vec3<f32>;
    var hueSplit: vec3<f32>;
    var dabMask: f32;
    var weave: f32;
    var paintRgb: vec3<f32>;
    var finalRgb: vec3<f32>;
    var finalAlpha: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    env = (smoothstep(0f, 0.28f, _e10) * smoothstep(1f, 0.72f, _e14));
    let _e20 = glt_progress;
    morph = smoothstep(0.22f, 0.78f, _e20);
    let _e23 = uv_1;
    let _e24 = glt_getFromColor(_e23);
    let _e25 = uv_1;
    let _e26 = glt_getToColor(_e25);
    let _e27 = morph;
    baseCol = mix(_e24, _e26, vec4(_e27));
    let _e31 = glt_ratio;
    grid = vec2<f32>((glt_dotScale * _e31), glt_dotScale);
    let _e35 = uv_1;
    let _e39 = glt_progress;
    let _e44 = uv_1;
    let _e48 = glt_progress;
    let _e55 = env;
    swirlShift = (((vec2<f32>(sin(((_e35.y * 6.28318f) + (_e39 * 6.28318f))), cos(((_e44.x * 6.28318f) - (_e48 * 6.28318f)))) * glt_swirl) * _e55) * 1.4f);
    let _e60 = uv_1;
    let _e61 = grid;
    let _e63 = swirlShift;
    sp = ((_e60 * _e61) + _e63);
    let _e66 = sp;
    baseCell = floor(_e66);
    let _e69 = sp;
    local = fract(_e69);
    loop {
        let _e83 = y;
        if !((_e83 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e93 = x;
                if !((_e93 <= 1i)) {
                    break;
                }
                {
                    let _e100 = x;
                    let _e102 = y;
                    neighbor = vec2<f32>(f32(_e100), f32(_e102));
                    let _e106 = baseCell;
                    let _e107 = neighbor;
                    cell = (_e106 + _e107);
                    let _e110 = cell;
                    let _e111 = glt_hash22_(_e110);
                    rnd = _e111;
                    let _e113 = neighbor;
                    let _e118 = rnd;
                    site = ((_e113 + vec2(0.18f)) + (0.64f * _e118));
                    let _e122 = local;
                    let _e123 = site;
                    diff = (_e122 - _e123);
                    let _e126 = rnd;
                    ang = (_e126.x * 6.28318f);
                    let _e131 = ang;
                    ca = cos(_e131);
                    let _e134 = ang;
                    sa = sin(_e134);
                    let _e137 = ca;
                    let _e138 = diff;
                    let _e141 = sa;
                    let _e142 = diff;
                    let _e146 = sa;
                    let _e147 = diff;
                    let _e150 = ca;
                    let _e151 = diff;
                    rotDiff = vec2<f32>(((_e137 * _e138.x) - (_e141 * _e142.y)), ((_e146 * _e147.x) + (_e150 * _e151.y)));
                    let _e158 = rotDiff;
                    rotDiff.x = (_e158.x * 1.35f);
                    let _e162 = rotDiff;
                    d = length(_e162);
                    let _e165 = d;
                    let _e166 = bestDist;
                    if (_e165 < _e166) {
                        {
                            let _e168 = d;
                            bestDist = _e168;
                            let _e169 = cell;
                            let _e174 = rnd;
                            bestSite = ((_e169 + vec2(0.18f)) + (0.64f * _e174));
                            let _e177 = rnd;
                            bestRand = _e177;
                        }
                    }
                }
                continuing {
                    let _e97 = x;
                    x = (_e97 + 1i);
                }
            }
        }
        continuing {
            let _e87 = y;
            y = (_e87 + 1i);
        }
    }
    let _e178 = bestSite;
    let _e179 = swirlShift;
    let _e181 = grid;
    dabUv = clamp(((_e178 - _e179) / _e181), vec2(0f), vec2(1f));
    let _e191 = glt_progress;
    let _e192 = bestRand;
    cellMorph = smoothstep(0.14f, 0.86f, (_e191 + ((_e192.x - 0.5f) * 0.3f)));
    let _e201 = dabUv;
    let _e202 = glt_getFromColor(_e201);
    let _e203 = dabUv;
    let _e204 = glt_getToColor(_e203);
    let _e205 = cellMorph;
    dabCol = mix(_e202, _e204, vec4(_e205));
    let _e209 = dabCol;
    luma = dot(_e209.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e217 = luma;
    let _e219 = dabCol;
    pureHue = mix(vec3(_e217), _e219.xyz, vec3(1.48f));
    let _e225 = bestRand;
    let _e229 = bestRand;
    let _e233 = bestRand;
    let _e235 = bestRand;
    hueSplit = (vec3<f32>((_e225.x - 0.5f), (_e229.y - 0.5f), (fract((_e233.x + _e235.y)) - 0.5f)) * 0.18f);
    let _e245 = pureHue;
    let _e246 = hueSplit;
    pureHue = clamp((_e245 + _e246), vec3(0f), vec3(1f));
    let _e255 = bestDist;
    dabMask = smoothstep(0.58f, 0.24f, _e255);
    let _e260 = uv_1;
    let _e264 = glt_ratio;
    let _e268 = uv_1;
    weave = (0.96f + ((0.04f * sin(((_e260.x * 260f) * _e264))) * sin((_e268.y * 260f))));
    let _e282 = weave;
    let _e284 = pureHue;
    let _e285 = dabMask;
    paintRgb = mix((vec3<f32>(0.95f, 0.92f, 0.84f) * _e282), _e284, vec3(_e285));
    let _e289 = baseCol;
    let _e291 = paintRgb;
    let _e292 = env;
    finalRgb = mix(_e289.xyz, _e291, vec3(_e292));
    let _e296 = baseCol;
    let _e298 = dabCol;
    let _e300 = env;
    finalAlpha = mix(_e296.w, _e298.w, _e300);
    let _e303 = finalRgb;
    let _e304 = finalAlpha;
    return vec4<f32>(_e303.x, _e303.y, _e303.z, _e304);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
