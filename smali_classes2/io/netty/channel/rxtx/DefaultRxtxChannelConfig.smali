.class final Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;
.super Lio/netty/channel/DefaultChannelConfig;
.source "DefaultRxtxChannelConfig.java"

# interfaces
.implements Lio/netty/channel/rxtx/RxtxChannelConfig;


# instance fields
.field private volatile baudrate:I

.field private volatile databits:Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

.field private volatile dtr:Z

.field private volatile paritybit:Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

.field private volatile readTimeout:I

.field private volatile rts:Z

.field private volatile stopbits:Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

.field private volatile waitTime:I


# direct methods
.method constructor <init>(Lio/netty/channel/rxtx/RxtxChannel;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lio/netty/channel/DefaultChannelConfig;-><init>(Lio/netty/channel/Channel;)V

    const p1, 0x1c200

    .line 33
    iput p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->baudrate:I

    .line 36
    sget-object p1, Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;->STOPBITS_1:Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->stopbits:Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    .line 37
    sget-object p1, Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;->DATABITS_8:Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->databits:Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    .line 38
    sget-object p1, Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;->NONE:Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->paritybit:Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    const/16 p1, 0x3e8

    .line 40
    iput p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->readTimeout:I

    return-void
.end method


# virtual methods
.method public getBaudrate()I
    .locals 1

    .line 133
    iget v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->baudrate:I

    return v0
.end method

.method public getDatabits()Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;
    .locals 1

    .line 143
    iget-object v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->databits:Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    return-object v0
.end method

.method public getOption(Lio/netty/channel/ChannelOption;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/channel/ChannelOption<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 54
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->BAUD_RATE:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_0

    .line 55
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getBaudrate()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 57
    :cond_0
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DTR:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_1

    .line 58
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->isDtr()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 60
    :cond_1
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->RTS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_2

    .line 61
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->isRts()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 63
    :cond_2
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->STOP_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_3

    .line 64
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getStopbits()Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    move-result-object p1

    return-object p1

    .line 66
    :cond_3
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DATA_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_4

    .line 67
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getDatabits()Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    move-result-object p1

    return-object p1

    .line 69
    :cond_4
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->PARITY_BIT:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_5

    .line 70
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getParitybit()Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    move-result-object p1

    return-object p1

    .line 72
    :cond_5
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->WAIT_TIME:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_6

    .line 73
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getWaitTimeMillis()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 75
    :cond_6
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->READ_TIMEOUT:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_7

    .line 76
    invoke-virtual {p0}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getReadTimeout()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 78
    :cond_7
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->getOption(Lio/netty/channel/ChannelOption;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getOptions()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lio/netty/channel/ChannelOption<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-super {p0}, Lio/netty/channel/DefaultChannelConfig;->getOptions()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [Lio/netty/channel/ChannelOption;

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->BAUD_RATE:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->DTR:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->RTS:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->STOP_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->DATA_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->PARITY_BIT:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Lio/netty/channel/rxtx/RxtxChannelOption;->WAIT_TIME:Lio/netty/channel/rxtx/RxtxChannelOption;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->getOptions(Ljava/util/Map;[Lio/netty/channel/ChannelOption;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getParitybit()Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;
    .locals 1

    .line 148
    iget-object v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->paritybit:Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    return-object v0
.end method

.method public getReadTimeout()I
    .locals 1

    .line 198
    iget v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->readTimeout:I

    return v0
.end method

.method public getStopbits()Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;
    .locals 1

    .line 138
    iget-object v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->stopbits:Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    return-object v0
.end method

.method public getWaitTimeMillis()I
    .locals 1

    .line 175
    iget v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->waitTime:I

    return v0
.end method

.method public isDtr()Z
    .locals 1

    .line 153
    iget-boolean v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->dtr:Z

    return v0
.end method

.method public isRts()Z
    .locals 1

    .line 164
    iget-boolean v0, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->rts:Z

    return v0
.end method

.method public bridge synthetic setAllocator(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setAllocator(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setAllocator(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 221
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setAllocator(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public bridge synthetic setAutoClose(Z)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setAutoClose(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setAutoClose(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 239
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setAutoClose(Z)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public bridge synthetic setAutoRead(Z)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setAutoRead(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setAutoRead(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 233
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setAutoRead(Z)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public setBaudrate(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 109
    iput p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->baudrate:I

    return-object p0
.end method

.method public bridge synthetic setConnectTimeoutMillis(I)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setConnectTimeoutMillis(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setConnectTimeoutMillis(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 203
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setConnectTimeoutMillis(I)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public setDatabits(Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 121
    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->databits:Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    return-object p0
.end method

.method public setDtr(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 158
    iput-boolean p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->dtr:Z

    return-object p0
.end method

.method public bridge synthetic setMaxMessagesPerRead(I)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setMaxMessagesPerRead(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setMaxMessagesPerRead(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 209
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setMaxMessagesPerRead(I)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public bridge synthetic setMessageSizeEstimator(Lio/netty/channel/MessageSizeEstimator;)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setMessageSizeEstimator(Lio/netty/channel/MessageSizeEstimator;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setMessageSizeEstimator(Lio/netty/channel/MessageSizeEstimator;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 257
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setMessageSizeEstimator(Lio/netty/channel/MessageSizeEstimator;)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public setOption(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/channel/ChannelOption<",
            "TT;>;TT;)Z"
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1, p2}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->validate(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)V

    .line 85
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->BAUD_RATE:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_0

    .line 86
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setBaudrate(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 87
    :cond_0
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DTR:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_1

    .line 88
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setDtr(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 89
    :cond_1
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->RTS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_2

    .line 90
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setRts(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 91
    :cond_2
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->STOP_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_3

    .line 92
    check-cast p2, Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    invoke-virtual {p0, p2}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setStopbits(Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 93
    :cond_3
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DATA_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_4

    .line 94
    check-cast p2, Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;

    invoke-virtual {p0, p2}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setDatabits(Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 95
    :cond_4
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->PARITY_BIT:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_5

    .line 96
    check-cast p2, Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    invoke-virtual {p0, p2}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setParitybit(Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 97
    :cond_5
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->WAIT_TIME:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_6

    .line 98
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setWaitTimeMillis(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    goto :goto_0

    .line 99
    :cond_6
    sget-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->READ_TIMEOUT:Lio/netty/channel/rxtx/RxtxChannelOption;

    if-ne p1, v0, :cond_7

    .line 100
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setReadTimeout(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    :goto_0
    const/4 p1, 0x1

    return p1

    .line 102
    :cond_7
    invoke-super {p0, p1, p2}, Lio/netty/channel/DefaultChannelConfig;->setOption(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setParitybit(Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 127
    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->paritybit:Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;

    return-object p0
.end method

.method public setReadTimeout(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 1

    if-ltz p1, :cond_0

    .line 192
    iput p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->readTimeout:I

    return-object p0

    .line 190
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "readTime must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic setRecvByteBufAllocator(Lio/netty/channel/RecvByteBufAllocator;)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setRecvByteBufAllocator(Lio/netty/channel/RecvByteBufAllocator;)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setRecvByteBufAllocator(Lio/netty/channel/RecvByteBufAllocator;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 227
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setRecvByteBufAllocator(Lio/netty/channel/RecvByteBufAllocator;)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public setRts(Z)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 169
    iput-boolean p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->rts:Z

    return-object p0
.end method

.method public setStopbits(Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 115
    iput-object p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->stopbits:Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;

    return-object p0
.end method

.method public setWaitTimeMillis(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 1

    if-ltz p1, :cond_0

    .line 183
    iput p1, p0, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->waitTime:I

    return-object p0

    .line 181
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Wait time must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic setWriteBufferHighWaterMark(I)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setWriteBufferHighWaterMark(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setWriteBufferHighWaterMark(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 245
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setWriteBufferHighWaterMark(I)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public bridge synthetic setWriteBufferLowWaterMark(I)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setWriteBufferLowWaterMark(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setWriteBufferLowWaterMark(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 251
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setWriteBufferLowWaterMark(I)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method

.method public bridge synthetic setWriteSpinCount(I)Lio/netty/channel/ChannelConfig;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lio/netty/channel/rxtx/DefaultRxtxChannelConfig;->setWriteSpinCount(I)Lio/netty/channel/rxtx/RxtxChannelConfig;

    move-result-object p1

    return-object p1
.end method

.method public setWriteSpinCount(I)Lio/netty/channel/rxtx/RxtxChannelConfig;
    .locals 0

    .line 215
    invoke-super {p0, p1}, Lio/netty/channel/DefaultChannelConfig;->setWriteSpinCount(I)Lio/netty/channel/ChannelConfig;

    return-object p0
.end method
