.class Lorg/zbus/net/http/MessageClient$1;
.super Ljava/lang/Object;
.source "MessageClient.java"

# interfaces
.implements Lorg/zbus/net/CodecInitializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/http/MessageClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/net/http/MessageClient;

.field final synthetic val$driver:Lorg/zbus/net/IoDriver;


# direct methods
.method constructor <init>(Lorg/zbus/net/http/MessageClient;Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lorg/zbus/net/http/MessageClient$1;->this$0:Lorg/zbus/net/http/MessageClient;

    iput-object p2, p0, Lorg/zbus/net/http/MessageClient$1;->val$driver:Lorg/zbus/net/IoDriver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public initPipeline(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/netty/channel/ChannelHandler;",
            ">;)V"
        }
    .end annotation

    .line 24
    new-instance v0, Lio/netty/handler/codec/http/HttpRequestEncoder;

    invoke-direct {v0}, Lio/netty/handler/codec/http/HttpRequestEncoder;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    new-instance v0, Lio/netty/handler/codec/http/HttpResponseDecoder;

    invoke-direct {v0}, Lio/netty/handler/codec/http/HttpResponseDecoder;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    new-instance v0, Lio/netty/handler/codec/http/HttpObjectAggregator;

    iget-object v1, p0, Lorg/zbus/net/http/MessageClient$1;->val$driver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v1}, Lorg/zbus/net/IoDriver;->getPackageSizeLimit()I

    move-result v1

    invoke-direct {v0, v1}, Lio/netty/handler/codec/http/HttpObjectAggregator;-><init>(I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    new-instance v0, Lorg/zbus/net/http/MessageToHttpWsCodec;

    invoke-direct {v0}, Lorg/zbus/net/http/MessageToHttpWsCodec;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
