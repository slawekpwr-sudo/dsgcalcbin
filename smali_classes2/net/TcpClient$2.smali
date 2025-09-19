.class Lnet/TcpClient$2;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lnet/Client$DisconnectedHandler;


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
        "Lnet/Client$DisconnectedHandler;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lnet/TcpClient;

.field private final synthetic val$host:Ljava/lang/String;

.field private final synthetic val$port:I


# direct methods
.method constructor <init>(Lnet/TcpClient;Ljava/lang/String;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lnet/TcpClient$2;->this$0:Lnet/TcpClient;

    iput-object p2, p0, Lnet/TcpClient$2;->val$host:Ljava/lang/String;

    iput p3, p0, Lnet/TcpClient$2;->val$port:I

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lnet/TcpClient$2;->this$0:Lnet/TcpClient;

    invoke-virtual {v0}, Lnet/TcpClient;->stopHeartbeat()V

    .line 74
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netty:Disconnected from(host:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/TcpClient$2;->val$host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",port:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lnet/TcpClient$2;->val$port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Lnet/TcpClient$2;->this$0:Lnet/TcpClient;

    invoke-static {v0}, Lnet/TcpClient;->access$4(Lnet/TcpClient;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 76
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 80
    iget-object v0, p0, Lnet/TcpClient$2;->this$0:Lnet/TcpClient;

    invoke-virtual {v0}, Lnet/TcpClient;->ensureConnectedAsync()V

    return-void

    .line 77
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/INetStatus;

    .line 78
    invoke-interface {v1}, Lnet/INetStatus;->connectionLost()V

    goto :goto_0
.end method
