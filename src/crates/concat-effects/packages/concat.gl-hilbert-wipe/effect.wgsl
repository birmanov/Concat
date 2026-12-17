// SPDX-License-Identifier: MIT
// HilbertWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ribbonWidth: f32 = 0.24f;

const glt_glowColor: vec4<f32> = vec4<f32>(0.35f, 0.85f, 1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hilbertIndex(cell: vec2<f32>) -> f32 {
    var cell_1: vec2<f32>;
    var x: f32;
    var y: f32;
    var d: f32 = 0f;
    var s: f32 = 8f;
    var i: i32 = 0i;
    var rx: f32;
    var ry: f32;
    var q: f32;
    var tmp: f32;

    cell_1 = cell;
    let _e7 = cell_1;
    x = clamp(floor(_e7.x), 0f, 15f);
    let _e14 = cell_1;
    y = clamp(floor(_e14.y), 0f, 15f);
    loop {
        let _e27 = i;
        if !((_e27 < 4i)) {
            break;
        }
        {
            let _e34 = s;
            let _e35 = x;
            rx = step(_e34, _e35);
            let _e38 = s;
            let _e39 = y;
            ry = step(_e38, _e39);
            let _e42 = rx;
            let _e44 = ry;
            let _e48 = rx;
            let _e50 = ry;
            q = ((_e42 * (3f - _e44)) + ((1f - _e48) * _e50));
            let _e54 = d;
            let _e55 = s;
            let _e56 = s;
            let _e58 = q;
            d = (_e54 + ((_e55 * _e56) * _e58));
            let _e61 = x;
            let _e62 = rx;
            let _e63 = s;
            x = (_e61 - (_e62 * _e63));
            let _e66 = y;
            let _e67 = ry;
            let _e68 = s;
            y = (_e66 - (_e67 * _e68));
            let _e71 = ry;
            if (_e71 < 0.5f) {
                {
                    let _e74 = rx;
                    if (_e74 > 0.5f) {
                        {
                            let _e77 = s;
                            let _e80 = x;
                            x = ((_e77 - 1f) - _e80);
                            let _e82 = s;
                            let _e85 = y;
                            y = ((_e82 - 1f) - _e85);
                        }
                    }
                    let _e87 = x;
                    tmp = _e87;
                    let _e89 = y;
                    x = _e89;
                    let _e90 = tmp;
                    y = _e90;
                }
            }
            let _e91 = s;
            s = (_e91 * 0.5f);
        }
        continuing {
            let _e31 = i;
            i = (_e31 + 1i);
        }
    }
    let _e94 = d;
    return _e94;
}

fn glt_distToSegment(p_4: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;
    var h: f32;

    p_5 = p_4;
    a_1 = a;
    b_1 = b;
    let _e11 = p_5;
    let _e12 = a_1;
    pa = (_e11 - _e12);
    let _e15 = b_1;
    let _e16 = a_1;
    ba = (_e15 - _e16);
    let _e19 = pa;
    let _e20 = ba;
    let _e22 = ba;
    let _e23 = ba;
    h = clamp((dot(_e19, _e20) / dot(_e22, _e23)), 0f, 1f);
    let _e30 = pa;
    let _e31 = ba;
    let _e32 = h;
    return length((_e30 - (_e31 * _e32)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var gridPos: vec2<f32>;
    var cell_2: vec2<f32>;
    var local: vec2<f32>;
    var d0_: f32;
    var dist: f32;
    var tCell: f32;
    var localP: f32;
    var aa: f32 = 0.04f;
    var baseW: f32 = 0.24f;
    var halfW: f32;
    var ribbonMask: f32;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var baseCol: vec4<f32>;
    var edgeGlow: f32;
    var finalRgb: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    gridPos = (_e7 * 16f);
    let _e11 = gridPos;
    cell_2 = floor(clamp(_e11, vec2(0f), vec2(15.999f)));
    let _e19 = gridPos;
    local = (fract(_e19) - vec2(0.5f));
    let _e25 = cell_2;
    let _e26 = glt_hilbertIndex(_e25);
    d0_ = _e26;
    let _e28 = local;
    dist = length(_e28);
    let _e31 = cell_2;
    let _e35 = cell_2;
    let _e40 = glt_hilbertIndex((_e35 + vec2<f32>(1f, 0f)));
    let _e41 = d0_;
    if ((_e31.x < 15f) && (abs((_e40 - _e41)) < 1.5f)) {
        {
            let _e47 = dist;
            let _e48 = local;
            let _e54 = glt_distToSegment(_e48, vec2(0f), vec2<f32>(0.5f, 0f));
            dist = min(_e47, _e54);
        }
    }
    let _e56 = cell_2;
    let _e60 = cell_2;
    let _e66 = glt_hilbertIndex((_e60 + vec2<f32>(-1f, 0f)));
    let _e67 = d0_;
    if ((_e56.x > 0f) && (abs((_e66 - _e67)) < 1.5f)) {
        {
            let _e73 = dist;
            let _e74 = local;
            let _e81 = glt_distToSegment(_e74, vec2(0f), vec2<f32>(-0.5f, 0f));
            dist = min(_e73, _e81);
        }
    }
    let _e83 = cell_2;
    let _e87 = cell_2;
    let _e92 = glt_hilbertIndex((_e87 + vec2<f32>(0f, 1f)));
    let _e93 = d0_;
    if ((_e83.y < 15f) && (abs((_e92 - _e93)) < 1.5f)) {
        {
            let _e99 = dist;
            let _e100 = local;
            let _e106 = glt_distToSegment(_e100, vec2(0f), vec2<f32>(0f, 0.5f));
            dist = min(_e99, _e106);
        }
    }
    let _e108 = cell_2;
    let _e112 = cell_2;
    let _e118 = glt_hilbertIndex((_e112 + vec2<f32>(0f, -1f)));
    let _e119 = d0_;
    if ((_e108.y > 0f) && (abs((_e118 - _e119)) < 1.5f)) {
        {
            let _e125 = dist;
            let _e126 = local;
            let _e133 = glt_distToSegment(_e126, vec2(0f), vec2<f32>(0f, -0.5f));
            dist = min(_e125, _e133);
        }
    }
    let _e135 = d0_;
    tCell = (_e135 / 255f);
    let _e139 = tCell;
    let _e142 = tCell;
    let _e147 = glt_progress;
    localP = smoothstep((_e139 * 0.55f), ((_e142 * 0.55f) + 0.45f), _e147);
    let _e157 = aa;
    let _e163 = localP;
    let _e165 = baseW;
    let _e166 = aa;
    let _e174 = localP;
    let _e177 = baseW;
    halfW = (((-(_e157) * 1.5f) + (smoothstep(0f, 0.38f, _e163) * (_e165 + (_e166 * 1.5f)))) + (smoothstep(0.32f, 1f, _e174) * (0.82f - _e177)));
    let _e182 = halfW;
    let _e183 = aa;
    let _e185 = halfW;
    let _e186 = aa;
    let _e188 = dist;
    ribbonMask = smoothstep((_e182 + _e183), (_e185 - _e186), _e188);
    let _e191 = uv_1;
    let _e192 = glt_getFromColor(_e191);
    fromCol = _e192;
    let _e194 = uv_1;
    let _e195 = glt_getToColor(_e194);
    toCol = _e195;
    let _e197 = fromCol;
    let _e198 = toCol;
    let _e199 = ribbonMask;
    baseCol = mix(_e197, _e198, vec4(_e199));
    let _e203 = aa;
    let _e207 = dist;
    let _e208 = halfW;
    let _e214 = localP;
    let _e217 = localP;
    edgeGlow = (((smoothstep((_e203 * 3f), 0f, abs((_e207 - _e208))) * 4f) * _e214) * (1f - _e217));
    let _e221 = baseCol;
    let _e239 = edgeGlow;
    let _e243 = baseCol;
    finalRgb = (_e221.xyz + (((vec3<f32>(0.35f, 0.85f, 1f) * _e239) * 0.85f) * _e243.w));
    let _e248 = finalRgb;
    let _e249 = baseCol;
    return vec4<f32>(_e248.x, _e248.y, _e248.z, _e249.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
