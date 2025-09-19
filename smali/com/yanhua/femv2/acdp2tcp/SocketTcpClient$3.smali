.class Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;
.super Ljava/lang/Object;
.source "SocketTcpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->initRunnable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V
    .locals 0

    .line 589
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 593
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 594
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 595
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    .line 598
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendCount()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-lez v1, :cond_0

    const-wide/16 v1, 0x0

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/4 v5, 0x0

    .line 600
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 601
    invoke-static {v6, v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1902(J)J

    .line 602
    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 603
    invoke-virtual {v0, v6, v7}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setLastSendTime(J)V

    .line 606
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v6

    const/16 v8, 0x15

    if-ne v6, v8, :cond_1

    goto :goto_1

    .line 613
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v6

    const/16 v7, 0x16

    if-ne v6, v7, :cond_3

    .line 614
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->getInstance()Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v6

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->sendDataToSerialPort([B)V

    goto :goto_2

    .line 608
    :cond_2
    :goto_1
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/OutputStream;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 609
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v8

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getStartIndex()I

    move-result v9

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getEndIndex()I

    move-result v10

    add-int/2addr v10, v7

    invoke-virtual {v6, v8, v9, v10}, Ljava/io/OutputStream;->write([BII)V

    .line 610
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    .line 617
    :cond_3
    :goto_2
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getTimeout()I

    move-result v6

    if-lez v6, :cond_5

    .line 618
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getIsresend()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 619
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v7

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v8

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getTimeout()I

    move-result v10

    int-to-long v10, v10

    invoke-virtual {v7, v8, v9, v10, v11}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v7, v8, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 620
    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setIsresend(Z)V

    goto :goto_3

    .line 622
    :cond_4
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v7

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getTimeout()I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Lcom/my/timer/MyTimer;->start(J)J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v7, v8, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 628
    :cond_5
    :goto_3
    :try_start_2
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v7

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v8

    iget-object v10, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v10

    int-to-long v10, v10

    invoke-virtual {v7, v8, v9, v10, v11}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v7

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v6, v7, v8, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 629
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->decreaseSendCount()V

    .line 630
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v6

    invoke-virtual {v1, v6, v7, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 633
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_7

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v4, :cond_6

    .line 635
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v2

    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lcom/my/timer/MyTimer;->cancel(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v4, :cond_7

    .line 638
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 641
    :cond_7
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_8

    :goto_6
    if-ge v5, v4, :cond_8

    .line 643
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 646
    :cond_8
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveResendData(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 647
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v2

    :goto_7
    invoke-static {v1, v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    :catchall_0
    move-exception v6

    goto/16 :goto_b

    :catch_0
    move-exception v6

    .line 626
    :try_start_3
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "e ="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 628
    :try_start_4
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v7

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v8

    iget-object v10, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v10

    int-to-long v10, v10

    invoke-virtual {v7, v8, v9, v10, v11}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v7

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v6, v7, v8, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 629
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->decreaseSendCount()V

    .line 630
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v6

    invoke-virtual {v1, v6, v7, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 633
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_a

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v4, :cond_9

    .line 635
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v2

    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lcom/my/timer/MyTimer;->cancel(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_9
    const/4 v1, 0x0

    :goto_9
    if-ge v1, v4, :cond_a

    .line 638
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 641
    :cond_a
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_b

    :goto_a
    if-ge v5, v4, :cond_b

    .line 643
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    .line 646
    :cond_b
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveResendData(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 647
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v2

    goto/16 :goto_7

    .line 628
    :goto_b
    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v7

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v8

    iget-object v9, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v9

    iget-object v11, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v11

    int-to-long v11, v11

    invoke-virtual {v8, v9, v10, v11, v12}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v8

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v7, v8, v9, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 629
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->decreaseSendCount()V

    .line 630
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v7

    invoke-virtual {v1, v7, v8, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 633
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_d

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v4, :cond_c

    .line 635
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v2

    iget-object v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/my/timer/MyTimer;->cancel(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_c
    const/4 v1, 0x0

    :goto_d
    if-ge v1, v4, :cond_d

    .line 638
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 641
    :cond_d
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-le v1, v3, :cond_e

    :goto_e
    if-ge v5, v4, :cond_e

    .line 643
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 646
    :cond_e
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveResendData(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 647
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;J)V

    .line 648
    throw v6

    .line 655
    :cond_f
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 656
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Send end:Socket unenable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_f

    :catch_1
    move-exception v0

    .line 658
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 659
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const/16 v2, 0x100

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 660
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u53d1\u9001\u6570\u636e\u5f02\u5e38\uff1a\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    :cond_10
    :goto_f
    return-void
.end method
