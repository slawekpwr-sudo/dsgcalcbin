.class final Lio/rong/common/fwlog/FwLogImp$1;
.super Ljava/util/TimerTask;
.source "FwLogImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/FwLogImp;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 73
    invoke-static {}, Lio/rong/common/fwlog/FwLogImp;->access$000()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/rong/common/fwlog/FwLogImp$1$1;

    invoke-direct {v1, p0}, Lio/rong/common/fwlog/FwLogImp$1$1;-><init>(Lio/rong/common/fwlog/FwLogImp$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
