.class Lorg/zbus/net/tcp/TcpServer$ServerInfo;
.super Ljava/lang/Object;
.source "TcpServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/net/tcp/TcpServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ServerInfo"
.end annotation


# instance fields
.field bootstrap:Lio/netty/bootstrap/ServerBootstrap;

.field serverChanneFuture:Lio/netty/channel/ChannelFuture;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
