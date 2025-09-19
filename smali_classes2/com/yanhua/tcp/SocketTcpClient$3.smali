.class Lcom/yanhua/tcp/SocketTcpClient$3;
.super Ljava/lang/Object;
.source "SocketTcpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/tcp/SocketTcpClient;->initRunnable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/tcp/SocketTcpClient;


# direct methods
.method constructor <init>(Lcom/yanhua/tcp/SocketTcpClient;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 422
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 423
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2600(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/tcp/SendDataObject;

    .line 424
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getSendCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 425
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 426
    invoke-static {v1, v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$1902(J)J

    .line 427
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$2700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 428
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/tcp/SendDataObject;->setLastSendTime(J)V

    .line 431
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$500(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/io/OutputStream;

    move-result-object v3

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getBuffer()[B

    move-result-object v4

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getStartIndex()I

    move-result v5

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getEndIndex()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v4, v5, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 432
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$500(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/io/OutputStream;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 433
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getTimeout()I

    move-result v3

    if-lez v3, :cond_2

    .line 434
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getIsresend()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 435
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v4

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v5

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getTimeout()I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    const/4 v3, 0x0

    .line 436
    invoke-virtual {v0, v3}, Lcom/yanhua/tcp/SendDataObject;->setIsresend(Z)V

    goto :goto_1

    .line 438
    :cond_1
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v4

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getTimeout()I

    move-result v5

    int-to-long v5, v5

    invoke-virtual {v4, v5, v6}, Lcom/my/timer/MyTimer;->start(J)J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 441
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v5}, Lcom/yanhua/tcp/SocketTcpClient;->access$1200(Lcom/yanhua/tcp/SocketTcpClient;)J

    move-result-wide v5

    iget-object v7, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/tcp/SocketTcpClient;->access$1300(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 443
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->decreaseSendCount()V

    .line 444
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$2800(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v3

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 445
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/yanhua/tcp/SocketTcpClient;->access$2900(Lcom/yanhua/tcp/SocketTcpClient;J)V

    .line 447
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 448
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getBuffer()[B

    move-result-object v3

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getStartIndex()I

    move-result v4

    .line 449
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getEndIndex()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    .line 448
    invoke-static {v3, v4, v5}, Lcom/yanhua/tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v3

    .line 450
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "send to dev>>>:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "send to dev len:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getEndIndex()I

    move-result v6

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getStartIndex()I

    move-result v7

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "send currentTimeMillis:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "send mLastActivityTime:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$1900()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u53d1\u9001\u6570\u636e\uff1aID: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",\u5185\u5bb9\uff1a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 457
    :cond_3
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getBuffer()[B

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getStartIndex()I

    move-result v2

    .line 458
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getEndIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 457
    invoke-static {v1, v2, v0}, Lcom/yanhua/tcp/Util;->toHexString([BII)Ljava/lang/String;

    goto/16 :goto_0

    .line 461
    :cond_4
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 462
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Send end:Socket unenable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 464
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 465
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    const/16 v2, 0x100

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 466
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$3;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u6570\u636e\u5f02\u5e38\uff1a\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method
