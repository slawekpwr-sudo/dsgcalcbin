.class Lcom/yanhua/femv2/device/udp/UDPProcessor$3;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRecvThread()V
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

    .line 593
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 596
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 597
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 599
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B

    move-result-object v0

    .line 600
    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, v0

    invoke-direct {v1, v0, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 601
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/DatagramSocket;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 602
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 606
    :cond_0
    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v3

    const/4 v4, 0x7

    aget-byte v3, v3, v4

    if-eq v2, v3, :cond_1

    .line 607
    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v2

    new-array v2, v2, [B

    .line 608
    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v1

    array-length v3, v2

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 609
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 612
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1100(Lcom/yanhua/femv2/device/udp/UDPProcessor;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 614
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 617
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 618
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 619
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 620
    :try_start_1
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u63a5\u6536\u6570\u636e(\u7f51\u7edc\u4e0d\u53ef\u7528)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u63a5\u6536\u6570\u636e(\u7f51\u7edc\u4e0d\u53ef\u7528)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 623
    :try_start_2
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catch_1
    move-exception v1

    .line 625
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 627
    :goto_3
    monitor-exit v0

    goto :goto_5

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1

    .line 628
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 629
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 630
    :try_start_4
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u63a5\u6536\u6570\u636e(\u7981\u6b62\u53d1\u9001)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u6682\u505c\u63a5\u6536\u6570\u636e(\u7981\u6b62\u53d1\u9001)\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 633
    :try_start_5
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$800()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catch_2
    move-exception v1

    .line 635
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 637
    :goto_4
    monitor-exit v0

    goto :goto_5

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v1

    .line 639
    :cond_4
    :goto_5
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u7ee7\u7eed\u63a5\u6536\u6570\u636e\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u7ee7\u7eed\u63a5\u6536\u6570\u636e\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    return-void
.end method
