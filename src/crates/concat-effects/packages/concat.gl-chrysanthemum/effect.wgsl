// SPDX-License-Identifier: MIT
// Chrysanthemum from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_burstSize: f32 = 1f;

const glt_droop: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_SPOKES: f32 = 34f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(n: f32) -> f32 {
    var n_1: f32;
    var p_4: vec2<f32>;

    n_1 = n;
    let _e9 = n_1;
    p_4 = fract((vec2(_e9) * vec2<f32>(0.1031f, 0.1103f)));
    let _e17 = p_4;
    let _e18 = p_4;
    let _e19 = p_4;
    p_4 = (_e17 + vec2(dot(_e18, (_e19.yx + vec2(33.33f)))));
    let _e27 = p_4;
    let _e29 = p_4;
    let _e32 = p_4;
    return fract(((_e27.x + _e29.y) * _e32.y));
}

fn glt_tauOf(r: f32, R: f32) -> f32 {
    var r_1: f32;
    var R_1: f32;
    var x: f32;
    var local: f32;

    r_1 = r;
    R_1 = R;
    let _e13 = r_1;
    let _e15 = R_1;
    x = (1f - ((0.982f * _e13) / _e15));
    let _e19 = x;
    if (_e19 > 0.018f) {
        let _e22 = x;
        local = (-(log(_e22)) / 4f);
    } else {
        local = 99f;
    }
    let _e29 = local;
    return _e29;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var cover: f32 = 0f;
    var tint: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var fi: f32;
    var start: f32;
    var t: f32;
    var last: bool;
    var local_1: vec2<f32>;
    var c: vec2<f32>;
    var local_2: f32;
    var R_2: f32;
    var d: vec2<f32>;
    var offset: f32;
    var tau: f32;
    var dd: vec2<f32>;
    var spoke: f32;
    var k: i32;
    var age: f32;
    var th: f32;
    var side: f32;
    var da: f32;
    var width: f32;
    var aa: f32;
    var streak: f32;
    var hue: vec3<f32>;
    var hot: f32;
    var head: f32;
    var flash: f32;
    var night: f32;
    var from_: vec4<f32>;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e11 = glt_ratio;
    let _e13 = uv_1;
    q = vec2<f32>((_e9.x * _e11), _e13.y);
    loop {
        let _e24 = i;
        if !((_e24 < 6i)) {
            break;
        }
        {
            let _e31 = i;
            fi = f32(_e31);
            let _e35 = fi;
            start = (0.02f + (_e35 * 0.125f));
            let _e40 = glt_progress;
            let _e41 = start;
            t = ((_e40 - _e41) / 0.36f);
            let _e46 = i;
            last = (_e46 == 5i);
            let _e50 = last;
            if _e50 {
                let _e52 = glt_ratio;
                local_1 = vec2<f32>((0.5f * _e52), 0.62f);
            } else {
                let _e58 = fi;
                let _e63 = glt_hash11_(((_e58 * 7.1f) + 1f));
                let _e66 = glt_ratio;
                let _e70 = fi;
                let _e75 = glt_hash11_(((_e70 * 3.7f) + 9f));
                local_1 = vec2<f32>(((0.12f + (0.76f * _e63)) * _e66), (0.42f + (0.4f * _e75)));
            }
            let _e80 = local_1;
            c = _e80;
            let _e84 = fi;
            let _e89 = glt_hash11_(((_e84 * 5.3f) + 4f));
            let _e93 = glt_ratio;
            let _e97 = last;
            if _e97 {
                local_2 = 1.6f;
            } else {
                local_2 = 1f;
            }
            let _e101 = local_2;
            R_2 = (((glt_burstSize * (0.42f + (0.2f * _e89))) * max(_e93, 1f)) * _e101);
            let _e104 = t;
            let _e107 = q;
            let _e108 = c;
            let _e111 = R_2;
            if ((_e104 > 0f) && (length((_e107 - _e108)) < ((_e111 * 1.25f) + 0.25f))) {
                {
                    let _e120 = q;
                    let _e121 = c;
                    d = (_e120 - _e121);
                    let _e124 = fi;
                    let _e125 = glt_hash11_(_e124);
                    offset = ((_e125 * 10f) + 0.5f);
                    tau = 0f;
                    let _e133 = d;
                    dd = _e133;
                    spoke = 0f;
                    k = 0i;
                    loop {
                        let _e139 = k;
                        if !((_e139 < 2i)) {
                            break;
                        }
                        {
                            let _e146 = d;
                            let _e151 = tau;
                            let _e155 = tau;
                            dd = (_e146 + vec2<f32>(0f, ((0.225f * min(_e151, 2f)) * _e155)));
                            let _e159 = dd;
                            let _e161 = dd;
                            let _e169 = offset;
                            spoke = floor(((((atan2(_e159.y, _e161.x) / 6.2831855f) * glt_SPOKES) + _e169) + 0.5f));
                            let _e174 = dd;
                            let _e176 = R_2;
                            let _e179 = spoke;
                            let _e186 = fi;
                            let _e190 = glt_hash11_((((_e179 - (floor((_e179 / glt_SPOKES)) * glt_SPOKES)) * 1.7f) + (_e186 * 13f)));
                            let _e194 = glt_tauOf(length(_e174), (_e176 * (0.8f + (0.2f * _e190))));
                            tau = _e194;
                        }
                        continuing {
                            let _e143 = k;
                            k = (_e143 + 1i);
                        }
                    }
                    let _e195 = t;
                    let _e196 = tau;
                    age = (_e195 - _e196);
                    let _e199 = spoke;
                    let _e200 = offset;
                    th = ((((_e199 - _e200) * 2f) * glt_PI) / glt_SPOKES);
                    let _e207 = th;
                    let _e209 = dd;
                    let _e212 = th;
                    let _e214 = dd;
                    let _e219 = dd;
                    side = (abs(((cos(_e207) * _e209.y) - (sin(_e212) * _e214.x))) / max(length(_e219), 0.0001f));
                    let _e226 = side;
                    da = (1f - ((_e226 * glt_SPOKES) / glt_PI));
                    let _e235 = age;
                    width = mix(0.12f, 1.08f, smoothstep(0.1f, 1f, _e235));
                    let _e245 = dd;
                    aa = ((0.136f / (6.2831855f * max(length(_e245), 0.01f))) + 0.04f);
                    let _e255 = width;
                    let _e256 = aa;
                    let _e258 = width;
                    let _e259 = aa;
                    let _e262 = da;
                    let _e267 = age;
                    streak = ((1f - smoothstep((_e255 - _e256), (_e258 + _e259), (1f - _e262))) * step(0f, _e267));
                    let _e271 = cover;
                    let _e272 = streak;
                    cover = max(_e271, _e272);
                    let _e277 = fi;
                    let _e280 = glt_hash11_((_e277 * 2.9f));
                    hue = (vec3(0.6f) + (0.4f * cos((6.283f * (vec3(_e280) + vec3<f32>(0f, 0.33f, 0.67f))))));
                    let _e293 = streak;
                    let _e294 = age;
                    let _e305 = t;
                    hot = ((_e293 * exp((-(max(_e294, 0f)) * 7f))) * (1f - smoothstep(0.6f, 1.2f, _e305)));
                    let _e310 = age;
                    let _e312 = age;
                    let _e319 = da;
                    let _e323 = age;
                    head = ((exp(((-(_e310) * _e312) * 900f)) * smoothstep(0f, 0.35f, _e319)) * step(0f, _e323));
                    let _e327 = d;
                    let _e334 = t;
                    let _e343 = cover;
                    flash = (((exp(((-(length(_e327)) * 9f) / glt_burstSize)) * exp((-(_e334) * 18f))) * 2.5f) * (1f - _e343));
                    let _e347 = tint;
                    let _e348 = hot;
                    let _e349 = head;
                    let _e353 = flash;
                    let _e356 = glt_progress;
                    let _e359 = hue;
                    tint = (_e347 + ((((_e348 + (_e349 * 1.5f)) + _e353) * (1f - _e356)) * _e359));
                }
            }
        }
        continuing {
            let _e28 = i;
            i = (_e28 + 1i);
        }
    }
    let _e362 = cover;
    let _e365 = glt_progress;
    cover = max(_e362, smoothstep(0.86f, 1f, _e365));
    let _e370 = glt_progress;
    night = (1f - (0.35f * sin((glt_PI * _e370))));
    let _e376 = uv_1;
    let _e377 = glt_getFromColor(_e376);
    from_ = _e377;
    let _e379 = from_;
    let _e381 = night;
    let _e382 = (_e379.xyz * _e381);
    let _e383 = from_;
    let _e389 = uv_1;
    let _e390 = glt_getToColor(_e389);
    let _e391 = cover;
    col = mix(vec4<f32>(_e382.x, _e382.y, _e382.z, _e383.w), _e390, vec4(_e391));
    let _e395 = col;
    let _e397 = tint;
    let _e403 = min((_e395.xyz + (_e397 * 0.8f)), vec3(1f));
    let _e404 = col;
    return vec4<f32>(_e403.x, _e403.y, _e403.z, _e404.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
