.class Lcom/yanhua/tcp/SocketTcpClient$4;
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

    .line 471
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient$4;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 475
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$4;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    :goto_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient$4;->this$0:Lcom/yanhua/tcp/SocketTcpClient;

    invoke-static {v0}, Lcom/yanhua/tcp/SocketTcpClient;->access$3000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 478
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->LogFileDir:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/yanhua/tcp/SocketTcpClient;->LogPreStr:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/tcp/FileHelper;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method
