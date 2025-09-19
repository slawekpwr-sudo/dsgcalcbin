.class final Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;
.super Lio/netty/channel/epoll/AbstractEpollChannel$AbstractEpollUnsafe;
.source "EpollDatagramChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/channel/epoll/EpollDatagramChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "EpollDatagramChannelUnsafe"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private allocHandle:Lio/netty/channel/RecvByteBufAllocator$Handle;

.field private final readBuf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/netty/channel/epoll/EpollDatagramChannel;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 482
    const-class v0, Lio/netty/channel/epoll/EpollDatagramChannel;

    return-void
.end method

.method constructor <init>(Lio/netty/channel/epoll/EpollDatagramChannel;)V
    .locals 0

    .line 482
    iput-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-direct {p0, p1}, Lio/netty/channel/epoll/AbstractEpollChannel$AbstractEpollUnsafe;-><init>(Lio/netty/channel/epoll/AbstractEpollChannel;)V

    .line 485
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readBuf:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public connect(Ljava/net/SocketAddress;Ljava/net/SocketAddress;Lio/netty/channel/ChannelPromise;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 492
    :try_start_0
    iget-object v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v2}, Lio/netty/channel/epoll/EpollDatagramChannel;->isActive()Z

    move-result v2

    .line 493
    check-cast p1, Ljava/net/InetSocketAddress;

    if-eqz p2, :cond_0

    .line 495
    check-cast p2, Ljava/net/InetSocketAddress;

    .line 496
    iget-object v3, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v3, p2}, Lio/netty/channel/epoll/EpollDatagramChannel;->doBind(Ljava/net/SocketAddress;)V

    .line 499
    :cond_0
    invoke-static {p1}, Lio/netty/channel/epoll/AbstractEpollChannel;->checkResolvable(Ljava/net/InetSocketAddress;)V

    .line 500
    iget-object p2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-static {p2, p1}, Lio/netty/channel/epoll/EpollDatagramChannel;->access$002(Lio/netty/channel/epoll/EpollDatagramChannel;Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;

    .line 501
    iget-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    iget-object p2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {p2}, Lio/netty/channel/epoll/EpollDatagramChannel;->fd()Lio/netty/channel/unix/Socket;

    move-result-object p2

    invoke-virtual {p2}, Lio/netty/channel/unix/Socket;->localAddress()Ljava/net/InetSocketAddress;

    move-result-object p2

    invoke-static {p1, p2}, Lio/netty/channel/epoll/EpollDatagramChannel;->access$102(Lio/netty/channel/epoll/EpollDatagramChannel;Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_1

    .line 506
    :try_start_1
    iget-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {p1}, Lio/netty/channel/epoll/EpollDatagramChannel;->isActive()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 507
    iget-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {p1}, Lio/netty/channel/epoll/EpollDatagramChannel;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/ChannelPipeline;->fireChannelActive()Lio/netty/channel/ChannelPipeline;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x1

    goto :goto_1

    .line 513
    :cond_1
    :goto_0
    :try_start_2
    invoke-interface {p3}, Lio/netty/channel/ChannelPromise;->setSuccess()Lio/netty/channel/ChannelPromise;

    .line 514
    iget-object p1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-static {p1, v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->access$202(Lio/netty/channel/epoll/EpollDatagramChannel;Z)Z

    goto :goto_3

    :catchall_1
    move-exception p1

    :goto_1
    if-nez v1, :cond_2

    .line 511
    iget-object p2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {p2}, Lio/netty/channel/epoll/EpollDatagramChannel;->doClose()V

    goto :goto_2

    .line 513
    :cond_2
    invoke-interface {p3}, Lio/netty/channel/ChannelPromise;->setSuccess()Lio/netty/channel/ChannelPromise;

    .line 514
    iget-object p2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-static {p2, v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->access$202(Lio/netty/channel/epoll/EpollDatagramChannel;Z)Z

    :goto_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception p1

    .line 518
    invoke-interface {p3, p1}, Lio/netty/channel/ChannelPromise;->setFailure(Ljava/lang/Throwable;)Lio/netty/channel/ChannelPromise;

    :goto_3
    return-void
.end method

.method epollInReady()V
    .locals 15

    .line 525
    iget-object v0, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->fd()Lio/netty/channel/unix/Socket;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/channel/unix/Socket;->isInputShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 528
    :cond_0
    iget-object v0, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->config()Lio/netty/channel/epoll/EpollDatagramChannelConfig;

    move-result-object v0

    .line 529
    iget-object v1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    sget v2, Lio/netty/channel/epoll/Native;->EPOLLET:I

    invoke-virtual {v1, v2}, Lio/netty/channel/epoll/EpollDatagramChannel;->isFlagSet(I)Z

    move-result v1

    .line 531
    iget-boolean v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readPending:Z

    if-nez v2, :cond_1

    if-nez v1, :cond_1

    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v2

    if-nez v2, :cond_1

    .line 533
    invoke-virtual {p0}, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->clearEpollIn0()V

    return-void

    .line 537
    :cond_1
    iget-object v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->allocHandle:Lio/netty/channel/RecvByteBufAllocator$Handle;

    if-nez v2, :cond_2

    .line 539
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->getRecvByteBufAllocator()Lio/netty/channel/RecvByteBufAllocator;

    move-result-object v2

    invoke-interface {v2}, Lio/netty/channel/RecvByteBufAllocator;->newHandle()Lio/netty/channel/RecvByteBufAllocator$Handle;

    move-result-object v2

    iput-object v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->allocHandle:Lio/netty/channel/RecvByteBufAllocator$Handle;

    .line 542
    :cond_2
    iget-object v3, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v3}, Lio/netty/channel/epoll/EpollDatagramChannel;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v3

    if-eqz v1, :cond_3

    const v4, 0x7fffffff

    goto :goto_0

    .line 546
    :cond_3
    :try_start_0
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->getMaxMessagesPerRead()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :goto_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v8, v5

    const/4 v7, 0x0

    .line 552
    :cond_4
    :try_start_1
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->getAllocator()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v9

    invoke-interface {v2, v9}, Lio/netty/channel/RecvByteBufAllocator$Handle;->allocate(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/buffer/ByteBuf;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 553
    :try_start_2
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    .line 555
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->hasMemoryAddress()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 557
    iget-object v10, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v10}, Lio/netty/channel/epoll/EpollDatagramChannel;->fd()Lio/netty/channel/unix/Socket;

    move-result-object v10

    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->memoryAddress()J

    move-result-wide v11

    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v13

    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->capacity()I

    move-result v14

    invoke-virtual {v10, v11, v12, v13, v14}, Lio/netty/channel/unix/Socket;->recvFromAddress(JII)Lio/netty/channel/unix/DatagramSocketAddress;

    move-result-object v10

    goto :goto_1

    .line 560
    :cond_5
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v10

    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->writableBytes()I

    move-result v11

    invoke-virtual {v9, v10, v11}, Lio/netty/buffer/ByteBuf;->internalNioBuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 561
    iget-object v11, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v11}, Lio/netty/channel/epoll/EpollDatagramChannel;->fd()Lio/netty/channel/unix/Socket;

    move-result-object v11

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->position()I

    move-result v12

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->limit()I

    move-result v13

    invoke-virtual {v11, v10, v12, v13}, Lio/netty/channel/unix/Socket;->recvFrom(Ljava/nio/ByteBuffer;II)Lio/netty/channel/unix/DatagramSocketAddress;

    move-result-object v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    if-nez v10, :cond_7

    if-eqz v9, :cond_6

    .line 581
    :try_start_3
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->release()Z

    :cond_6
    if-nez v1, :cond_a

    .line 583
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 568
    :cond_7
    :try_start_4
    invoke-virtual {v10}, Lio/netty/channel/unix/DatagramSocketAddress;->receivedAmount()I

    move-result v11

    .line 569
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v12

    add-int/2addr v12, v11

    invoke-virtual {v9, v12}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    .line 570
    invoke-interface {v2, v11}, Lio/netty/channel/RecvByteBufAllocator$Handle;->record(I)V

    .line 571
    iput-boolean v6, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readPending:Z

    .line 573
    iget-object v11, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readBuf:Ljava/util/List;

    new-instance v12, Lio/netty/channel/socket/DatagramPacket;

    invoke-virtual {p0}, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->localAddress()Ljava/net/SocketAddress;

    move-result-object v13

    check-cast v13, Ljava/net/InetSocketAddress;

    invoke-direct {v12, v9, v13, v10}, Lio/netty/channel/socket/DatagramPacket;-><init>(Lio/netty/buffer/ByteBuf;Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)V

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v1, :cond_9

    .line 583
    :try_start_5
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v9

    if-nez v9, :cond_9

    goto :goto_3

    :catchall_0
    move-exception v8

    goto :goto_2

    :catchall_1
    move-exception v8

    move-object v9, v5

    :goto_2
    if-eqz v9, :cond_8

    .line 581
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->release()Z

    :cond_8
    if-nez v1, :cond_9

    .line 583
    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v9

    if-nez v9, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v7, v7, 0x1

    if-lt v7, v4, :cond_4

    .line 590
    invoke-virtual {p0}, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->isRdHup()Z

    move-result v9

    if-nez v9, :cond_4

    .line 592
    :cond_a
    :goto_3
    iget-object v1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readBuf:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    :goto_4
    if-ge v6, v1, :cond_b

    .line 594
    iget-object v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readBuf:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Lio/netty/channel/ChannelPipeline;->fireChannelRead(Ljava/lang/Object;)Lio/netty/channel/ChannelPipeline;

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 597
    :cond_b
    iget-object v1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readBuf:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 598
    invoke-interface {v3}, Lio/netty/channel/ChannelPipeline;->fireChannelReadComplete()Lio/netty/channel/ChannelPipeline;

    if-eqz v8, :cond_c

    .line 601
    invoke-interface {v3, v8}, Lio/netty/channel/ChannelPipeline;->fireExceptionCaught(Ljava/lang/Throwable;)Lio/netty/channel/ChannelPipeline;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 610
    :cond_c
    iget-boolean v1, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readPending:Z

    if-nez v1, :cond_d

    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v0

    if-nez v0, :cond_d

    .line 611
    iget-object v0, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->clearEpollIn()V

    :cond_d
    return-void

    :catchall_2
    move-exception v1

    .line 610
    iget-boolean v2, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->readPending:Z

    if-nez v2, :cond_e

    invoke-interface {v0}, Lio/netty/channel/socket/DatagramChannelConfig;->isAutoRead()Z

    move-result v0

    if-nez v0, :cond_e

    .line 611
    iget-object v0, p0, Lio/netty/channel/epoll/EpollDatagramChannel$EpollDatagramChannelUnsafe;->this$0:Lio/netty/channel/epoll/EpollDatagramChannel;

    invoke-virtual {v0}, Lio/netty/channel/epoll/EpollDatagramChannel;->clearEpollIn()V

    :cond_e
    throw v1
.end method
