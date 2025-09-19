.class Lorg/zbus/net/http/MessageAdaptor$1;
.super Ljava/lang/Object;
.source "MessageAdaptor.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/http/MessageAdaptor;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/net/http/MessageAdaptor;


# direct methods
.method constructor <init>(Lorg/zbus/net/http/MessageAdaptor;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lorg/zbus/net/http/MessageAdaptor$1;->this$0:Lorg/zbus/net/http/MessageAdaptor;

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

    .line 40
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/net/http/MessageAdaptor$1;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
