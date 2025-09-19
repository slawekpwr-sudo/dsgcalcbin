.class public Lcom/umeng/union/internal/n0;
.super Ljava/lang/Object;
.source "UMAdShake.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/n0$a;
    }
.end annotation


# static fields
.field private static final a:I = 0x1e

.field private static final b:I = 0x46


# instance fields
.field private volatile c:Z

.field private d:Lcom/umeng/union/internal/n0$a;

.field private e:Landroid/hardware/SensorManager;

.field private f:F

.field private g:F

.field private h:F

.field private i:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    const-string v0, "sensor"

    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/umeng/union/internal/n0;->e:Landroid/hardware/SensorManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/n0;->e:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 3
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    .line 4
    iget-object v2, p0, Lcom/umeng/union/internal/n0;->e:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public a(Lcom/umeng/union/internal/n0$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/n0;->d:Lcom/umeng/union/internal/n0$a;

    return-void
.end method

.method public b()V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/n0;->e:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 9

    .line 1
    iget-boolean v0, p0, Lcom/umeng/union/internal/n0;->c:Z

    if-eqz v0, :cond_0

    return-void

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/n0;->d:Lcom/umeng/union/internal/n0$a;

    if-nez v0, :cond_1

    return-void

    .line 8
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 9
    iget-wide v3, p0, Lcom/umeng/union/internal/n0;->i:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x46

    cmp-long v7, v3, v5

    if-gez v7, :cond_2

    return-void

    .line 13
    :cond_2
    iput-wide v1, p0, Lcom/umeng/union/internal/n0;->i:J

    .line 16
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    .line 17
    aget v5, p1, v2

    const/4 v6, 0x2

    .line 18
    aget p1, p1, v6

    .line 20
    iget v6, p0, Lcom/umeng/union/internal/n0;->f:F

    sub-float v6, v1, v6

    .line 21
    iget v7, p0, Lcom/umeng/union/internal/n0;->g:F

    sub-float v7, v5, v7

    .line 22
    iget v8, p0, Lcom/umeng/union/internal/n0;->h:F

    sub-float v8, p1, v8

    .line 24
    iput v1, p0, Lcom/umeng/union/internal/n0;->f:F

    .line 25
    iput v5, p0, Lcom/umeng/union/internal/n0;->g:F

    .line 26
    iput p1, p0, Lcom/umeng/union/internal/n0;->h:F

    mul-float v6, v6, v6

    mul-float v7, v7, v7

    add-float/2addr v6, v7

    mul-float v8, v8, v8

    add-float/2addr v6, v8

    float-to-double v5, v6

    .line 28
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    long-to-double v3, v3

    div-double/2addr v5, v3

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v3

    const-wide/high16 v3, 0x403e000000000000L    # 30.0

    cmpl-double p1, v5, v3

    if-ltz p1, :cond_3

    .line 32
    :try_start_0
    invoke-interface {v0}, Lcom/umeng/union/internal/n0$a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 34
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 36
    :goto_0
    iput-boolean v2, p0, Lcom/umeng/union/internal/n0;->c:Z

    :cond_3
    return-void
.end method
