// SPDX-License-Identifier: MIT
// BowTieHorizontal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by huynx; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bottom_left: vec2<f32> = vec2<f32>(0f, 1f);

const glt_bottom_right: vec2<f32> = vec2<f32>(1f, 1f);

const glt_top_left: vec2<f32> = vec2<f32>(0f, 0f);

const glt_top_right: vec2<f32> = vec2<f32>(1f, 0f);

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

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
    let _e14 = p1_1;
    let _e16 = p3_1;
    let _e19 = p2_1;
    let _e21 = p3_1;
    let _e25 = p2_1;
    let _e27 = p3_1;
    let _e30 = p1_1;
    let _e32 = p3_1;
    return (((_e14.x - _e16.x) * (_e19.y - _e21.y)) - ((_e25.x - _e27.x) * (_e30.y - _e32.y)));
}

fn glt_PointInTriangle(pt: vec2<f32>, p1_2: vec2<f32>, p2_2: vec2<f32>, p3_2: vec2<f32>) -> bool {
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
    let _e19 = pt_1;
    let _e20 = p1_3;
    let _e21 = p2_3;
    let _e22 = glt_check(_e19, _e20, _e21);
    b1_ = (_e22 < 0f);
    let _e25 = pt_1;
    let _e26 = p2_3;
    let _e27 = p3_3;
    let _e28 = glt_check(_e25, _e26, _e27);
    b2_ = (_e28 < 0f);
    let _e31 = pt_1;
    let _e32 = p3_3;
    let _e33 = p1_3;
    let _e34 = glt_check(_e31, _e32, _e33);
    b3_ = (_e34 < 0f);
    let _e37 = b1_;
    let _e38 = b2_;
    let _e40 = b2_;
    let _e41 = b3_;
    return ((_e37 == _e38) && (_e40 == _e41));
}

fn glt_in_left_triangle(p_4: vec2<f32>) -> bool {
    var p_5: vec2<f32>;
    var vertex1_: vec2<f32>;
    var vertex2_: vec2<f32>;
    var vertex3_: vec2<f32>;

    p_5 = p_4;
    let _e13 = glt_progress;
    vertex1_ = vec2<f32>(_e13, 0.5f);
    let _e18 = glt_progress;
    vertex2_ = vec2<f32>(0f, (0.5f - _e18));
    let _e23 = glt_progress;
    vertex3_ = vec2<f32>(0f, (0.5f + _e23));
    let _e26 = p_5;
    let _e27 = vertex1_;
    let _e28 = vertex2_;
    let _e29 = vertex3_;
    let _e30 = glt_PointInTriangle(_e26, _e27, _e28, _e29);
    if _e30 {
        {
            return true;
        }
    }
    return false;
}

fn glt_in_right_triangle(p_6: vec2<f32>) -> bool {
    var p_7: vec2<f32>;
    var vertex1_1: vec2<f32>;
    var vertex2_1: vec2<f32>;
    var vertex3_1: vec2<f32>;

    p_7 = p_6;
    let _e14 = glt_progress;
    vertex1_1 = vec2<f32>((1f - _e14), 0.5f);
    let _e20 = glt_progress;
    vertex2_1 = vec2<f32>(1f, (0.5f - _e20));
    let _e25 = glt_progress;
    vertex3_1 = vec2<f32>(1f, (0.5f + _e25));
    let _e28 = p_7;
    let _e29 = vertex1_1;
    let _e30 = vertex2_1;
    let _e31 = vertex3_1;
    let _e32 = glt_PointInTriangle(_e28, _e29, _e30, _e31);
    if _e32 {
        {
            return true;
        }
    }
    return false;
}

fn glt_blur_edge(bot1_: vec2<f32>, bot2_: vec2<f32>, top: vec2<f32>, testPt: vec2<f32>) -> f32 {
    var bot1_1: vec2<f32>;
    var bot2_1: vec2<f32>;
    var top_1: vec2<f32>;
    var testPt_1: vec2<f32>;
    var lineDir: vec2<f32>;
    var perpDir: vec2<f32>;
    var dirToPt1_: vec2<f32>;
    var dist1_: f32;
    var min_dist: f32;

    bot1_1 = bot1_;
    bot2_1 = bot2_;
    top_1 = top;
    testPt_1 = testPt;
    let _e16 = bot1_1;
    let _e17 = top_1;
    lineDir = (_e16 - _e17);
    let _e20 = lineDir;
    let _e22 = lineDir;
    perpDir = vec2<f32>(_e20.y, -(_e22.x));
    let _e27 = bot1_1;
    let _e28 = testPt_1;
    dirToPt1_ = (_e27 - _e28);
    let _e31 = perpDir;
    let _e33 = dirToPt1_;
    dist1_ = abs(dot(normalize(_e31), _e33));
    let _e37 = bot2_1;
    let _e38 = top_1;
    lineDir = (_e37 - _e38);
    let _e40 = lineDir;
    let _e42 = lineDir;
    perpDir = vec2<f32>(_e40.y, -(_e42.x));
    let _e46 = bot2_1;
    let _e47 = testPt_1;
    dirToPt1_ = (_e46 - _e47);
    let _e49 = perpDir;
    let _e51 = dirToPt1_;
    let _e54 = dist1_;
    min_dist = min(abs(dot(normalize(_e49), _e51)), _e54);
    let _e57 = min_dist;
    if (_e57 < 0.005f) {
        {
            let _e60 = min_dist;
            return (_e60 / 0.005f);
        }
    } else {
        {
            return 1f;
        }
    }
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var vertex1_2: vec2<f32>;
    var vertex2_2: vec2<f32>;
    var vertex3_2: vec2<f32>;
    var vertex1_3: vec2<f32>;
    var vertex2_3: vec2<f32>;
    var vertex3_3: vec2<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e11 = glt_in_left_triangle(_e10);
    if _e11 {
        {
            let _e12 = glt_progress;
            if (_e12 < 0.1f) {
                {
                    let _e15 = uv_1;
                    let _e16 = glt_getFromColor(_e15);
                    return _e16;
                }
            }
            let _e17 = uv_1;
            if (_e17.x < 0.5f) {
                {
                    let _e21 = glt_progress;
                    vertex1_2 = vec2<f32>(_e21, 0.5f);
                    let _e27 = glt_progress;
                    vertex2_2 = vec2<f32>(0f, (0.5f - _e27));
                    let _e33 = glt_progress;
                    vertex3_2 = vec2<f32>(0f, (0.5f + _e33));
                    let _e37 = uv_1;
                    let _e38 = glt_getFromColor(_e37);
                    let _e39 = uv_1;
                    let _e40 = glt_getToColor(_e39);
                    let _e41 = vertex2_2;
                    let _e42 = vertex3_2;
                    let _e43 = vertex1_2;
                    let _e44 = uv_1;
                    let _e45 = glt_blur_edge(_e41, _e42, _e43, _e44);
                    return mix(_e38, _e40, vec4(_e45));
                }
            } else {
                {
                    let _e48 = uv_1;
                    let _e49 = glt_getToColor(_e48);
                    return _e49;
                }
            }
        }
    } else {
        let _e50 = uv_1;
        let _e51 = glt_in_right_triangle(_e50);
        if _e51 {
            {
                let _e52 = uv_1;
                if (_e52.x >= 0.5f) {
                    {
                        let _e57 = glt_progress;
                        vertex1_3 = vec2<f32>((1f - _e57), 0.5f);
                        let _e64 = glt_progress;
                        vertex2_3 = vec2<f32>(1f, (0.5f - _e64));
                        let _e70 = glt_progress;
                        vertex3_3 = vec2<f32>(1f, (0.5f + _e70));
                        let _e74 = uv_1;
                        let _e75 = glt_getFromColor(_e74);
                        let _e76 = uv_1;
                        let _e77 = glt_getToColor(_e76);
                        let _e78 = vertex2_3;
                        let _e79 = vertex3_3;
                        let _e80 = vertex1_3;
                        let _e81 = uv_1;
                        let _e82 = glt_blur_edge(_e78, _e79, _e80, _e81);
                        return mix(_e75, _e77, vec4(_e82));
                    }
                } else {
                    {
                        let _e85 = uv_1;
                        let _e86 = glt_getFromColor(_e85);
                        return _e86;
                    }
                }
            }
        } else {
            {
                let _e87 = uv_1;
                let _e88 = glt_getFromColor(_e87);
                return _e88;
            }
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
