// SPDX-License-Identifier: MIT
// BlockSlide from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid: vec2<i32> = vec2<i32>(5i, 4i);

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_stagger: f32 = 0.6f;

const glt_zoom: f32 = 0.35f;

const glt_background: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_MAX_BLOCKS: i32 = 40i;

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
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var vertical: bool = false;
    var local: bool;
    var backward: bool;
    var g: vec2<f32> = vec2<f32>(5f, 4f);
    var local_1: f32;
    var a: f32;
    var local_2: f32;
    var b: f32;
    var local_3: f32;
    var n: f32;
    var local_4: f32;
    var strips: f32;
    var r: f32;
    var local_5: f32;
    var local_6: f32;
    var rowOrder: f32;
    var st: f32 = 0.6f;
    var z: f32 = 0.35f;
    var an: f32;
    var bn: f32;
    var rear: f32;
    var k: i32 = 0i;
    var i: f32;
    var local_7: f32;
    var order: f32;
    var p_6: f32;
    var pin: f32;
    var local_8: f32;
    var zi: f32;
    var sFrom: f32;
    var sTo: f32;
    var l: vec4<f32>;
    var inFrom: bool;
    var inTo: bool;
    var local_9: vec2<f32>;
    var q: vec2<f32>;
    var local_10: vec2<f32>;
    var local_11: vec4<f32>;

    uv_1 = uv;
    let _e21 = vertical;
    if _e21 {
        local = false;
    } else {
        local = false;
    }
    let _e33 = local;
    backward = _e33;
    let _e49 = vertical;
    if _e49 {
        let _e50 = uv_1;
        local_1 = _e50.y;
    } else {
        let _e52 = uv_1;
        local_1 = _e52.x;
    }
    let _e55 = local_1;
    a = _e55;
    let _e57 = vertical;
    if _e57 {
        let _e58 = uv_1;
        local_2 = _e58.x;
    } else {
        let _e60 = uv_1;
        local_2 = _e60.y;
    }
    let _e63 = local_2;
    b = _e63;
    let _e65 = backward;
    if _e65 {
        let _e67 = a;
        a = (1f - _e67);
    }
    let _e69 = vertical;
    if _e69 {
        let _e70 = g;
        local_3 = _e70.y;
    } else {
        let _e72 = g;
        local_3 = _e72.x;
    }
    let _e75 = local_3;
    n = min(_e75, 40f);
    let _e80 = vertical;
    if _e80 {
        let _e81 = g;
        local_4 = _e81.x;
    } else {
        let _e83 = g;
        local_4 = _e83.y;
    }
    let _e86 = local_4;
    strips = _e86;
    let _e88 = b;
    let _e89 = strips;
    let _e92 = strips;
    r = min(floor((_e88 * _e89)), (_e92 - 1f));
    let _e97 = strips;
    if (_e97 > 1f) {
        let _e100 = vertical;
        if _e100 {
            let _e101 = r;
            local_5 = _e101;
        } else {
            let _e102 = strips;
            let _e105 = r;
            local_5 = ((_e102 - 1f) - _e105);
        }
        let _e108 = local_5;
        let _e109 = strips;
        local_6 = (_e108 / (_e109 - 1f));
    } else {
        local_6 = 0f;
    }
    let _e115 = local_6;
    rowOrder = _e115;
    let _e127 = a;
    let _e128 = n;
    an = (_e127 * _e128);
    let _e131 = b;
    let _e132 = strips;
    let _e134 = r;
    bn = ((_e131 * _e132) - _e134);
    let _e137 = glt_progress;
    let _e138 = st;
    let _e139 = rowOrder;
    let _e146 = st;
    rear = clamp(((_e137 - (_e138 * mix(_e139, 1f, 0.2f))) / (1f - _e146)), 0f, 1f);
    let _e153 = rear;
    let _e154 = rear;
    let _e158 = rear;
    rear = ((_e153 * _e154) * (3f - (2f * _e158)));
    loop {
        let _e164 = k;
        if !((_e164 < glt_MAX_BLOCKS)) {
            break;
        }
        {
            let _e170 = k;
            i = f32(_e170);
            let _e173 = i;
            let _e174 = n;
            if (_e173 >= _e174) {
                break;
            }
            let _e176 = rowOrder;
            let _e177 = n;
            if (_e177 > 1f) {
                let _e180 = n;
                let _e183 = i;
                let _e185 = n;
                local_7 = (((_e180 - 1f) - _e183) / (_e185 - 1f));
            } else {
                local_7 = 0f;
            }
            let _e191 = local_7;
            order = mix(_e176, _e191, 0.2f);
            let _e195 = glt_progress;
            let _e196 = st;
            let _e197 = order;
            let _e201 = st;
            p_6 = clamp(((_e195 - (_e196 * _e197)) / (1f - _e201)), 0f, 1f);
            let _e208 = p_6;
            let _e209 = p_6;
            let _e213 = p_6;
            p_6 = ((_e208 * _e209) * (3f - (2f * _e213)));
            let _e220 = rear;
            let _e223 = n;
            let _e226 = i;
            let _e228 = n;
            pin = max(0f, (1f - ((1f - _e220) * (1f + (((_e223 - 1f) - _e226) / _e228)))));
            let _e235 = i;
            let _e236 = r;
            let _e241 = glt_hash((vec2<f32>(_e235, _e236) + vec2(3.7f)));
            if (_e241 < 0.5f) {
                let _e244 = z;
                local_8 = _e244;
            } else {
                local_8 = 0f;
            }
            let _e247 = local_8;
            zi = _e247;
            let _e250 = zi;
            let _e251 = p_6;
            let _e253 = p_6;
            sFrom = (1f - ((_e250 * _e251) * _e253));
            let _e258 = zi;
            let _e260 = pin;
            let _e264 = pin;
            sTo = (1f - ((_e258 * (1f - _e260)) * (1f - _e264)));
            let _e269 = an;
            let _e270 = i;
            let _e272 = p_6;
            let _e273 = n;
            let _e278 = sFrom;
            let _e282 = sFrom;
            let _e284 = bn;
            let _e287 = sFrom;
            let _e291 = sFrom;
            let _e293 = an;
            let _e294 = i;
            let _e296 = pin;
            let _e299 = n;
            let _e304 = sTo;
            let _e308 = sTo;
            let _e310 = bn;
            let _e313 = sTo;
            let _e317 = sTo;
            l = vec4<f32>(((((_e269 - _e270) - (_e272 * _e273)) - (0.5f * (1f - _e278))) / _e282), ((_e284 - (0.5f * (1f - _e287))) / _e291), ((((_e293 - _e294) - ((_e296 - 1f) * _e299)) - (0.5f * (1f - _e304))) / _e308), ((_e310 - (0.5f * (1f - _e313))) / _e317));
            let _e321 = l;
            let _e327 = l;
            inFrom = (all((_e321.xy >= vec2(0f))) && all((_e327.xy < vec2(1f))));
            let _e335 = l;
            let _e341 = l;
            inTo = (all((_e335.zw >= vec2(0f))) && all((_e341.zw < vec2(1f))));
            let _e349 = inFrom;
            let _e350 = inTo;
            if (_e349 || _e350) {
                {
                    let _e352 = i;
                    let _e353 = r;
                    let _e355 = inTo;
                    if _e355 {
                        let _e356 = l;
                        local_9 = _e356.zw;
                    } else {
                        let _e358 = l;
                        local_9 = _e358.xy;
                    }
                    let _e361 = local_9;
                    let _e363 = n;
                    let _e364 = strips;
                    q = ((vec2<f32>(_e352, _e353) + _e361) / vec2<f32>(_e363, _e364));
                    let _e368 = backward;
                    if _e368 {
                        let _e371 = q;
                        q.x = (1f - _e371.x);
                    }
                    let _e374 = vertical;
                    if _e374 {
                        let _e375 = q;
                        local_10 = _e375.yx;
                    } else {
                        let _e377 = q;
                        local_10 = _e377;
                    }
                    let _e379 = local_10;
                    q = _e379;
                    let _e380 = inTo;
                    if _e380 {
                        let _e381 = q;
                        let _e382 = glt_getToColor(_e381);
                        local_11 = _e382;
                    } else {
                        let _e383 = q;
                        let _e384 = glt_getFromColor(_e383);
                        local_11 = _e384;
                    }
                    let _e386 = local_11;
                    return _e386;
                }
            }
        }
        continuing {
            let _e167 = k;
            k = (_e167 + 1i);
        }
    }
    return glt_background;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
