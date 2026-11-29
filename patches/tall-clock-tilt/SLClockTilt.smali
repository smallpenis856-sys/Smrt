.class public final LSLClockTilt;
.super Ljava/lang/Object;
.implements Landroid/hardware/SensorEventListener;

.field private final view:Landroid/view/View;
.field private final manager:Landroid/hardware/SensorManager;
.field private final sensor:Landroid/hardware/Sensor;
.field private active:Z
.field private filtered:F
.field public offset:F

.method public constructor <init>(Landroid/view/View;)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, LSLClockTilt;->view:Landroid/view/View;
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "sensor"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/SensorManager;
    iput-object v0, p0, LSLClockTilt;->manager:Landroid/hardware/SensorManager;
    if-eqz v0, :no_sensor
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;
    move-result-object v1
    iput-object v1, p0, LSLClockTilt;->sensor:Landroid/hardware/Sensor;
    :no_sensor
    return-void
.end method

.method public start()V
    .locals 3
    iget-boolean v0, p0, LSLClockTilt;->active:Z
    if-nez v0, :done
    iget-object v0, p0, LSLClockTilt;->manager:Landroid/hardware/SensorManager;
    iget-object v1, p0, LSLClockTilt;->sensor:Landroid/hardware/Sensor;
    if-eqz v0, :done
    if-eqz v1, :done
    const/4 v2, 0x2
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    move-result v0
    iput-boolean v0, p0, LSLClockTilt;->active:Z
    :done
    return-void
.end method

.method public stop()V
    .locals 1
    iget-boolean v0, p0, LSLClockTilt;->active:Z
    if-eqz v0, :done
    iget-object v0, p0, LSLClockTilt;->manager:Landroid/hardware/SensorManager;
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    const/4 v0, 0x0
    iput-boolean v0, p0, LSLClockTilt;->active:Z
    iput v0, p0, LSLClockTilt;->offset:F
    iput v0, p0, LSLClockTilt;->filtered:F
    :done
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 6
    iget-object v0, p0, LSLClockTilt;->view:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z
    move-result v1
    if-eqz v1, :hidden
    invoke-virtual {v0}, Landroid/view/View;->getWindowVisibility()I
    move-result v1
    if-nez v1, :hidden
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F
    const/4 v2, 0x0
    aget v2, v1, v2
    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;
    move-result-object v3
    if-eqz v3, :rotation_done
    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I
    move-result v3
    const/4 v4, 0x1
    if-ne v3, v4, :not_90
    aget v2, v1, v4
    neg-float v2, v2
    goto :rotation_done
    :not_90
    const/4 v5, 0x2
    if-ne v3, v5, :not_180
    neg-float v2, v2
    goto :rotation_done
    :not_180
    const/4 v5, 0x3
    if-ne v3, v5, :rotation_done
    aget v2, v1, v4
    :rotation_done
    const v1, 0x411ccccd    # 9.8f
    div-float/2addr v2, v1
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F
    move-result v2
    const/high16 v1, -0x40800000    # -1.0f
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F
    move-result v2
    iget v1, p0, LSLClockTilt;->filtered:F
    sub-float/2addr v2, v1
    const v3, 0x3e3851ec    # 0.18f
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, LSLClockTilt;->filtered:F
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x40400000    # 3.0f
    mul-float/2addr v2, v3
    mul-float/2addr v1, v2
    iget v2, p0, LSLClockTilt;->offset:F
    sub-float v2, v1, v2
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v3, 0x3d4ccccd    # 0.05f
    cmpg-float v2, v2, v3
    if-ltz v2, :done
    iput v1, p0, LSLClockTilt;->offset:F
    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V
    :done
    return-void
    :hidden
    invoke-virtual {p0}, LSLClockTilt;->stop()V
    return-void
.end method
