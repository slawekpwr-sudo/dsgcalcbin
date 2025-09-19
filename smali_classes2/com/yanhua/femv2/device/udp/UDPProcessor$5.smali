.class Lcom/yanhua/femv2/device/udp/UDPProcessor$5;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 755
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 758
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 759
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 761
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_1

    .line 763
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UDP:\u6536\u5230\u6570\u636e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2200(Lcom/yanhua/femv2/device/udp/UDPProcessor;[B)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 767
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 771
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$402(Lcom/yanhua/femv2/device/udp/UDPProcessor;Z)Z

    return-void
.end method
