.class public Lorg/zbus/net/http/MessageClient;
.super Lorg/zbus/net/tcp/TcpClient;
.source "MessageClient.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageInvoker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/zbus/net/tcp/TcpClient<",
        "Lorg/zbus/net/http/Message;",
        "Lorg/zbus/net/http/Message;",
        ">;",
        "Lorg/zbus/net/http/Message$MessageInvoker;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lorg/zbus/net/tcp/TcpClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    .line 21
    new-instance p1, Lorg/zbus/net/http/MessageClient$1;

    invoke-direct {p1, p0, p2}, Lorg/zbus/net/http/MessageClient$1;-><init>(Lorg/zbus/net/http/MessageClient;Lorg/zbus/net/IoDriver;)V

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/MessageClient;->codec(Lorg/zbus/net/CodecInitializer;)V

    const/16 p1, 0x78

    .line 31
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/MessageClient;->startHeartbeat(I)V

    return-void
.end method


# virtual methods
.method public heartbeat()V
    .locals 2

    .line 36
    invoke-virtual {p0}, Lorg/zbus/net/http/MessageClient;->hasConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "heartbeat"

    .line 38
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 v1, 0x0

    .line 40
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lorg/zbus/net/http/MessageClient;->invokeAsync(Lorg/zbus/net/Sync$Id;Lorg/zbus/net/Sync$ResultCallback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MessageClient"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/zbus/net/tcp/TcpClient;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
