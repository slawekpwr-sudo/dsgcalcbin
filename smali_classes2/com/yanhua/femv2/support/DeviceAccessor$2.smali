.class Lcom/yanhua/femv2/support/DeviceAccessor$2;
.super Ljava/util/TimerTask;
.source "DeviceAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/DeviceAccessor;->sendReqDataToDev(Landroid/content/Context;[B)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$startTime:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 100
    iput-wide p1, p0, Lcom/yanhua/femv2/support/DeviceAccessor$2;->val$startTime:J

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 103
    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$000()[B

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/yanhua/femv2/support/DeviceAccessor$2;->val$startTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v2, 0x14

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 104
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$100()Ljava/util/Timer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x1

    .line 105
    invoke-static {v0}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$202(Z)Z

    .line 106
    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$300()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 107
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$300()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 108
    monitor-exit v0

    :cond_1
    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
