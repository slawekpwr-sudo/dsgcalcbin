.class public final Lio/netty/channel/epoll/Native;
.super Ljava/lang/Object;
.source "Native.java"


# static fields
.field private static final CONNECTION_RESET_EXCEPTION_SENDFILE:Lio/netty/channel/unix/Errors$NativeIoException;

.field private static final CONNECTION_RESET_EXCEPTION_SENDMMSG:Lio/netty/channel/unix/Errors$NativeIoException;

.field private static final CONNECTION_RESET_EXCEPTION_SPLICE:Lio/netty/channel/unix/Errors$NativeIoException;

.field public static final EPOLLERR:I

.field public static final EPOLLET:I

.field public static final EPOLLIN:I

.field public static final EPOLLOUT:I

.field public static final EPOLLRDHUP:I

.field public static final IOV_MAX:I

.field public static final IS_SUPPORTING_SENDMMSG:Z

.field public static final IS_SUPPORTING_TCP_FASTOPEN:Z

.field public static final SSIZE_MAX:J

.field public static final TCP_MD5SIG_MAXKEYLEN:I

.field public static final UIO_MAX_IOV:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "os.name"

    .line 44
    invoke-static {v0}, Lio/netty/util/internal/SystemPropertyUtil;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "linux"

    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    const-class v0, Lio/netty/channel/epoll/Native;

    invoke-static {v0}, Lio/netty/util/internal/PlatformDependent;->getClassLoader(Ljava/lang/Class;)Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "netty-transport-native-epoll"

    invoke-static {v1, v0}, Lio/netty/util/internal/NativeLibraryLoader;->load(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 52
    invoke-static {}, Lio/netty/channel/epoll/Native;->epollin()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->EPOLLIN:I

    .line 53
    invoke-static {}, Lio/netty/channel/epoll/Native;->epollout()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->EPOLLOUT:I

    .line 54
    invoke-static {}, Lio/netty/channel/epoll/Native;->epollrdhup()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->EPOLLRDHUP:I

    .line 55
    invoke-static {}, Lio/netty/channel/epoll/Native;->epollet()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->EPOLLET:I

    .line 56
    invoke-static {}, Lio/netty/channel/epoll/Native;->epollerr()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->EPOLLERR:I

    .line 58
    invoke-static {}, Lio/netty/channel/epoll/Native;->iovMax()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->IOV_MAX:I

    .line 59
    invoke-static {}, Lio/netty/channel/epoll/Native;->uioMaxIov()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->UIO_MAX_IOV:I

    .line 60
    invoke-static {}, Lio/netty/channel/epoll/Native;->isSupportingSendmmsg()Z

    move-result v0

    sput-boolean v0, Lio/netty/channel/epoll/Native;->IS_SUPPORTING_SENDMMSG:Z

    .line 61
    invoke-static {}, Lio/netty/channel/epoll/Native;->isSupportingTcpFastopen()Z

    move-result v0

    sput-boolean v0, Lio/netty/channel/epoll/Native;->IS_SUPPORTING_TCP_FASTOPEN:Z

    .line 62
    invoke-static {}, Lio/netty/channel/epoll/Native;->ssizeMax()J

    move-result-wide v0

    sput-wide v0, Lio/netty/channel/epoll/Native;->SSIZE_MAX:J

    .line 63
    invoke-static {}, Lio/netty/channel/epoll/Native;->tcpMd5SigMaxKeyLen()I

    move-result v0

    sput v0, Lio/netty/channel/epoll/Native;->TCP_MD5SIG_MAXKEYLEN:I

    .line 70
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EPIPE_NEGATIVE:I

    const-string v1, "syscall:sendfile(...)"

    invoke-static {v1, v0}, Lio/netty/channel/unix/Errors;->newConnectionResetException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    sput-object v0, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SENDFILE:Lio/netty/channel/unix/Errors$NativeIoException;

    .line 72
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EPIPE_NEGATIVE:I

    const-string v1, "syscall:sendmmsg(...)"

    invoke-static {v1, v0}, Lio/netty/channel/unix/Errors;->newConnectionResetException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    sput-object v0, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SENDMMSG:Lio/netty/channel/unix/Errors$NativeIoException;

    .line 74
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EPIPE_NEGATIVE:I

    const-string v1, "syscall:splice(...)"

    invoke-static {v1, v0}, Lio/netty/channel/unix/Errors;->newConnectionResetException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object v0

    sput-object v0, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SPLICE:Lio/netty/channel/unix/Errors$NativeIoException;

    return-void

    .line 46
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Only supported on Linux"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native epollCreate()I
.end method

.method public static epollCtlAdd(III)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    invoke-static {p0, p1, p2}, Lio/netty/channel/epoll/Native;->epollCtlAdd0(III)I

    move-result p0

    if-ltz p0, :cond_0

    return-void

    :cond_0
    const-string p1, "epoll_ctl"

    .line 104
    invoke-static {p1, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0
.end method

.method private static native epollCtlAdd0(III)I
.end method

.method public static epollCtlDel(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-static {p0, p1}, Lio/netty/channel/epoll/Native;->epollCtlDel0(II)I

    move-result p0

    if-ltz p0, :cond_0

    return-void

    :cond_0
    const-string p1, "epoll_ctl"

    .line 120
    invoke-static {p1, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0
.end method

.method private static native epollCtlDel0(II)I
.end method

.method public static epollCtlMod(III)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-static {p0, p1, p2}, Lio/netty/channel/epoll/Native;->epollCtlMod0(III)I

    move-result p0

    if-ltz p0, :cond_0

    return-void

    :cond_0
    const-string p1, "epoll_ctl"

    .line 112
    invoke-static {p1, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0
.end method

.method private static native epollCtlMod0(III)I
.end method

.method public static epollWait(ILio/netty/channel/epoll/EpollEventArray;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p1}, Lio/netty/channel/epoll/EpollEventArray;->memoryAddress()J

    move-result-wide v0

    invoke-virtual {p1}, Lio/netty/channel/epoll/EpollEventArray;->length()I

    move-result p1

    invoke-static {p0, v0, v1, p1, p2}, Lio/netty/channel/epoll/Native;->epollWait0(IJII)I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    :cond_0
    const-string p1, "epoll_wait"

    .line 95
    invoke-static {p1, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0
.end method

.method private static native epollWait0(IJII)I
.end method

.method private static native epollerr()I
.end method

.method private static native epollet()I
.end method

.method private static native epollin()I
.end method

.method private static native epollout()I
.end method

.method private static native epollrdhup()I
.end method

.method private static native eventFd()I
.end method

.method public static native eventFdRead(I)V
.end method

.method public static native eventFdWrite(IJ)V
.end method

.method public static native getTcpKeepCnt(I)I
.end method

.method public static native getTcpKeepIdle(I)I
.end method

.method public static native getTcpKeepIntvl(I)I
.end method

.method public static native getTcpNotSentLowAt(I)I
.end method

.method public static native getTcpUserTimeout(I)I
.end method

.method public static native getTrafficClass(I)I
.end method

.method private static native iovMax()I
.end method

.method public static native isBroadcast(I)I
.end method

.method public static native isIpFreeBind(I)I
.end method

.method public static native isReuseAddress(I)I
.end method

.method public static native isReusePort(I)I
.end method

.method private static native isSupportingSendmmsg()Z
.end method

.method private static native isSupportingTcpFastopen()Z
.end method

.method public static native kernelVersion()Ljava/lang/String;
.end method

.method public static newEpollCreate()Lio/netty/channel/unix/FileDescriptor;
    .locals 2

    .line 87
    new-instance v0, Lio/netty/channel/unix/FileDescriptor;

    invoke-static {}, Lio/netty/channel/epoll/Native;->epollCreate()I

    move-result v1

    invoke-direct {v0, v1}, Lio/netty/channel/unix/FileDescriptor;-><init>(I)V

    return-object v0
.end method

.method public static newEventFd()Lio/netty/channel/unix/FileDescriptor;
    .locals 2

    .line 79
    new-instance v0, Lio/netty/channel/unix/FileDescriptor;

    invoke-static {}, Lio/netty/channel/epoll/Native;->eventFd()I

    move-result v1

    invoke-direct {v0, v1}, Lio/netty/channel/unix/FileDescriptor;-><init>(I)V

    return-object v0
.end method

.method public static native offsetofEpollData()I
.end method

.method public static recvFd(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-static {p0}, Lio/netty/channel/epoll/Native;->recvFd0(I)I

    move-result p0

    if-lez p0, :cond_0

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, -0x1

    return p0

    .line 176
    :cond_1
    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EAGAIN_NEGATIVE:I

    if-eq p0, v0, :cond_3

    sget v0, Lio/netty/channel/unix/Errors;->ERRNO_EWOULDBLOCK_NEGATIVE:I

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "recvFd"

    .line 180
    invoke-static {v0, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0

    :cond_3
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static native recvFd0(I)I
.end method

.method public static sendFd(II)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-static {p0, p1}, Lio/netty/channel/epoll/Native;->sendFd0(II)I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    .line 190
    :cond_0
    sget p1, Lio/netty/channel/unix/Errors;->ERRNO_EAGAIN_NEGATIVE:I

    if-eq p0, p1, :cond_2

    sget p1, Lio/netty/channel/unix/Errors;->ERRNO_EWOULDBLOCK_NEGATIVE:I

    if-ne p0, p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "sendFd"

    .line 194
    invoke-static {p1, p0}, Lio/netty/channel/unix/Errors;->newIOException(Ljava/lang/String;I)Lio/netty/channel/unix/Errors$NativeIoException;

    move-result-object p0

    throw p0

    :cond_2
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method private static native sendFd0(II)I
.end method

.method public static sendfile(ILio/netty/channel/DefaultFileRegion;JJJ)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Lio/netty/channel/DefaultFileRegion;->open()V

    .line 142
    invoke-static/range {p0 .. p7}, Lio/netty/channel/epoll/Native;->sendfile0(ILio/netty/channel/DefaultFileRegion;JJJ)J

    move-result-wide p0

    const-wide/16 p2, 0x0

    cmp-long p4, p0, p2

    if-ltz p4, :cond_0

    return-wide p0

    :cond_0
    long-to-int p1, p0

    .line 146
    sget-object p0, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SENDFILE:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p2, "sendfile"

    invoke-static {p2, p1, p0}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method private static native sendfile0(ILio/netty/channel/DefaultFileRegion;JJJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public static sendmmsg(I[Lio/netty/channel/epoll/NativeDatagramPacketArray$NativeDatagramPacket;II)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    invoke-static {p0, p1, p2, p3}, Lio/netty/channel/epoll/Native;->sendmmsg0(I[Lio/netty/channel/epoll/NativeDatagramPacketArray$NativeDatagramPacket;II)I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    .line 158
    :cond_0
    sget-object p1, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SENDMMSG:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p2, "sendmmsg"

    invoke-static {p2, p0, p1}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p0

    return p0
.end method

.method private static native sendmmsg0(I[Lio/netty/channel/epoll/NativeDatagramPacketArray$NativeDatagramPacket;II)I
.end method

.method public static native setBroadcast(II)V
.end method

.method public static native setIpFreeBind(II)V
.end method

.method public static native setReuseAddress(II)V
.end method

.method public static native setReusePort(II)V
.end method

.method public static native setTcpFastopen(II)V
.end method

.method public static native setTcpKeepCnt(II)V
.end method

.method public static native setTcpKeepIdle(II)V
.end method

.method public static native setTcpKeepIntvl(II)V
.end method

.method public static setTcpMd5Sig(ILjava/net/InetAddress;[B)V
    .locals 1

    .line 229
    invoke-static {p1}, Lio/netty/channel/unix/NativeInetAddress;->newInstance(Ljava/net/InetAddress;)Lio/netty/channel/unix/NativeInetAddress;

    move-result-object p1

    .line 230
    invoke-virtual {p1}, Lio/netty/channel/unix/NativeInetAddress;->address()[B

    move-result-object v0

    invoke-virtual {p1}, Lio/netty/channel/unix/NativeInetAddress;->scopeId()I

    move-result p1

    invoke-static {p0, v0, p1, p2}, Lio/netty/channel/epoll/Native;->setTcpMd5Sig0(I[BI[B)V

    return-void
.end method

.method private static native setTcpMd5Sig0(I[BI[B)V
.end method

.method public static native setTcpNotSentLowAt(II)V
.end method

.method public static native setTcpUserTimeout(II)V
.end method

.method public static native setTrafficClass(II)V
.end method

.method public static native sizeofEpollEvent()I
.end method

.method public static splice(IJIJJ)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-static/range {p0 .. p7}, Lio/netty/channel/epoll/Native;->splice0(IJIJJ)I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    .line 131
    :cond_0
    sget-object p1, Lio/netty/channel/epoll/Native;->CONNECTION_RESET_EXCEPTION_SPLICE:Lio/netty/channel/unix/Errors$NativeIoException;

    const-string p2, "splice"

    invoke-static {p2, p0, p1}, Lio/netty/channel/unix/Errors;->ioResult(Ljava/lang/String;ILio/netty/channel/unix/Errors$NativeIoException;)I

    move-result p0

    return p0
.end method

.method private static native splice0(IJIJJ)I
.end method

.method private static native ssizeMax()J
.end method

.method public static tcpInfo(ILio/netty/channel/epoll/EpollTcpInfo;)V
    .locals 0

    .line 223
    iget-object p1, p1, Lio/netty/channel/epoll/EpollTcpInfo;->info:[I

    invoke-static {p0, p1}, Lio/netty/channel/epoll/Native;->tcpInfo0(I[I)V

    return-void
.end method

.method private static native tcpInfo0(I[I)V
.end method

.method private static native tcpMd5SigMaxKeyLen()I
.end method

.method private static native uioMaxIov()I
.end method
