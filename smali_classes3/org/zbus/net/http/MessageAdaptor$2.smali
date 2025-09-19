.class Lorg/zbus/net/http/MessageAdaptor$2;
.super Ljava/lang/Object;
.source "MessageAdaptor.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/http/MessageAdaptor;->url(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageProcessor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/net/http/MessageAdaptor;

.field final synthetic val$processor:Lorg/zbus/net/http/Message$MessageProcessor;


# direct methods
.method constructor <init>(Lorg/zbus/net/http/MessageAdaptor;Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lorg/zbus/net/http/MessageAdaptor$2;->this$0:Lorg/zbus/net/http/MessageAdaptor;

    iput-object p2, p0, Lorg/zbus/net/http/MessageAdaptor$2;->val$processor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/net/http/MessageAdaptor$2;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lorg/zbus/net/http/MessageAdaptor$2;->val$processor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-interface {v1, p1}, Lorg/zbus/net/http/Message$MessageProcessor;->process(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 67
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 68
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
