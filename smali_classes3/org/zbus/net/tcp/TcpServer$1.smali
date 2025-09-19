.class Lorg/zbus/net/tcp/TcpServer$1;
.super Ljava/lang/Object;
.source "TcpServer.java"

# interfaces
.implements Lio/netty/channel/ChannelFutureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/tcp/TcpServer;->start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/net/tcp/TcpServer;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lorg/zbus/net/tcp/TcpServer;Ljava/lang/String;I)V
    .locals 0

    .line 94
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer$1;->this$0:Lorg/zbus/net/tcp/TcpServer;

    iput-object p2, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$host:Ljava/lang/String;

    iput p3, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(Lio/netty/channel/ChannelFuture;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->isSuccess()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    .line 98
    invoke-static {}, Lorg/zbus/net/tcp/TcpServer;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$host:Ljava/lang/String;

    aput-object v3, v0, v2

    iget v2, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$port:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "Server(%s:%d) started"

    invoke-virtual {p1, v1, v0}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    new-array v0, v3, [Ljava/lang/Object;

    .line 100
    iget-object v3, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$host:Ljava/lang/String;

    aput-object v3, v0, v2

    iget v2, p0, Lorg/zbus/net/tcp/TcpServer$1;->val$port:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "Server(%s:%d) failed to start"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 101
    new-instance v1, Ljava/io/IOException;

    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic operationComplete(Lio/netty/util/concurrent/Future;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    check-cast p1, Lio/netty/channel/ChannelFuture;

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpServer$1;->operationComplete(Lio/netty/channel/ChannelFuture;)V

    return-void
.end method
