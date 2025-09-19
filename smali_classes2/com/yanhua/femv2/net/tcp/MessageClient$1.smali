.class Lcom/yanhua/femv2/net/tcp/MessageClient$1;
.super Ljava/lang/Object;
.source "MessageClient.java"

# interfaces
.implements Lnet/CodecInitializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/tcp/MessageClient;-><init>(Ljava/lang/String;ILnet/IoDriver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/net/tcp/MessageClient;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/net/tcp/MessageClient;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/yanhua/femv2/net/tcp/MessageClient$1;->this$0:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public initPipeline(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/netty/channel/ChannelHandler;",
            ">;)V"
        }
    .end annotation

    .line 24
    new-instance v0, Lcom/yanhua/femv2/net/tcp/MessageEncoder;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/tcp/MessageEncoder;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    new-instance v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
