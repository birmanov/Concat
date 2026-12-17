// SPDX-License-Identifier: MIT
// BowTie from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by KMojek; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_adjust: f32 = 0.5f;

const glt_reverse: bool = false;

const glt_height: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_check(p1_: vec2<f32>, p2_: vec2<f32>, p3_: vec2<f32>) -> f32 {
    var p1_1: vec2<f32>;
    var p2_1: vec2<f32>;
    var p3_1: vec2<f32>;

    p1_1 = p1_;
    p2_1 = p2_;
    p3_1 = p3_;
    let _e11 = p1_1;
    let _e13 = p3_1;
    let _e16 = p2_1;
    let _e18 = p3_1;
    let _e22 = p2_1;
    let _e24 = p3_1;
    let _e27 = p1_1;
    let _e29 = p3_1;
    return (((_e11.x - _e13.x) * (_e16.y - _e18.y)) - ((_e22.x - _e24.x) * (_e27.y - _e29.y)));
}

fn glt_pointInTriangle(pt: vec2<f32>, p1_2: vec2<f32>, p2_2: vec2<f32>, p3_2: vec2<f32>) -> bool {
    var pt_1: vec2<f32>;
    var p1_3: vec2<f32>;
    var p2_3: vec2<f32>;
    var p3_3: vec2<f32>;
    var b1_: bool;
    var b2_: bool;
    var b3_: bool;

    pt_1 = pt;
    p1_3 = p1_2;
    p2_3 = p2_2;
    p3_3 = p3_2;
    let _e13 = pt_1;
    let _e14 = p1_3;
    let _e15 = p2_3;
    let _e16 = glt_check(_e13, _e14, _e15);
    b1_ = (_e16 < 0f);
    let _e20 = pt_1;
    let _e21 = p2_3;
    let _e22 = p3_3;
    let _e23 = glt_check(_e20, _e21, _e22);
    b2_ = (_e23 < 0f);
    let _e27 = pt_1;
    let _e28 = p3_3;
    let _e29 = p1_3;
    let _e30 = glt_check(_e27, _e28, _e29);
    b3_ = (_e30 < 0f);
    let _e34 = b1_;
    let _e35 = b2_;
    let _e37 = b2_;
    let _e38 = b3_;
    return ((_e34 == _e35) && (_e37 == _e38));
}

fn glt_revealed(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    if glt_reverse {
        let _e8 = uv_1;
        let _e9 = glt_getFromColor(_e8);
        local = _e9;
    } else {
        let _e10 = uv_1;
        let _e11 = glt_getToColor(_e10);
        local = _e11;
    }
    let _e13 = local;
    return _e13;
}

fn glt_covering(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var local_1: vec4<f32>;

    uv_3 = uv_2;
    if glt_reverse {
        let _e8 = uv_3;
        let _e9 = glt_getToColor(_e8);
        local_1 = _e9;
    } else {
        let _e10 = uv_3;
        let _e11 = glt_getFromColor(_e10);
        local_1 = _e11;
    }
    let _e13 = local_1;
    return _e13;
}

fn glt_transition_firstHalf(uv_4: vec2<f32>, prog: f32) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var prog_1: f32;
    var botLeft: vec2<f32>;
    var botRight: vec2<f32>;
    var tip: vec2<f32>;
    var topLeft: vec2<f32>;
    var topRight: vec2<f32>;
    var tip_1: vec2<f32>;

    uv_5 = uv_4;
    prog_1 = prog;
    let _e10 = uv_5;
    if (_e10.y < 0.5f) {
        {
            let _e16 = prog_1;
            botLeft = vec2<f32>(-0f, (_e16 - glt_height));
            let _e21 = prog_1;
            botRight = vec2<f32>(1f, (_e21 - glt_height));
            let _e25 = prog_1;
            tip = vec2<f32>(glt_adjust, _e25);
            let _e28 = uv_5;
            let _e29 = botLeft;
            let _e30 = botRight;
            let _e31 = tip;
            let _e32 = glt_pointInTriangle(_e28, _e29, _e30, _e31);
            if _e32 {
                let _e33 = uv_5;
                let _e34 = glt_revealed(_e33);
                return _e34;
            }
        }
    } else {
        {
            let _e38 = prog_1;
            topLeft = vec2<f32>(-0f, ((1f - _e38) + glt_height));
            let _e45 = prog_1;
            topRight = vec2<f32>(1f, ((1f - _e45) + glt_height));
            let _e51 = prog_1;
            tip_1 = vec2<f32>(glt_adjust, (1f - _e51));
            let _e55 = uv_5;
            let _e56 = topLeft;
            let _e57 = topRight;
            let _e58 = tip_1;
            let _e59 = glt_pointInTriangle(_e55, _e56, _e57, _e58);
            if _e59 {
                let _e60 = uv_5;
                let _e61 = glt_revealed(_e60);
                return _e61;
            }
        }
    }
    let _e62 = uv_5;
    let _e63 = glt_covering(_e62);
    return _e63;
}

fn glt_transition_secondHalf(uv_6: vec2<f32>, prog_2: f32) -> vec4<f32> {
    var uv_7: vec2<f32>;
    var prog_3: f32;
    var top: vec2<f32>;
    var bot: vec2<f32>;
    var tip_2: vec2<f32>;
    var top_1: vec2<f32>;
    var bot_1: vec2<f32>;
    var tip_3: vec2<f32>;

    uv_7 = uv_6;
    prog_3 = prog_2;
    let _e10 = uv_7;
    if (_e10.x > glt_adjust) {
        {
            let _e13 = prog_3;
            top = vec2<f32>((_e13 + glt_height), 1f);
            let _e18 = prog_3;
            bot = vec2<f32>((_e18 + glt_height), -0f);
            let _e26 = prog_3;
            tip_2 = vec2<f32>(mix(glt_adjust, 1f, (2f * (_e26 - 0.5f))), 0.5f);
            let _e34 = uv_7;
            let _e35 = top;
            let _e36 = bot;
            let _e37 = tip_2;
            let _e38 = glt_pointInTriangle(_e34, _e35, _e36, _e37);
            if _e38 {
                let _e39 = uv_7;
                let _e40 = glt_covering(_e39);
                return _e40;
            }
        }
    } else {
        {
            let _e42 = prog_3;
            top_1 = vec2<f32>(((1f - _e42) - glt_height), 1f);
            let _e49 = prog_3;
            bot_1 = vec2<f32>(((1f - _e49) - glt_height), -0f);
            let _e58 = prog_3;
            tip_3 = vec2<f32>(mix(glt_adjust, 0f, (2f * (_e58 - 0.5f))), 0.5f);
            let _e66 = uv_7;
            let _e67 = top_1;
            let _e68 = bot_1;
            let _e69 = tip_3;
            let _e70 = glt_pointInTriangle(_e66, _e67, _e68, _e69);
            if _e70 {
                let _e71 = uv_7;
                let _e72 = glt_covering(_e71);
                return _e72;
            }
        }
    }
    let _e73 = uv_7;
    let _e74 = glt_revealed(_e73);
    return _e74;
}

fn glt_transition(uv_8: vec2<f32>) -> vec4<f32> {
    var uv_9: vec2<f32>;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;

    uv_9 = uv_8;
    if glt_reverse {
        let _e8 = glt_progress;
        if (_e8 < 0.5f) {
            let _e11 = uv_9;
            let _e13 = glt_progress;
            let _e15 = glt_transition_secondHalf(_e11, (1f - _e13));
            local_2 = _e15;
        } else {
            let _e16 = uv_9;
            let _e18 = glt_progress;
            let _e20 = glt_transition_firstHalf(_e16, (1f - _e18));
            local_2 = _e20;
        }
        let _e22 = local_2;
        return _e22;
    } else {
        let _e23 = glt_progress;
        if (_e23 < 0.5f) {
            let _e26 = uv_9;
            let _e27 = glt_progress;
            let _e28 = glt_transition_firstHalf(_e26, _e27);
            local_3 = _e28;
        } else {
            let _e29 = uv_9;
            let _e30 = glt_progress;
            let _e31 = glt_transition_secondHalf(_e29, _e30);
            local_3 = _e31;
        }
        let _e33 = local_3;
        return _e33;
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
