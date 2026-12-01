.class public final Lginlemon/flower/glass/SLLiquid2Shader;
.super Ljava/lang/Object;


# static fields
.field public static final AGSL_DISPERSION:Ljava/lang/String; = "\nuniform shader content;\n\nuniform float2 size;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\nuniform float2 chromaticAberration;\nuniform float2 contentScale;\nuniform float2 contentTranslate;\nuniform float saturation;\nuniform float edgeHighlightStrength;\nuniform float highlightConcentration;\nuniform float edgeProfile;\n\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\n\nfloat sdRoundedRect(float2 coord, float2 halfSize, float4 radii) {\n    float r = radiusAt(coord, radii);\n    float2 innerHalfSize = halfSize - float2(r);\n    float2 cornerCoord = abs(coord) - innerHalfSize;\n\n    float outside = length(max(cornerCoord, 0.0)) - r;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\n\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float4 radii) {\n    float r = radiusAt(coord, radii);\n    float2 innerHalfSize = halfSize - float2(r);\n    float2 cornerCoord = abs(coord) - innerHalfSize;\n\n    float insideCorner = step(0.0, min(cornerCoord.x, cornerCoord.y));\n    float xMajor = step(cornerCoord.y, cornerCoord.x);\n    float2 gradEdge = float2(xMajor, 1.0 - xMajor);\n    float2 gradCorner = normalize(max(cornerCoord, float2(0.0001)));\n    return sign(coord) * mix(gradEdge, gradCorner, insideCorner);\n}\n\nfloat circleMap(float x) {\n    return 1.0 - sqrt(max(0.0, 1.0 - x * x));\n}\n\nfloat edgeMap(float x) {\n    if (edgeProfile < 0.5) {\n        return circleMap(x);\n    }\n    if (edgeProfile < 1.5) {\n        return x * x;\n    }\n    const float decays = 3.4;\n    float tail = exp(-decays);\n    return (exp(-decays * (1.0 - x)) - tail) / (1.0 - tail);\n}\n\nfloat2 safeNormalize(float2 v) {\n    float len = length(v);\n    return len > 0.0001 ? (v / len) : float2(0.0);\n}\n\nfloat2 transformCoord(float2 coord) {\n    float2 clamped = clamp(coord, float2(0.5), max(size, float2(1.0)));\n    return clamped * contentScale + contentTranslate;\n}\n\nhalf4 adjustSaturation(half4 color, float saturation) {\n    if (saturation == 0.0) {\n        return color;\n    }\n    float luminance = dot(color.rgb, half3(0.213, 0.715, 0.072));\n    half3 saturatedColor = clamp(mix(half3(luminance), color.rgb, saturation), 0.0, 1.0);\n    return half4(saturatedColor, color.a);\n}\n\nhalf4 applyLauncherOsRim(half4 color, float sd, float2 grad) {\n    float edgeDist = -sd;\n    float rimMask = smoothstep(2.2, 0.0, edgeDist);\n    float dirDot = abs(dot(grad, float2(0.70710678, 0.70710678)));\n    float falloff = 1.0 / max(highlightConcentration, 0.05);\n    float defaultRim = pow(dirDot, falloff);\n    float ambientRim = 0.38;\n    float rim = clamp(max(defaultRim, ambientRim) * rimMask * edgeHighlightStrength, 0.0, 1.0);\n    color.rgb = clamp(color.rgb + half3(rim * 0.72), 0.0, 1.0);\n    return color;\n}\n\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = coord - halfSize;\n    float sd = sdRoundedRect(centeredCoord, halfSize, cornerRadii);\n    float4 maxGradRadius = float4(min(halfSize.x, halfSize.y));\n    float4 gradRadius = min(cornerRadii * 1.5, maxGradRadius);\n    float2 grad = gradSdRoundedRect(centeredCoord, halfSize, gradRadius);\n\n    if (-sd >= refractionHeight) {\n        half4 baseColor = adjustSaturation(content.eval(transformCoord(coord)), saturation);\n        return applyLauncherOsRim(baseColor, sd, grad);\n    }\n    sd = min(sd, 0.0);\n\n    float d = edgeMap(1.0 - -sd / max(refractionHeight, 0.001)) * refractionAmount;\n    float2 normalizedGrad = safeNormalize(grad + depthEffect * safeNormalize(centeredCoord));\n    float2 refractedCoord = coord + d * normalizedGrad;\n\n    float chromaMag = max(abs(chromaticAberration.x), abs(chromaticAberration.y));\n    float denom = max(halfSize.x * halfSize.y, 1.0);\n    float dispersionIntensity = chromaMag * ((centeredCoord.x * centeredCoord.y) / denom);\n    float2 dispersedCoord = d * normalizedGrad * dispersionIntensity;\n\n    half4 red = content.eval(transformCoord(refractedCoord + dispersedCoord));\n    half4 green = content.eval(transformCoord(refractedCoord));\n    half4 blue = content.eval(transformCoord(refractedCoord - dispersedCoord));\n    half4 color = half4(red.r, green.g, blue.b, (red.a + green.a + blue.a) / 3.0);\n\n    color = adjustSaturation(color, saturation);\n    return applyLauncherOsRim(color, sd, grad);\n}"

.field public static final AGSL_SIMPLE:Ljava/lang/String; = "\nuniform shader content;\n\nuniform float2 size;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\nuniform float2 chromaticAberration;\nuniform float2 contentScale;\nuniform float2 contentTranslate;\nuniform float saturation;\nuniform float edgeHighlightStrength;\nuniform float highlightConcentration;\nuniform float edgeProfile;\n\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\n\nfloat sdRoundedRect(float2 coord, float2 halfSize, float4 radii) {\n    float r = radiusAt(coord, radii);\n    float2 innerHalfSize = halfSize - float2(r);\n    float2 cornerCoord = abs(coord) - innerHalfSize;\n\n    float outside = length(max(cornerCoord, 0.0)) - r;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\n\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float4 radii) {\n    float r = radiusAt(coord, radii);\n    float2 innerHalfSize = halfSize - float2(r);\n    float2 cornerCoord = abs(coord) - innerHalfSize;\n\n    float insideCorner = step(0.0, min(cornerCoord.x, cornerCoord.y));\n    float xMajor = step(cornerCoord.y, cornerCoord.x);\n    float2 gradEdge = float2(xMajor, 1.0 - xMajor);\n    float2 gradCorner = normalize(max(cornerCoord, float2(0.0001)));\n    return sign(coord) * mix(gradEdge, gradCorner, insideCorner);\n}\n\nfloat circleMap(float x) {\n    return 1.0 - sqrt(max(0.0, 1.0 - x * x));\n}\n\nfloat edgeMap(float x) {\n    if (edgeProfile < 0.5) {\n        return circleMap(x);\n    }\n    if (edgeProfile < 1.5) {\n        return x * x;\n    }\n    const float decays = 3.4;\n    float tail = exp(-decays);\n    return (exp(-decays * (1.0 - x)) - tail) / (1.0 - tail);\n}\n\nfloat2 safeNormalize(float2 v) {\n    float len = length(v);\n    return len > 0.0001 ? (v / len) : float2(0.0);\n}\n\nfloat2 transformCoord(float2 coord) {\n    float2 clamped = clamp(coord, float2(0.5), max(size, float2(1.0)));\n    return clamped * contentScale + contentTranslate;\n}\n\nhalf4 adjustSaturation(half4 color, float saturation) {\n    if (saturation == 0.0) {\n        return color;\n    }\n    float luminance = dot(color.rgb, half3(0.213, 0.715, 0.072));\n    half3 saturatedColor = clamp(mix(half3(luminance), color.rgb, saturation), 0.0, 1.0);\n    return half4(saturatedColor, color.a);\n}\n\nhalf4 applyLauncherOsRim(half4 color, float sd, float2 grad) {\n    float edgeDist = -sd;\n    float rimMask = smoothstep(2.2, 0.0, edgeDist);\n    float dirDot = abs(dot(grad, float2(0.70710678, 0.70710678)));\n    float falloff = 1.0 / max(highlightConcentration, 0.05);\n    float defaultRim = pow(dirDot, falloff);\n    float ambientRim = 0.38;\n    float rim = clamp(max(defaultRim, ambientRim) * rimMask * edgeHighlightStrength, 0.0, 1.0);\n    color.rgb = clamp(color.rgb + half3(rim * 0.72), 0.0, 1.0);\n    return color;\n}\n\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = coord - halfSize;\n    float sd = sdRoundedRect(centeredCoord, halfSize, cornerRadii);\n    float4 maxGradRadius = float4(min(halfSize.x, halfSize.y));\n    float4 gradRadius = min(cornerRadii * 1.5, maxGradRadius);\n    float2 grad = gradSdRoundedRect(centeredCoord, halfSize, gradRadius);\n\n    if (-sd >= refractionHeight) {\n        half4 baseColor = adjustSaturation(content.eval(transformCoord(coord)), saturation);\n        baseColor.a += dot(chromaticAberration, chromaticAberration) * 0.0;\n        return applyLauncherOsRim(baseColor, sd, grad);\n    }\n    sd = min(sd, 0.0);\n\n    float d = edgeMap(1.0 - -sd / max(refractionHeight, 0.001)) * refractionAmount;\n    float2 normalizedGrad = safeNormalize(grad + depthEffect * safeNormalize(centeredCoord));\n    float2 refractedCoord = coord + d * normalizedGrad;\n\n    half4 color = content.eval(transformCoord(refractedCoord));\n    color = adjustSaturation(color, saturation);\n    color.a += dot(chromaticAberration, chromaticAberration) * 0.0;\n    return applyLauncherOsRim(color, sd, grad);\n}"


# direct methods
.method public static bindExtras(Landroid/graphics/Shader;)V
    .locals 3

    instance-of v0, p0, Landroid/graphics/RuntimeShader;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/graphics/RuntimeShader;

    const-string v0, "depthEffect"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "saturation"

    const v2, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, v0, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "edgeHighlightStrength"

    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {p0, v0, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "highlightConcentration"

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    :cond_0
    return-void
.end method

.method public static create(J)Landroid/graphics/RuntimeShader;
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    sget-object v0, Lginlemon/flower/glass/SLLiquid2Shader;->AGSL_SIMPLE:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lginlemon/flower/glass/SLLiquid2Shader;->AGSL_DISPERSION:Ljava/lang/String;

    :goto_0
    invoke-static {v0}, Lsm6;->b(Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v1}, Lmm;->p(Landroid/graphics/RuntimeShader;FF)V

    const/4 v2, 0x4

    new-array v2, v2, [F

    invoke-static {v0, v2}, Lmm;->r(Landroid/graphics/RuntimeShader;[F)V

    const/high16 v2, 0x41800000    # 16.0f

    const-string v3, "refractionHeight"

    invoke-virtual {v0, v3, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const/high16 v2, -0x3de00000    # -40.0f

    invoke-static {v0, v2}, Lmm;->o(Landroid/graphics/RuntimeShader;F)V

    invoke-static {v0, v1}, Lmm;->B(Landroid/graphics/RuntimeShader;F)V

    const/16 v2, 0x20

    shr-long v2, p0, v2

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v3, 0xffffffffL

    and-long/2addr p0, v3

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {v0, v2, p0}, Lmm;->C(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v0}, Lginlemon/flower/glass/SLLiquid2Shader;->bindExtras(Landroid/graphics/Shader;)V

    return-object v0
.end method
