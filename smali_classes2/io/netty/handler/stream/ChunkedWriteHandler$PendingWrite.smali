.class final Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;
.super Ljava/lang/Object;
.source "ChunkedWriteHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/stream/ChunkedWriteHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PendingWrite"
.end annotation


# instance fields
.field final msg:Ljava/lang/Object;

.field private progress:J

.field final promise:Lio/netty/channel/ChannelPromise;


# direct methods
.method constructor <init>(Ljava/lang/Object;Lio/netty/channel/ChannelPromise;)V
    .locals 0

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 339
    iput-object p1, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->msg:Ljava/lang/Object;

    .line 340
    iput-object p2, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    return-void
.end method


# virtual methods
.method fail(Ljava/lang/Throwable;)V
    .locals 1

    .line 344
    iget-object v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->msg:Ljava/lang/Object;

    invoke-static {v0}, Lio/netty/util/ReferenceCountUtil;->release(Ljava/lang/Object;)Z

    .line 345
    iget-object v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    invoke-interface {v0, p1}, Lio/netty/channel/ChannelPromise;->tryFailure(Ljava/lang/Throwable;)Z

    return-void
.end method

.method progress(I)V
    .locals 4

    .line 363
    iget-wide v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->progress:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->progress:J

    .line 364
    iget-object p1, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    instance-of v0, p1, Lio/netty/channel/ChannelProgressivePromise;

    if-eqz v0, :cond_0

    .line 365
    check-cast p1, Lio/netty/channel/ChannelProgressivePromise;

    iget-wide v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->progress:J

    const-wide/16 v2, -0x1

    invoke-interface {p1, v0, v1, v2, v3}, Lio/netty/channel/ChannelProgressivePromise;->tryProgress(JJ)Z

    :cond_0
    return-void
.end method

.method success()V
    .locals 3

    .line 349
    iget-object v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    invoke-interface {v0}, Lio/netty/channel/ChannelPromise;->isDone()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 354
    :cond_0
    iget-object v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    instance-of v1, v0, Lio/netty/channel/ChannelProgressivePromise;

    if-eqz v1, :cond_1

    .line 356
    check-cast v0, Lio/netty/channel/ChannelProgressivePromise;

    iget-wide v1, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->progress:J

    invoke-interface {v0, v1, v2, v1, v2}, Lio/netty/channel/ChannelProgressivePromise;->tryProgress(JJ)Z

    .line 359
    :cond_1
    iget-object v0, p0, Lio/netty/handler/stream/ChunkedWriteHandler$PendingWrite;->promise:Lio/netty/channel/ChannelPromise;

    invoke-interface {v0}, Lio/netty/channel/ChannelPromise;->trySuccess()Z

    return-void
.end method
