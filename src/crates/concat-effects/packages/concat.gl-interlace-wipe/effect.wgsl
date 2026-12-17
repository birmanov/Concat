// SPDX-License-Identifier: MIT
// InterlaceWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 120f;

const glt_passes: i32 = 5i;

const glt_glow: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var lines: f32 = 120f;
    var cols: f32;
    var n: f32;
    var row: f32;
    var col: f32;
    var p_4: f32;
    var T: f32;
    var bestB: f32 = 0f;
    var light: f32 = 0f;
    var i: i32 = 0i;
    var k: f32;
    var b: f32;
    var u: f32;
    var glowRows: f32;
    var blockRows: f32;
    var sweep: f32;
    var behind: f32;
    var c: vec4<f32>;
    var top: f32;
    var left: f32;

    uv_1 = uv;
    let _e13 = lines;
    let _e14 = glt_ratio;
    cols = max(floor(((_e13 * _e14) + 0.5f)), 1f);
    let _e28 = lines;
    n = max(min(5f, (1f + floor((log2(_e28) + 0.01f)))), 2f);
    let _e39 = uv_1;
    let _e42 = lines;
    let _e45 = lines;
    row = min(floor(((1f - _e39.y) * _e42)), (_e45 - 1f));
    let _e50 = uv_1;
    let _e52 = cols;
    let _e55 = cols;
    col = min(floor((_e50.x * _e52)), (_e55 - 1f));
    let _e60 = glt_progress;
    let _e61 = glt_progress;
    let _e62 = glt_progress;
    let _e66 = glt_progress;
    p_4 = mix(_e60, ((_e61 * _e62) * (3f - (2f * _e66))), 0.5f);
    let _e74 = n;
    T = (1.5f / (_e74 + 0.5f));
    loop {
        let _e85 = i;
        if !((_e85 < 6i)) {
            break;
        }
        {
            let _e92 = n;
            let _e95 = i;
            k = ((_e92 - 1f) - f32(_e95));
            let _e99 = k;
            if (_e99 < 0f) {
                break;
            }
            let _e102 = i;
            b = floor((exp2(f32(_e102)) + 0.5f));
            let _e109 = p_4;
            let _e111 = T;
            let _e113 = k;
            let _e115 = n;
            let _e120 = T;
            u = clamp(((_e109 - (((1f - _e111) * _e113) / (_e115 - 1f))) / _e120), 0f, 1f);
            let _e127 = b;
            let _e130 = lines;
            glowRows = max((1.5f * _e127), (0.05f * _e130));
            let _e134 = lines;
            let _e135 = b;
            blockRows = ceil((_e134 / _e135));
            let _e139 = u;
            let _e140 = blockRows;
            let _e141 = glowRows;
            let _e142 = b;
            sweep = (_e139 * (_e140 + (_e141 / _e142)));
            let _e147 = sweep;
            let _e148 = row;
            let _e149 = b;
            let _e153 = col;
            let _e154 = b;
            let _e159 = cols;
            let _e160 = b;
            behind = ((_e147 - floor((_e148 / _e149))) - ((floor((_e153 / _e154)) + 1f) / ceil((_e159 / _e160))));
            let _e166 = behind;
            if (_e166 >= -0.0001f) {
                {
                    let _e170 = b;
                    bestB = _e170;
                    let _e173 = glowRows;
                    let _e174 = behind;
                    let _e175 = b;
                    light = (1f - smoothstep(0f, _e173, (_e174 * _e175)));
                    break;
                }
            }
        }
        continuing {
            let _e89 = i;
            i = (_e89 + 1i);
        }
    }
    let _e179 = bestB;
    if (_e179 == 0f) {
        let _e182 = uv_1;
        let _e183 = glt_getFromColor(_e182);
        return _e183;
    }
    let _e185 = bestB;
    if (_e185 <= 1f) {
        {
            let _e188 = uv_1;
            let _e189 = glt_getToColor(_e188);
            c = _e189;
        }
    } else {
        {
            let _e190 = row;
            let _e191 = bestB;
            let _e194 = bestB;
            top = (floor((_e190 / _e191)) * _e194);
            let _e197 = col;
            let _e198 = bestB;
            let _e201 = bestB;
            left = (floor((_e197 / _e198)) * _e201);
            let _e204 = left;
            let _e207 = cols;
            let _e210 = top;
            let _e213 = lines;
            let _e217 = glt_getToColor(vec2<f32>(((_e204 + 0.5f) / _e207), (1f - ((_e210 + 0.5f) / _e213))));
            c = _e217;
        }
    }
    let _e218 = c;
    let _e220 = c;
    let _e225 = light;
    let _e228 = c;
    let _e233 = (_e220.xyz + ((0.25f * _e225) * (vec3(1f) - _e228.xyz)));
    c.x = _e233.x;
    c.y = _e233.y;
    c.z = _e233.z;
    let _e240 = c;
    return _e240;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
