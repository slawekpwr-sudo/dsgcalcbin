.class public abstract Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;
.super Lio/netty/util/internal/MpscLinkedQueueNode;
.source "AbstractEpollStreamChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/channel/epoll/AbstractEpollStreamChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "SpliceInTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/util/internal/MpscLinkedQueueNode<",
        "Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;",
        ">;"
    }
.end annotation


# instance fields
.field len:I

.field final promise:Lio/netty/channel/ChannelPromise;

.field final synthetic this$0:Lio/netty/channel/epoll/AbstractEpollStreamChannel;


# direct methods
.method protected constructor <init>(Lio/netty/channel/epoll/AbstractEpollStreamChannel;ILio/netty/channel/ChannelPromise;)V
    .locals 0

    .line 885
    iput-object p1, p0, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->this$0:Lio/netty/channel/epoll/AbstractEpollStreamChannel;

    invoke-direct {p0}, Lio/netty/util/internal/MpscLinkedQueueNode;-><init>()V

    .line 886
    iput-object p3, p0, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->promise:Lio/netty/channel/ChannelPromise;

    .line 887
    iput p2, p0, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->len:I

    return-void
.end method


# virtual methods
.method protected final spliceIn(Lio/netty/channel/unix/FileDescriptor;Lio/netty/channel/RecvByteBufAllocator$Handle;)I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 899
    invoke-interface {p2}, Lio/netty/channel/RecvByteBufAllocator$Handle;->guess()I

    move-result v0

    iget v1, p0, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->len:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    .line 903
    :goto_0
    iget-object v2, p0, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->this$0:Lio/netty/channel/epoll/AbstractEpollStreamChannel;

    invoke-virtual {v2}, Lio/netty/channel/epoll/AbstractEpollStreamChannel;->fd()Lio/netty/channel/unix/Socket;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v3

    const-wide/16 v4, -0x1

    invoke-virtual {p1}, Lio/netty/channel/unix/FileDescriptor;->intValue()I

    move-result v6

    const-wide/16 v7, -0x1

    int-to-long v9, v0

    invoke-static/range {v3 .. v10}, Lio/netty/channel/epoll/Native;->splice(IJIJJ)I

    move-result v2

    if-nez v2, :cond_0

    .line 912
    invoke-interface {p2, v1}, Lio/netty/channel/RecvByteBufAllocator$Handle;->record(I)V

    return v1

    :cond_0
    add-int/2addr v1, v2

    sub-int/2addr v0, v2

    goto :goto_0
.end method

.method abstract spliceIn(Lio/netty/channel/RecvByteBufAllocator$Handle;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public value()Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;
    .locals 0

    return-object p0
.end method

.method public bridge synthetic value()Ljava/lang/Object;
    .locals 1

    .line 881
    invoke-virtual {p0}, Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;->value()Lio/netty/channel/epoll/AbstractEpollStreamChannel$SpliceInTask;

    move-result-object v0

    return-object v0
.end method
