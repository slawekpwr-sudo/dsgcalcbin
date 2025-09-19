.class Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;
.super Lio/netty/util/internal/OneTimeTask;
.source "AbstractChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;


# direct methods
.method constructor <init>(Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;)V
    .locals 0

    .line 575
    iput-object p1, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    invoke-direct {p0}, Lio/netty/util/internal/OneTimeTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 579
    iget-object v0, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-object v0, v0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->val$outboundBuffer:Lio/netty/channel/ChannelOutboundBuffer;

    iget-object v1, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-object v1, v1, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->val$cause:Ljava/lang/Throwable;

    iget-object v2, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-boolean v2, v2, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->val$notify:Z

    invoke-virtual {v0, v1, v2}, Lio/netty/channel/ChannelOutboundBuffer;->failFlushed(Ljava/lang/Throwable;Z)V

    .line 580
    iget-object v0, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-object v0, v0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->val$outboundBuffer:Lio/netty/channel/ChannelOutboundBuffer;

    sget-object v1, Lio/netty/channel/AbstractChannel;->CLOSED_CHANNEL_EXCEPTION:Ljava/nio/channels/ClosedChannelException;

    invoke-virtual {v0, v1}, Lio/netty/channel/ChannelOutboundBuffer;->close(Ljava/nio/channels/ClosedChannelException;)V

    .line 581
    iget-object v0, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-object v0, v0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->this$1:Lio/netty/channel/AbstractChannel$AbstractUnsafe;

    iget-object v1, p0, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5$1;->this$2:Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;

    iget-boolean v1, v1, Lio/netty/channel/AbstractChannel$AbstractUnsafe$5;->val$wasActive:Z

    invoke-static {v0, v1}, Lio/netty/channel/AbstractChannel$AbstractUnsafe;->access$700(Lio/netty/channel/AbstractChannel$AbstractUnsafe;Z)V

    return-void
.end method
