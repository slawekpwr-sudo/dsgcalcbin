.class Lcom/yanhua/tcp/SocketTcpClient$1;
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

    .line 348
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 352
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v2

    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v5}, Lcom/yanhua/tcp/SocketTcpClient;->access$100(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v5

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$200(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 353
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v2}, Lcom/yanhua/tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 354
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$402(Lcom/yanhua/tcp/SocketTcpClient;Ljava/io/InputStream;)Ljava/io/InputStream;

    .line 355
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$502(Lcom/yanhua/tcp/SocketTcpClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    .line 356
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$600(Lcom/yanhua/tcp/SocketTcpClient;)V

    .line 358
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$800()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 359
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$800()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$900(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 360
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->LogFileDir:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 361
    invoke-static {}, Lcom/yanhua/tcp/SocketTcpClient;->access$800()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 363
    :cond_0
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$1100(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 364
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v4}, Lcom/yanhua/tcp/SocketTcpClient;->access$1200(Lcom/yanhua/tcp/SocketTcpClient;)J

    move-result-wide v4

    iget-object v6, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v6}, Lcom/yanhua/tcp/SocketTcpClient;->access$1300(Lcom/yanhua/tcp/SocketTcpClient;)I

    move-result v6

    mul-int/lit8 v6, v6, 0x2

    int-to-long v6, v6

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_0

    .line 366
    :cond_1
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    const-string v3, "Socket unenable"

    invoke-static {v2, v0, v3}, Lcom/yanhua/tcp/SocketTcpClient;->access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 369
    :try_start_1
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 371
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$1700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :goto_1
    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient$1;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v2}, Lcom/yanhua/tcp/SocketTcpClient;->access$1700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 372
    throw v0
.end method
