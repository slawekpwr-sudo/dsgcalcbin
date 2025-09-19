.class public Lorg/zbus/net/http/MessageServer;
.super Lorg/zbus/net/tcp/TcpServer;
.source "MessageServer.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 15
    invoke-direct {p0, v0}, Lorg/zbus/net/http/MessageServer;-><init>(Lorg/zbus/net/IoDriver;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/TcpServer;-><init>(Lorg/zbus/net/IoDriver;)V

    .line 20
    new-instance p1, Lorg/zbus/net/http/MessageServer$1;

    invoke-direct {p1, p0}, Lorg/zbus/net/http/MessageServer$1;-><init>(Lorg/zbus/net/http/MessageServer;)V

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/MessageServer;->codec(Lorg/zbus/net/CodecInitializer;)V

    return-void
.end method
