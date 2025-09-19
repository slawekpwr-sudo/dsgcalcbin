.class Lio/netty/channel/oio/AbstractOioChannel$1;
.super Ljava/lang/Object;
.source "AbstractOioChannel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/channel/oio/AbstractOioChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/channel/oio/AbstractOioChannel;


# direct methods
.method constructor <init>(Lio/netty/channel/oio/AbstractOioChannel;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lio/netty/channel/oio/AbstractOioChannel$1;->this$0:Lio/netty/channel/oio/AbstractOioChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 38
    iget-object v0, p0, Lio/netty/channel/oio/AbstractOioChannel$1;->this$0:Lio/netty/channel/oio/AbstractOioChannel;

    invoke-virtual {v0}, Lio/netty/channel/oio/AbstractOioChannel;->isReadPending()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/netty/channel/oio/AbstractOioChannel$1;->this$0:Lio/netty/channel/oio/AbstractOioChannel;

    invoke-virtual {v0}, Lio/netty/channel/oio/AbstractOioChannel;->config()Lio/netty/channel/ChannelConfig;

    move-result-object v0

    invoke-interface {v0}, Lio/netty/channel/ChannelConfig;->isAutoRead()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Lio/netty/channel/oio/AbstractOioChannel$1;->this$0:Lio/netty/channel/oio/AbstractOioChannel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/netty/channel/oio/AbstractOioChannel;->setReadPending(Z)V

    .line 44
    iget-object v0, p0, Lio/netty/channel/oio/AbstractOioChannel$1;->this$0:Lio/netty/channel/oio/AbstractOioChannel;

    invoke-virtual {v0}, Lio/netty/channel/oio/AbstractOioChannel;->doRead()V

    return-void
.end method
