.class Lcom/yanhua/femv2/device/udp/UDPProcessor$2;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->initSendThread()V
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

    .line 535
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 538
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 539
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 541
    :try_start_0
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v0, :cond_1

    .line 542
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/DatagramPacket;

    .line 543
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 544
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/DatagramSocket;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 545
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 548
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u6761\u4ef6\u4e0d\u6ee1\u8db3,\u4e0d\u53d1\u9001\u6570\u636e"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u6761\u4ef6\u4e0d\u6ee1\u8db3,\u4e0d\u53d1\u9001\u6570\u636e"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 552
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 555
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 556
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u5f02\u5e38\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u5f02\u5e38\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 560
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 561
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 562
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 563
    :try_start_1
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u53d1\u9001\u6570\u636e(\u7f51\u7edc\u4e0d\u53ef\u7528)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u53d1\u9001\u6570\u636e(\u7f51\u7edc\u4e0d\u53ef\u7528)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 566
    :try_start_2
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v1

    .line 568
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 570
    :goto_2
    monitor-exit v0

    goto :goto_4

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1

    .line 571
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 572
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 573
    :try_start_4
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u53d1\u9001\u6570\u636e(\u7981\u6b62\u53d1\u9001)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u53d1\u9001\u6570\u636e(\u7981\u6b62\u53d1\u9001)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 576
    :try_start_5
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catch_2
    move-exception v1

    .line 578
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 580
    :goto_3
    monitor-exit v0

    goto :goto_4

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v1

    .line 582
    :cond_4
    :goto_4
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u7ee7\u7eed\u53d1\u9001\u6570\u636e\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u7ee7\u7eed\u53d1\u9001\u6570\u636e\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    return-void
.end method
