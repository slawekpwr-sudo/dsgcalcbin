.class Lcom/yanhua/tcp/SocketTcpClient$2;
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

    .line 376
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    const-string v0, "Recv from dev<<<:"

    .line 379
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/tcp/SocketTcpClient;->access$1800(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v1

    new-array v1, v1, [B

    :cond_0
    :goto_0
    const/16 v2, 0x101

    const-wide/16 v3, 0x0

    .line 381
    :try_start_0
    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v5}, Lcom/yanhua/tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 382
    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v5}, Lcom/yanhua/tcp/SocketTcpClient;->access$400(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/io/InputStream;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_0

    .line 384
    iget-object v6, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/tcp/SocketTcpClient;->access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/tcp/SocketTcpClient;->access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v7

    iget-object v8, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/tcp/SocketTcpClient;->access$1200(Lcom/yanhua/tcp/SocketTcpClient;)J

    move-result-wide v8

    iget-object v10, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v10}, Lcom/yanhua/tcp/SocketTcpClient;->access$1300(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v10

    int-to-long v10, v10

    invoke-virtual {v7, v8, v9, v10, v11}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v7

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v7, v8, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 386
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 387
    invoke-static {v6, v7}, Lcom/yanhua/tcp/SocketTcpClient;->access$1902(J)J

    .line 388
    iget-object v8, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/tcp/SocketTcpClient;->access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v8
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v9, "\u63a5\u6536\u5230\u6570\u636e(\u957f\u5ea6)\uff1a"

    if-eqz v8, :cond_1

    const/4 v8, 0x0

    .line 389
    :try_start_1
    invoke-static {v1, v8, v5}, Lcom/yanhua/tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v8

    .line 390
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Recv from len:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "recv currentTimeMillis:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "recv mLastActivityTime:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$1900()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    iget-object v10, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10, v8}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    .line 396
    :cond_1
    iget-object v8, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/tcp/SocketTcpClient;->access$2300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 397
    iget-object v6, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    .line 398
    iget-object v6, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v6, v1, v5}, Lcom/yanhua/tcp/SocketTcpClient;->access$2400(Lcom/yanhua/tcp/SocketTcpClient;[BI)V

    goto/16 :goto_0

    .line 402
    :cond_2
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 403
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Recv end:Socket is unenable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    :cond_3
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    const-string v1, "Socket is unenable"

    invoke-static {v0, v2, v1}, Lcom/yanhua/tcp/SocketTcpClient;->access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 405
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    const-string v1, "\u63a5\u6536\u6570\u636e\u7ed3\u675f\uff1asocket \u4e0d\u53ef\u7528"

    invoke-static {v0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 411
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 412
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 413
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u63a5\u6536\u6570\u636e\u5f02\u5e38\uff1a\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 407
    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->printStackTrace()V

    .line 408
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v1, v3, v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$2500(Lcom/yanhua/tcp/SocketTcpClient;J)V

    .line 409
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u63a5\u6536\u6570\u636e\u8d85\u65f6\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
