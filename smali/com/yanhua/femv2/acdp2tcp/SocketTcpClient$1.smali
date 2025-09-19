.class Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;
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

    .line 379
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 383
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v3, 0x16

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0xc8

    if-ne v2, v3, :cond_1

    .line 385
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    sget v3, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->ACDP2PORT_TCP:I

    invoke-static {v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$002(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;I)I

    .line 386
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V

    .line 387
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 389
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$300()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 390
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$300()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 394
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 395
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v6

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v8

    mul-int/lit8 v8, v8, 0x2

    int-to-long v8, v8

    invoke-virtual {v3, v6, v7, v8, v9}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v6, v7, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 396
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initRunnable 355 \u8fde\u63a5\u672c\u5730Serversocket:mServerIP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mServerPort: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 398
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v2

    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v9

    invoke-direct {v3, v8, v9}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v8

    invoke-virtual {v2, v3, v8}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 399
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 400
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1402(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/io/InputStream;)Ljava/io/InputStream;

    .line 401
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1502(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    .line 402
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V

    .line 404
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 406
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$300()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 407
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$300()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 411
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 412
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J

    move-result-wide v6

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I

    move-result v8

    mul-int/lit8 v8, v8, 0x2

    int-to-long v8, v8

    invoke-virtual {v3, v6, v7, v8, v9}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v6, v7, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_0

    .line 414
    :cond_2
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    const-string v3, "Socket unenable"

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v2

    .line 418
    :try_start_1
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u65b0\u5efasocket\u9519\u8bef 373 e: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V

    .line 419
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v1, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 421
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :goto_1
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->access$1700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 422
    throw v1
.end method
