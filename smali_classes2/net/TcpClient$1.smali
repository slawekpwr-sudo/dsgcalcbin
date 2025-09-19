.class Lnet/TcpClient$1;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lnet/Client$ConnectedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/TcpClient;-><init>(Ljava/lang/String;ILnet/IoDriver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lnet/Client$ConnectedHandler;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lnet/TcpClient;


# direct methods
.method constructor <init>(Lnet/TcpClient;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lnet/TcpClient$1;->this$0:Lnet/TcpClient;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 61
    iget-object v1, p0, Lnet/TcpClient$1;->this$0:Lnet/TcpClient;

    iget-object v1, v1, Lnet/TcpClient;->host:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lnet/TcpClient$1;->this$0:Lnet/TcpClient;

    iget v1, v1, Lnet/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "netty:Connection(%s:%d) OK"

    .line 60
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 62
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lnet/TcpClient$1;->this$0:Lnet/TcpClient;

    invoke-static {v0}, Lnet/TcpClient;->access$4(Lnet/TcpClient;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 65
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 66
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/INetStatus;

    .line 67
    invoke-interface {v1}, Lnet/INetStatus;->connectionEstablished()V

    goto :goto_0
.end method
