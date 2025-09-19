.class public final Lio/netty/channel/unix/Socket;
.super Lio/netty/channel/unix/FileDescriptor;
.source "Socket.java"


# instance fields
.field private volatile inputShutdown:Z

.field private volatile outputShutdown:Z


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lio/netty/channel/unix/FileDescriptor;-><init>(I)V

    return-void
.end method

.method private static native accept(I[B)I
.end method

.method private static native bind(I[BII)I
.end method

.method private static native bindDomainSocket(I[B)I
.end method

.method private static native connect(I[BII)I
.end method

.method private static native connectDomainSocket(I[B)I
.end method

.method private static native finishConnect(I)I
.end method

.method private static native getReceiveBufferSize(I)I
.end method

.method private static native getSendBufferSize(I)I
.end method

.method private static native getSoError(I)I
.end method

.method private static native getSoLinger(I)I
.end method

.method private static native isKeepAlive(I)I
.end method

.method private static native isTcpCork(I)I
.end method

.method private static native isTcpNoDelay(I)I
.end method

.method private static native listen(II)I
.end method

.method private static native localAddress(I)[B
.end method

.method public static newSocketDgram()Lio/netty/channel/unix/Socket;
    .locals 3

    .line 306
    invoke-static {}, Lio/netty/channel/unix/Socket;->newSocketDgramFd()I

    move-result v0

    if-ltz v0, :cond_0

    .line 310
    new-instance v1, Lio/netty/channel/unix/Socket;

    invoke-direct {v1, v0}, Lio/netty/channel/unix/Socket;-><init>(I)V

    return-object v1

    .line 308
    :cond_0
    new-instance v1, Lio/netty/channel/ChannelException;

    const-string v2, "newSocketDgram"

    invoke-static {v2, v0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/netty/channel/ChannelException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static native newSocketDgramFd()I
.end method

.method public static newSocketDomain()Lio/netty/channel/unix/Socket;
    .locals 3

    .line 314
    invoke-static {}, Lio/netty/channel/unix/Socket;->newSocketDomainFd()I

    move-result v0

    if-ltz v0, :cond_0

    .line 318
    new-instance v1, Lio/netty/channel/unix/Socket;

    invoke-direct {v1, v0}, Lio/netty/channel/unix/Socket;-><init>(I)V

    return-object v1

    .line 316
    :cond_0
    new-instance v1, Lio/netty/channel/ChannelException;

    const-string v2, "newSocketDomain"

    invoke-static {v2, v0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/netty/channel/ChannelException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static native newSocketDomainFd()I
.end method

.method public static newSocketStream()Lio/netty/channel/unix/Socket;
    .locals 3

    .line 298
    invoke-static {}, Lio/netty/channel/unix/Socket;->newSocketStreamFd()I

    move-result v0

    if-ltz v0, :cond_0

    .line 302
    new-instance v1, Lio/netty/channel/unix/Socket;

    invoke-direct {v1, v0}, Lio/netty/channel/unix/Socket;-><init>(I)V

    return-object v1

    .line 300
    :cond_0
    new-instance v1, Lio/netty/channel/ChannelException;

    const-string v2, "newSocketStream"

    invoke-static {v2, v0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/netty/channel/ChannelException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static native newSocketStreamFd()I
.end method

.method private static native recvFrom(ILjava/nio/ByteBuffer;II)Lio/netty/channel/unix/DatagramSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native recvFromAddress(IJII)Lio/netty/channel/unix/DatagramSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native remoteAddress(I)[B
.end method

.method private static native sendTo(ILjava/nio/ByteBuffer;II[BII)I
.end method

.method private static native sendToAddress(IJII[BII)I
.end method

.method private static native sendToAddresses(IJI[BII)I
.end method

.method private static native setKeepAlive(II)V
.end method

.method private static native setReceiveBufferSize(II)V
.end method

.method private static native setSendBufferSize(II)V
.end method

.method private static native setSoLinger(II)V
.end method

.method private static native setTcpCork(II)V
.end method

.method private static native setTcpNoDelay(II)V
.end method

.method private static native shutdown(IZZ)I
.end method


# virtual methods
.method public accept([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->accept(I[B)I

    move-result p1

    if-ltz p1, :cond_0

    return p1

    .line 211
    :cond_0
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EAGAIN_NEGATIVE:I

    if-eq p1, v0, :cond_2

    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EWOULDBLOCK_NEGATIVE:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "accept"

    .line 215
    invoke-static {v0, p1}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p1

    throw p1

    :cond_2
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public bind(Ljava/net/SocketAddress;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    instance-of v0, p1, Ljava/net/InetSocketAddress;

    const-string v1, "bind"

    if-eqz v0, :cond_1

    .line 182
    check-cast p1, Ljava/net/InetSocketAddress;

    .line 183
    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Lio/netty/channel/unix/NativeInetAddress;->newInstance(Ljava/net/InetAddress;)Lio/netty/channel/unix/NativeInetAddress;

    move-result-object v0

    .line 184
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v2

    iget-object v3, v0, Lio/netty/channel/unix/NativeInetAddress;->address:[B

    iget v0, v0, Lio/netty/channel/unix/NativeInetAddress;->scopeId:I

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    invoke-static {v2, v3, v0, p1}, Lio/netty/channel/unix/Socket;->bind(I[BII)I

    move-result p1

    if-ltz p1, :cond_0

    goto :goto_0

    .line 186
    :cond_0
    invoke-static {v1, p1}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p1

    throw p1

    .line 188
    :cond_1
    instance-of v0, p1, Lio/netty/channel/unix/DomainSocketAddress;

    if-eqz v0, :cond_3

    .line 189
    check-cast p1, Lio/netty/channel/unix/DomainSocketAddress;

    .line 190
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lio/netty/channel/unix/DomainSocketAddress;->path()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->bindDomainSocket(I[B)I

    move-result p1

    if-ltz p1, :cond_2

    :goto_0
    return-void

    .line 192
    :cond_2
    invoke-static {v1, p1}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p1

    throw p1

    .line 195
    :cond_3
    new-instance v0, Ljava/lang/Error;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected SocketAddress implementation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public connect(Ljava/net/SocketAddress;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    instance-of v0, p1, Ljava/net/InetSocketAddress;

    if-eqz v0, :cond_0

    .line 149
    check-cast p1, Ljava/net/InetSocketAddress;

    .line 150
    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Lio/netty/channel/unix/NativeInetAddress;->newInstance(Ljava/net/InetAddress;)Lio/netty/channel/unix/NativeInetAddress;

    move-result-object v0

    .line 151
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v1

    iget-object v2, v0, Lio/netty/channel/unix/NativeInetAddress;->address:[B

    iget v0, v0, Lio/netty/channel/unix/NativeInetAddress;->scopeId:I

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    invoke-static {v1, v2, v0, p1}, Lio/netty/channel/unix/Socket;->connect(I[BII)I

    move-result p1

    goto :goto_0

    .line 152
    :cond_0
    instance-of v0, p1, Lio/netty/channel/unix/DomainSocketAddress;

    if-eqz v0, :cond_3

    .line 153
    check-cast p1, Lio/netty/channel/unix/DomainSocketAddress;

    .line 154
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lio/netty/channel/unix/DomainSocketAddress;->path()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->connectDomainSocket(I[B)I

    move-result p1

    :goto_0
    if-gez p1, :cond_2

    .line 159
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EINPROGRESS_NEGATIVE:I

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const-string v0, "connect"

    .line 163
    invoke-static {v0, p1}, Lio/netty/channel/unix/Errors;->newConnectException(Ljava/lang/String;I)Ljava/net/ConnectException;

    move-result-object p1

    throw p1

    :cond_2
    const/4 p1, 0x1

    return p1

    .line 156
    :cond_3
    new-instance v0, Ljava/lang/Error;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected SocketAddress implementation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public finishConnect()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->finishConnect(I)I

    move-result v0

    if-gez v0, :cond_1

    .line 171
    sget v1, Lio/netty/channel/unix/Errors;->ERRNO_EINPROGRESS_NEGATIVE:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const-string v1, "finishConnect"

    .line 175
    invoke-static {v1, v0}, Lio/netty/channel/unix/Errors;->newConnectException(Ljava/lang/String;I)Ljava/net/ConnectException;

    move-result-object v0

    throw v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public getReceiveBufferSize()I
    .locals 1

    .line 239
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->getReceiveBufferSize(I)I

    move-result v0

    return v0
.end method

.method public getSendBufferSize()I
    .locals 1

    .line 243
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->getSendBufferSize(I)I

    move-result v0

    return v0
.end method

.method public getSoError()I
    .locals 1

    .line 263
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->getSoError(I)I

    move-result v0

    return v0
.end method

.method public getSoLinger()I
    .locals 1

    .line 259
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->getSoLinger(I)I

    move-result v0

    return v0
.end method

.method public isInputShutdown()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lio/netty/channel/unix/Socket;->inputShutdown:Z

    return v0
.end method

.method public isKeepAlive()Z
    .locals 1

    .line 247
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->isKeepAlive(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isOutputShutdown()Z
    .locals 1

    .line 74
    iget-boolean v0, p0, Lio/netty/channel/unix/Socket;->outputShutdown:Z

    return v0
.end method

.method public isShutdown()Z
    .locals 1

    .line 66
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->isInputShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->isOutputShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTcpCork()Z
    .locals 1

    .line 255
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->isTcpCork(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTcpNoDelay()Z
    .locals 1

    .line 251
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->isTcpNoDelay(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public listen(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->listen(II)I

    move-result p1

    if-ltz p1, :cond_0

    return-void

    :cond_0
    const-string v0, "listen"

    .line 202
    invoke-static {v0, p1}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p1

    throw p1
.end method

.method public localAddress()Ljava/net/InetSocketAddress;
    .locals 3

    .line 229
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->localAddress(I)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 235
    array-length v2, v0

    invoke-static {v0, v1, v2}, Lio/netty/channel/unix/NativeInetAddress;->address([BII)Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method public recvFrom(Ljava/nio/ByteBuffer;II)Lio/netty/channel/unix/DatagramSocketAddress;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1, p2, p3}, Lio/netty/channel/unix/Socket;->recvFrom(ILjava/nio/ByteBuffer;II)Lio/netty/channel/unix/DatagramSocketAddress;

    move-result-object p1

    return-object p1
.end method

.method public recvFromAddress(JII)Lio/netty/channel/unix/DatagramSocketAddress;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1, p2, p3, p4}, Lio/netty/channel/unix/Socket;->recvFromAddress(IJII)Lio/netty/channel/unix/DatagramSocketAddress;

    move-result-object p1

    return-object p1
.end method

.method public remoteAddress()Ljava/net/InetSocketAddress;
    .locals 3

    .line 219
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/netty/channel/unix/Socket;->remoteAddress(I)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 225
    array-length v2, v0

    invoke-static {v0, v1, v2}, Lio/netty/channel/unix/NativeInetAddress;->address([BII)Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method public sendTo(Ljava/nio/ByteBuffer;IILjava/net/InetAddress;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    instance-of v0, p4, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {p4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 84
    check-cast p4, Ljava/net/Inet6Address;

    invoke-virtual {p4}, Ljava/net/Inet6Address;->getScopeId()I

    move-result p4

    move v6, p4

    move-object v5, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 88
    invoke-virtual {p4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p4

    invoke-static {p4}, Lio/netty/channel/unix/NativeInetAddress;->ipv4MappedIpv6Address([B)[B

    move-result-object p4

    move-object v5, p4

    const/4 v6, 0x0

    .line 90
    :goto_0
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v1

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v7, p5

    invoke-static/range {v1 .. v7}, Lio/netty/channel/unix/Socket;->sendTo(ILjava/nio/ByteBuffer;II[BII)I

    move-result p1

    if-ltz p1, :cond_1

    return p1

    .line 94
    :cond_1
    sget-object p2, Lio/netty/channel/unix/Errors;->CONNECTION_RESET_EXCEPTION_SENDTO:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p3, "sendTo"

    invoke-static {p3, p1, p2}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p1

    return p1
.end method

.method public sendToAddress(JIILjava/net/InetAddress;I)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    instance-of v0, p5, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {p5}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 105
    check-cast p5, Ljava/net/Inet6Address;

    invoke-virtual {p5}, Ljava/net/Inet6Address;->getScopeId()I

    move-result p5

    move v7, p5

    move-object v6, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 109
    invoke-virtual {p5}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p5

    invoke-static {p5}, Lio/netty/channel/unix/NativeInetAddress;->ipv4MappedIpv6Address([B)[B

    move-result-object p5

    move-object v6, p5

    const/4 v7, 0x0

    .line 111
    :goto_0
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v1

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move v8, p6

    invoke-static/range {v1 .. v8}, Lio/netty/channel/unix/Socket;->sendToAddress(IJII[BII)I

    move-result p1

    if-ltz p1, :cond_1

    return p1

    .line 115
    :cond_1
    sget-object p2, Lio/netty/channel/unix/Errors;->CONNECTION_RESET_EXCEPTION_SENDTO:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p3, "sendToAddress"

    invoke-static {p3, p1, p2}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p1

    return p1
.end method

.method public sendToAddresses(JILjava/net/InetAddress;I)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    instance-of v0, p4, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {p4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 125
    check-cast p4, Ljava/net/Inet6Address;

    invoke-virtual {p4}, Ljava/net/Inet6Address;->getScopeId()I

    move-result p4

    move v6, p4

    move-object v5, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 129
    invoke-virtual {p4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p4

    invoke-static {p4}, Lio/netty/channel/unix/NativeInetAddress;->ipv4MappedIpv6Address([B)[B

    move-result-object p4

    move-object v5, p4

    const/4 v6, 0x0

    .line 131
    :goto_0
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v1

    move-wide v2, p1

    move v4, p3

    move v7, p5

    invoke-static/range {v1 .. v7}, Lio/netty/channel/unix/Socket;->sendToAddresses(IJI[BII)I

    move-result p1

    if-ltz p1, :cond_1

    return p1

    .line 135
    :cond_1
    sget-object p2, Lio/netty/channel/unix/Errors;->CONNECTION_RESET_EXCEPTION_SENDMSG:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p3, "sendToAddresses"

    invoke-static {p3, p1, p2}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p1

    return p1
.end method

.method public setKeepAlive(Z)V
    .locals 1

    .line 267
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setKeepAlive(II)V

    return-void
.end method

.method public setReceiveBufferSize(I)V
    .locals 1

    .line 271
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setReceiveBufferSize(II)V

    return-void
.end method

.method public setSendBufferSize(I)V
    .locals 1

    .line 275
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setSendBufferSize(II)V

    return-void
.end method

.method public setSoLinger(I)V
    .locals 1

    .line 287
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setSoLinger(II)V

    return-void
.end method

.method public setTcpCork(Z)V
    .locals 1

    .line 283
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setTcpCork(II)V

    return-void
.end method

.method public setTcpNoDelay(Z)V
    .locals 1

    .line 279
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lio/netty/channel/unix/Socket;->setTcpNoDelay(II)V

    return-void
.end method

.method public shutdown()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p0, v0, v0}, Lio/netty/channel/unix/Socket;->shutdown(ZZ)V

    return-void
.end method

.method public shutdown(ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    .line 53
    iget-boolean v2, p0, Lio/netty/channel/unix/Socket;->inputShutdown:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    iput-boolean v2, p0, Lio/netty/channel/unix/Socket;->inputShutdown:Z

    if-nez p2, :cond_2

    .line 54
    iget-boolean v2, p0, Lio/netty/channel/unix/Socket;->outputShutdown:Z

    if-eqz v2, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    iput-boolean v0, p0, Lio/netty/channel/unix/Socket;->outputShutdown:Z

    .line 55
    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v0

    invoke-static {v0, p1, p2}, Lio/netty/channel/unix/Socket;->shutdown(IZZ)I

    move-result p1

    if-gez p1, :cond_4

    .line 57
    sget-object p2, Lio/netty/channel/unix/Errors;->CONNECTION_NOT_CONNECTED_SHUTDOWN_EXCEPTION:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string v0, "shutdown"

    invoke-static {v0, p1, p2}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    :cond_4
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Socket{fd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/netty/channel/unix/Socket;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
