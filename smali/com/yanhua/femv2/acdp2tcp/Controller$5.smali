.class Lcom/yanhua/femv2/acdp2tcp/Controller$5;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$5;->this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 536
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/yanhua/femv2/acdp2tcp/Controller$5$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$5$1;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller$5;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x1f4

    .line 542
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 543
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->handleDisconnect()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 545
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
