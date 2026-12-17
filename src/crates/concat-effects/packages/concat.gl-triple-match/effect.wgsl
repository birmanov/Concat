// SPDX-License-Identifier: MIT
// TripleMatch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_flash: f32 = 0.8f;

const glt_boardColor: vec4<f32> = vec4<f32>(0.07f, 0.07f, 0.09f, 1f);

const glt_R: f32 = 6f;

const glt_ROUND: f32 = 0.145f;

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
    var q: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    q = fract((_e9.xyx * 0.1031f));
    let _e15 = q;
    let _e16 = q;
    let _e17 = q;
    q = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = q;
    let _e27 = q;
    let _e30 = q;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_group(c: f32, r: f32) -> f32 {
    var c_1: f32;
    var r_1: f32;

    c_1 = c;
    r_1 = r;
    let _e11 = c_1;
    let _e12 = r_1;
    let _e14 = (_e12 * 2f);
    return floor(((_e11 + (_e14 - (floor((_e14 / 3f)) * 3f))) / 3f));
}

fn glt_matchRow(c_2: f32, r_2: f32) -> f32 {
    var c_3: f32;
    var r_3: f32;
    var g: f32;
    var par: f32;
    var n: f32;
    var local: f32;

    c_3 = c_2;
    r_3 = r_2;
    let _e11 = c_3;
    let _e12 = r_3;
    let _e13 = glt_group(_e11, _e12);
    g = _e13;
    let _e15 = g;
    par = (_e15 - (floor((_e15 / 2f)) * 2f));
    let _e22 = r_3;
    let _e24 = par;
    n = floor(((((glt_R - _e22) - _e24) + 1f) / 2f));
    let _e32 = n;
    if (_e32 > 0f) {
        let _e35 = par;
        let _e37 = g;
        let _e38 = r_3;
        let _e42 = glt_hash(vec2<f32>(_e37, (_e38 + 7f)));
        let _e43 = n;
        local = (_e35 + (2f * floor((_e42 * _e43))));
    } else {
        local = 0f;
    }
    let _e50 = local;
    return _e50;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var C: f32;
    var c_4: f32;
    var yp: f32;
    var env: f32;
    var rt: f32;
    var r_4: f32;
    var u: f32;
    var yr: f32;
    var jit: f32;
    var local_1: f32;
    var pop: f32;
    var local_2: f32;
    var x: f32;
    var g_1: f32;
    var q_1: f32;
    var shift: f32 = 0f;
    var popping: bool = false;
    var hole: bool = false;
    var fy: f32;
    var h: f32;
    var row: f32;
    var isTo: bool;
    var k: i32 = 0i;
    var i: f32;
    var suv: vec2<f32>;
    var local_3: vec4<f32>;
    var col: vec4<f32>;
    var local_4: vec2<f32>;
    var s: f32 = 1f;
    var fl: f32;
    var d: vec2<f32>;
    var aspect: vec2<f32>;
    var rr: f32;
    var sd: f32;
    var inside: f32;

    uv_1 = uv;
    let _e9 = glt_ratio;
    C = floor(((glt_R * _e9) + 0.5f));
    let _e15 = uv_1;
    let _e17 = C;
    let _e20 = C;
    c_4 = min(floor((_e15.x * _e17)), (_e20 - 1f));
    let _e25 = uv_1;
    yp = (_e25.y * glt_R);
    let _e31 = glt_progress;
    let _e36 = glt_progress;
    env = (smoothstep(0f, 0.05f, _e31) * (1f - smoothstep(0.93f, 1f, _e36)));
    let _e41 = glt_progress;
    rt = ((_e41 - 0.06f) / glt_ROUND);
    let _e46 = rt;
    r_4 = clamp(floor(_e46), 0f, glt_R);
    let _e51 = rt;
    let _e52 = r_4;
    u = (_e51 - _e52);
    let _e55 = c_4;
    let _e56 = r_4;
    let _e57 = glt_matchRow(_e55, _e56);
    yr = _e57;
    let _e59 = c_4;
    let _e60 = r_4;
    let _e61 = glt_group(_e59, _e60);
    let _e62 = r_4;
    let _e66 = glt_hash(vec2<f32>(_e61, (_e62 + 19f)));
    jit = (_e66 * 0.3f);
    let _e70 = r_4;
    if (_e70 < glt_R) {
        let _e72 = u;
        let _e73 = jit;
        local_1 = clamp(((_e72 - _e73) / 0.25f), 0f, 1f);
    } else {
        local_1 = 0f;
    }
    let _e82 = local_1;
    pop = _e82;
    let _e84 = r_4;
    if (_e84 < glt_R) {
        let _e86 = u;
        let _e87 = jit;
        local_2 = clamp((((_e86 - _e87) - 0.24f) / 0.36f), 0f, 1f);
    } else {
        local_2 = 0f;
    }
    let _e98 = local_2;
    x = _e98;
    let _e100 = x;
    let _e101 = x;
    g_1 = (_e100 * _e101);
    let _e104 = g_1;
    let _e107 = u;
    let _e108 = jit;
    let _e121 = x;
    g_1 = (_e104 - ((0.06f * sin((3.1415927f * clamp((((_e107 - _e108) - 0.6f) / 0.1f), 0f, 1f)))) * step(1f, _e121)));
    let _e125 = yp;
    q_1 = floor(_e125);
    let _e134 = r_4;
    let _e136 = yp;
    let _e137 = yr;
    if ((_e134 < glt_R) && (_e136 >= _e137)) {
        {
            let _e140 = g_1;
            if (_e140 > 0f) {
                {
                    let _e143 = yp;
                    let _e144 = g_1;
                    q_1 = floor((_e143 + _e144));
                    let _e147 = g_1;
                    shift = _e147;
                    let _e148 = q_1;
                    let _e149 = yr;
                    hole = (_e148 <= _e149);
                }
            } else {
                {
                    let _e151 = q_1;
                    let _e152 = yr;
                    popping = (_e151 == _e152);
                }
            }
        }
    }
    let _e154 = yp;
    let _e155 = shift;
    let _e157 = q_1;
    fy = ((_e154 + _e155) - _e157);
    let _e160 = r_4;
    h = (glt_R - _e160);
    let _e164 = q_1;
    let _e165 = h;
    isTo = (_e164 >= _e165);
    let _e168 = isTo;
    if _e168 {
        {
            let _e169 = q_1;
            let _e170 = h;
            row = (_e169 - _e170);
        }
    } else {
        {
            let _e172 = q_1;
            row = _e172;
            loop {
                let _e175 = k;
                if !((_e175 < 6i)) {
                    break;
                }
                {
                    let _e182 = r_4;
                    let _e185 = k;
                    i = ((_e182 - 1f) - f32(_e185));
                    let _e189 = i;
                    if (_e189 < 0f) {
                        break;
                    }
                    let _e192 = row;
                    let _e193 = c_4;
                    let _e194 = i;
                    let _e195 = glt_matchRow(_e193, _e194);
                    if (_e192 >= _e195) {
                        let _e197 = row;
                        row = (_e197 + 1f);
                    }
                }
                continuing {
                    let _e179 = k;
                    k = (_e179 + 1i);
                }
            }
        }
    }
    let _e200 = uv_1;
    let _e202 = row;
    let _e203 = fy;
    suv = vec2<f32>(_e200.x, clamp(((_e202 + _e203) / glt_R), 0f, 1f));
    let _e211 = isTo;
    if _e211 {
        let _e212 = suv;
        let _e213 = glt_getToColor(_e212);
        local_3 = _e213;
    } else {
        let _e214 = suv;
        let _e215 = glt_getFromColor(_e214);
        local_3 = _e215;
    }
    let _e217 = local_3;
    col = _e217;
    let _e219 = uv_1;
    let _e221 = C;
    let _e224 = fy;
    local_4 = (vec2<f32>(fract((_e219.x * _e221)), _e224) - vec2(0.5f));
    let _e232 = popping;
    if _e232 {
        {
            let _e236 = pop;
            s = (1f - smoothstep(0.35f, 1f, _e236));
            let _e240 = pop;
            fl = sin((3.1415927f * min((_e240 * 1.6f), 1f)));
            let _e248 = col;
            let _e250 = col;
            let _e256 = fl;
            let _e259 = mix(_e250.xyz, vec3<f32>(1f, 0.97f, 0.85f), vec3((glt_flash * _e256)));
            col.x = _e259.x;
            col.y = _e259.y;
            col.z = _e259.z;
            let _e266 = col;
            let _e268 = col;
            let _e272 = fl;
            let _e275 = (_e268.xyz * (1f + (0.3f * _e272)));
            col.x = _e275.x;
            col.y = _e275.y;
            col.z = _e275.z;
        }
    }
    let _e282 = local_4;
    let _e285 = s;
    let _e288 = env;
    d = (abs(_e282) - vec2(((0.5f * _e285) - (0.022f * _e288))));
    let _e294 = glt_ratio;
    let _e296 = C;
    aspect = (vec2<f32>(((glt_R * _e294) / _e296), 1f) / vec2(6f));
    let _e305 = env;
    rr = (0.08f * _e305);
    let _e308 = d;
    let _e309 = rr;
    let _e316 = d;
    let _e318 = d;
    let _e321 = rr;
    let _e326 = rr;
    sd = ((length(max((_e308 + vec2(_e309)), vec2(0f))) + min((max(_e316.x, _e318.y) + _e321), 0f)) - _e326);
    let _e330 = sd;
    let _e331 = aspect;
    let _e333 = aspect;
    inside = clamp((0.5f - (((_e330 * min(_e331.x, _e333.y)) * 1080f) / 1.5f)), 0f, 1f);
    let _e347 = inside;
    let _e348 = env;
    let _e351 = s;
    inside = mix(1f, _e347, max(_e348, step(0.001f, (1f - _e351))));
    let _e356 = hole;
    if _e356 {
        inside = 0f;
    }
    let _e358 = col;
    let _e360 = col;
    let _e364 = env;
    let _e369 = sd;
    let _e373 = (_e360.xyz * (1f - ((0.25f * _e364) * smoothstep(-0.12f, 0f, _e369))));
    col.x = _e373.x;
    col.y = _e373.y;
    col.z = _e373.z;
    let _e380 = col;
    let _e381 = inside;
    return mix(glt_boardColor, _e380, vec4(_e381));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
