.class Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;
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

    .line 426
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v1, p0

    .line 429
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v0

    new-array v0, v0, [B

    .line 430
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v2

    new-array v2, v2, [B

    const/4 v3, 0x2

    new-array v3, v3, [B

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_0
    :goto_0
    const-wide/16 v9, 0x0

    .line 436
    :try_start_0
    iget-object v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v11

    if-eqz v11, :cond_11

    .line 437
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v11

    invoke-virtual {v11}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v11

    invoke-virtual {v11}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v11

    const/16 v13, 0x15

    if-ne v11, v13, :cond_0

    .line 438
    :cond_1
    iget-object v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/InputStream;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_10

    .line 440
    iget-object v13, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v13}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v13

    iget-object v14, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v14}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v14

    iget-object v15, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    move/from16 v16, v5

    invoke-static {v15}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v4

    iget-object v15, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v15}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v15

    move-object/from16 v17, v13

    int-to-long v12, v15

    invoke-virtual {v14, v4, v5, v12, v13}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v4

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    move-object/from16 v13, v17

    invoke-virtual {v13, v4, v5, v12}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 442
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 443
    invoke-static {v4, v5}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1902(J)J

    .line 446
    iget-object v12, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v12}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z

    move-result v12

    if-eqz v12, :cond_2

    const/4 v12, 0x0

    .line 447
    invoke-static {v0, v12, v11}, Lcom/yanhua/femv2/acdp2tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v13

    .line 448
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Recv from dev<<<:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Recv from len:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "recv currentTimeMillis:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "recv mLastActivityTime:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1900()J

    move-result-wide v9

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    iget-object v9, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "\u63a5\u6536\u5230\u6570\u636e(\u957f\u5ea6)\uff1a"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    :cond_2
    if-nez v16, :cond_d

    const/4 v6, 0x5

    .line 455
    aget-byte v9, v0, v6

    const/4 v10, 0x0

    aput-byte v9, v3, v10

    const/4 v9, 0x6

    .line 456
    aget-byte v10, v0, v9

    const/4 v12, 0x1

    aput-byte v10, v3, v12

    .line 457
    invoke-static {v3}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v10

    add-int/lit8 v12, v10, 0x8

    if-ne v12, v11, :cond_3

    .line 460
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6, v0, v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;[BI)V

    goto/16 :goto_9

    :cond_3
    if-le v12, v11, :cond_5

    .line 465
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v6

    const-string v9, "net_\u672a\u5b8c\u5168"

    invoke-static {v6, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v11, :cond_4

    .line 469
    aget-byte v7, v0, v6

    aput-byte v7, v2, v6

    add-int/lit8 v7, v6, 0x1

    move/from16 v18, v7

    move v7, v6

    move/from16 v6, v18

    goto :goto_1

    :cond_4
    const/16 v16, 0x1

    goto/16 :goto_a

    .line 473
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v12

    const-string v13, "net_\u7c98\u5305"

    invoke-static {v12, v13}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    new-array v12, v11, [B

    const/4 v13, 0x0

    .line 477
    invoke-static {v0, v13, v12, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 478
    iget-object v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v12}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2302(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    const/4 v11, 0x7

    move v12, v7

    const/4 v7, 0x1

    .line 482
    :goto_2
    iget-object v13, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v13}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v13

    invoke-static {v13, v11}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-ge v13, v11, :cond_7

    move v7, v12

    const/4 v12, 0x0

    .line 485
    :goto_3
    iget-object v13, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v13}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v13

    array-length v13, v13

    if-ge v12, v13, :cond_6

    .line 486
    iget-object v7, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    aget-byte v7, v7, v12

    aput-byte v7, v2, v12

    add-int/lit8 v7, v12, 0x1

    move/from16 v18, v12

    move v12, v7

    move/from16 v7, v18

    goto :goto_3

    :cond_6
    move v12, v7

    const/4 v7, 0x0

    const/4 v13, 0x1

    :goto_4
    const/16 v16, 0x1

    goto/16 :goto_7

    .line 492
    :cond_7
    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    .line 493
    sget-object v15, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v14, v15}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 494
    iget-object v15, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v15}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v15

    const/4 v8, 0x0

    invoke-virtual {v14, v15, v8, v13}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 496
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 497
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v8

    if-eqz v8, :cond_b

    .line 498
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    aget-byte v7, v7, v6

    const/4 v8, 0x0

    aput-byte v7, v3, v8

    .line 499
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    aget-byte v7, v7, v9

    const/4 v13, 0x1

    aput-byte v7, v3, v13

    .line 500
    invoke-static {v3}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v7

    add-int/lit8 v10, v7, 0x1

    .line 502
    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    .line 503
    sget-object v6, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v15, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 505
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    .line 506
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 508
    iget-object v9, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    invoke-virtual {v15, v9, v6, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 510
    iget-object v9, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v9

    add-int/2addr v6, v8

    invoke-virtual {v9, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    if-ne v8, v10, :cond_9

    .line 514
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    array-length v6, v6

    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    array-length v8, v8

    add-int/2addr v6, v8

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 515
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 516
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    .line 517
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    array-length v9, v6

    invoke-static {v8, v6, v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;[BI)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v8, 0x3

    .line 519
    :try_start_1
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 524
    :try_start_2
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-lez v6, :cond_8

    .line 525
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 526
    sget-object v8, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 527
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    iget-object v9, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    iget-object v10, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    invoke-virtual {v6, v8, v9, v10}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 528
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8, v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2302(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 529
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 v6, 0x1

    goto :goto_5

    .line 533
    :cond_8
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const/4 v8, 0x0

    invoke-static {v6, v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2302(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    const/4 v6, 0x0

    const/16 v16, 0x0

    :goto_5
    move v10, v7

    move v7, v6

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 521
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_9
    move v6, v12

    const/4 v12, 0x0

    .line 540
    :goto_6
    iget-object v8, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    array-length v8, v8

    if-ge v12, v8, :cond_a

    .line 541
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    aget-byte v6, v6, v12

    aput-byte v6, v2, v12

    add-int/lit8 v6, v12, 0x1

    move/from16 v18, v12

    move v12, v6

    move/from16 v6, v18

    goto :goto_6

    :cond_a
    move v12, v6

    move v10, v7

    const/4 v7, 0x0

    goto/16 :goto_4

    :cond_b
    const/4 v13, 0x1

    :goto_7
    if-nez v7, :cond_c

    move v7, v12

    goto :goto_a

    :cond_c
    const/4 v6, 0x5

    const/4 v9, 0x6

    goto/16 :goto_2

    .line 556
    :cond_d
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v8

    const-string v9, "net_\u672a\u63a5\u6536\u5b8c\u5168"

    invoke-static {v8, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    :goto_8
    if-ge v8, v11, :cond_e

    add-int/lit8 v9, v7, 0x1

    add-int/2addr v9, v8

    .line 559
    aget-byte v10, v0, v8

    aput-byte v10, v2, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_e
    add-int/2addr v7, v11

    add-int/lit8 v8, v6, 0x8

    add-int/lit8 v9, v7, 0x1

    if-ne v8, v9, :cond_f

    .line 563
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6, v2, v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;[BI)V

    :goto_9
    const/4 v7, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    goto :goto_a

    :cond_f
    move v10, v6

    .line 569
    :goto_a
    iget-object v6, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    move v6, v10

    move/from16 v5, v16

    goto/16 :goto_0

    :cond_10
    move/from16 v16, v5

    goto/16 :goto_0

    .line 573
    :cond_11
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 574
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2100()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Recv end:Socket is unenable"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    :cond_12
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const-string v2, "Socket is unenable"

    const/16 v3, 0x101

    invoke-static {v0, v3, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 576
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const-string/jumbo v2, "\u63a5\u6536\u6570\u636e\u7ed3\u675f\uff1asocket \u4e0d\u53ef\u7528"

    invoke-static {v0, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    .line 582
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 583
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x101

    invoke-static {v2, v4, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V

    .line 584
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u63a5\u6536\u6570\u636e\u5f02\u5e38\uff1a\r\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    goto :goto_b

    :catch_2
    move-exception v0

    .line 578
    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->printStackTrace()V

    .line 579
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const-wide/16 v3, 0x0

    invoke-static {v2, v3, v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$2500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;J)V

    .line 580
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u63a5\u6536\u6570\u636e\u8d85\u65f6\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    :goto_b
    return-void
.end method
