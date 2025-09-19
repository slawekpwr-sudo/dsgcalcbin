.class Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;
.super Ljava/lang/Object;
.source "DeviceTcpHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getOrCreateWorkRunnable()Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 397
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->access$000(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 399
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->access$100(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 400
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->access$100(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_0

    .line 402
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->access$200(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 403
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;->this$0:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->access$200(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    move-result-object v1

    array-length v2, v0

    invoke-interface {v1, v0, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpReceive([BI)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 408
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    return-void
.end method
