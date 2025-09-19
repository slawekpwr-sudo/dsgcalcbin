.class public Lcom/yanhua/femv2/net/tcp/MessageClient;
.super Lnet/TcpClient;
.source "MessageClient.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/TcpClient<",
        "Lcom/yanhua/femv2/net/message/YHMessage;",
        "Lcom/yanhua/femv2/net/message/YHMessage;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;ILnet/IoDriver;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Lnet/TcpClient;-><init>(Ljava/lang/String;ILnet/IoDriver;)V

    .line 21
    new-instance p1, Lcom/yanhua/femv2/net/tcp/MessageClient$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/net/tcp/MessageClient$1;-><init>(Lcom/yanhua/femv2/net/tcp/MessageClient;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->codec(Lnet/CodecInitializer;)V

    return-void
.end method


# virtual methods
.method public heartbeat()V
    .locals 2

    .line 33
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->heartbeat()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 34
    iget-object v1, p0, Lcom/yanhua/femv2/net/tcp/MessageClient;->session:Lnet/Session;

    invoke-interface {v1, v0}, Lnet/Session;->writeAndFlush(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
