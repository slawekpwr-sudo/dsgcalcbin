.class Lcom/yanhua/femv2/device/udp/UDPProcessor$7;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRunnable_ForACDP2_6003()V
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

    .line 1622
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 1627
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iget-boolean v1, v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 1629
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/Socket;->isClosed()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1630
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    .line 1632
    new-array v3, v2, [B

    .line 1633
    invoke-static {v0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1634
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " 6003 \u5fc3\u8df3\u5305AAAA\uff0c\u6536\u5230\u6570\u636e 1483 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ",isFinish "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/Socket;->isConnected()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1635
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    array-length v4, v3

    invoke-static {v2, v3, v4}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2700(Lcom/yanhua/femv2/device/udp/UDPProcessor;[BI)V

    goto :goto_0

    .line 1637
    :cond_1
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v3, " 6003 \u5fc3\u8df3\u5305AAAA\uff0c\u63a5\u6536\u6570\u636e\u5f02\u5e38 "

    invoke-static {v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1638
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 1640
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1641
    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    .line 1642
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 1643
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->selectBindOrScanDevice()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    nop

    .line 1648
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 1650
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1651
    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    .line 1652
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 1653
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->selectBindOrScanDevice()V

    goto/16 :goto_0

    .line 1657
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 1658
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    return-void
.end method
