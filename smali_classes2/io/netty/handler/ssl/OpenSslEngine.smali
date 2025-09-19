.class public final Lio/netty/handler/ssl/OpenSslEngine;
.super Ljavax/net/ssl/SSLEngine;
.source "OpenSslEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;,
        Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
    }
.end annotation


# static fields
.field private static final CLOSED_NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult;

.field private static final DESTROYED_UPDATER:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater<",
            "Lio/netty/handler/ssl/OpenSslEngine;",
            ">;"
        }
    .end annotation
.end field

.field private static final EMPTY_ADDR:J

.field private static final EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

.field private static final EMPTY_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

.field private static final ENCRYPTED_PACKET_OVERSIZED:Ljavax/net/ssl/SSLException;

.field private static final ENGINE_CLOSED:Ljavax/net/ssl/SSLException;

.field private static final INVALID_CIPHER:Ljava/lang/String; = "SSL_NULL_WITH_NULL_NULL"

.field private static final MAX_CIPHERTEXT_LENGTH:I = 0x4800

.field private static final MAX_COMPRESSED_LENGTH:I = 0x4400

.field static final MAX_ENCRYPTED_PACKET_LENGTH:I = 0x4919

.field static final MAX_ENCRYPTION_OVERHEAD_LENGTH:I = 0x919

.field private static final MAX_PLAINTEXT_LENGTH:I = 0x4000

.field private static final NEED_UNWRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;

.field private static final NEED_UNWRAP_OK:Ljavax/net/ssl/SSLEngineResult;

.field private static final NEED_WRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;

.field private static final NEED_WRAP_OK:Ljavax/net/ssl/SSLEngineResult;

.field private static final PROTOCOL_SSL_V2:Ljava/lang/String; = "SSLv2"

.field private static final PROTOCOL_SSL_V2_HELLO:Ljava/lang/String; = "SSLv2Hello"

.field private static final PROTOCOL_SSL_V3:Ljava/lang/String; = "SSLv3"

.field private static final PROTOCOL_TLS_V1:Ljava/lang/String; = "TLSv1"

.field private static final PROTOCOL_TLS_V1_1:Ljava/lang/String; = "TLSv1.1"

.field private static final PROTOCOL_TLS_V1_2:Ljava/lang/String; = "TLSv1.2"

.field private static final RENEGOTIATION_UNSUPPORTED:Ljavax/net/ssl/SSLException;

.field private static final SUPPORTED_PROTOCOLS:[Ljava/lang/String;

.field private static final SUPPORTED_PROTOCOLS_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final logger:Lio/netty/util/internal/logging/InternalLogger;


# instance fields
.field private volatile algorithmConstraints:Ljava/lang/Object;

.field private final alloc:Lio/netty/buffer/ByteBufAllocator;

.field private final apn:Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;

.field private volatile clientAuth:Lio/netty/handler/ssl/ClientAuth;

.field private final clientMode:Z

.field private volatile destroyed:I

.field private volatile endPointIdentificationAlgorithm:Ljava/lang/String;

.field private engineClosed:Z

.field private final engineMap:Lio/netty/handler/ssl/OpenSslEngineMap;

.field handshakeException:Ljavax/net/ssl/SSLHandshakeException;

.field private handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

.field private isInboundDone:Z

.field private isOutboundDone:Z

.field private final localCerts:[Ljava/security/cert/Certificate;

.field private networkBIO:J

.field private receivedShutdown:Z

.field private final rejectRemoteInitiatedRenegation:Z

.field private final session:Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

.field private final singleDstBuffer:[Ljava/nio/ByteBuffer;

.field private final singleSrcBuffer:[Ljava/nio/ByteBuffer;

.field private ssl:J


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 65
    const-class v0, Lio/netty/handler/ssl/OpenSslEngine;

    invoke-static {v0}, Lio/netty/util/internal/logging/InternalLoggerFactory;->getInstance(Ljava/lang/Class;)Lio/netty/util/internal/logging/InternalLogger;

    move-result-object v1

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->logger:Lio/netty/util/internal/logging/InternalLogger;

    .line 67
    sget-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

    .line 68
    sget-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_JAVAX_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

    .line 70
    new-instance v1, Ljavax/net/ssl/SSLException;

    const-string v2, "engine closed"

    invoke-direct {v1, v2}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->ENGINE_CLOSED:Ljavax/net/ssl/SSLException;

    .line 71
    new-instance v1, Ljavax/net/ssl/SSLException;

    const-string v2, "renegotiation unsupported"

    invoke-direct {v1, v2}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->RENEGOTIATION_UNSUPPORTED:Ljavax/net/ssl/SSLException;

    .line 72
    new-instance v1, Ljavax/net/ssl/SSLException;

    const-string v2, "encrypted packet oversized"

    invoke-direct {v1, v2}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    sput-object v1, Lio/netty/handler/ssl/OpenSslEngine;->ENCRYPTED_PACKET_OVERSIZED:Ljavax/net/ssl/SSLException;

    .line 74
    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine;->ENGINE_CLOSED:Ljavax/net/ssl/SSLException;

    sget-object v2, Lio/netty/util/internal/EmptyArrays;->EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/SSLException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 75
    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine;->RENEGOTIATION_UNSUPPORTED:Ljavax/net/ssl/SSLException;

    sget-object v2, Lio/netty/util/internal/EmptyArrays;->EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/SSLException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 76
    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine;->ENCRYPTED_PACKET_OVERSIZED:Ljavax/net/ssl/SSLException;

    sget-object v2, Lio/netty/util/internal/EmptyArrays;->EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/SSLException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    const-string v1, "destroyed"

    .line 78
    invoke-static {v0, v1}, Lio/netty/util/internal/PlatformDependent;->newAtomicIntegerFieldUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v2

    if-nez v2, :cond_0

    .line 81
    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v2

    .line 83
    :cond_0
    sput-object v2, Lio/netty/handler/ssl/OpenSslEngine;->DESTROYED_UPDATER:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const-string v3, "SSLv2Hello"

    const-string v4, "SSLv2"

    const-string v5, "SSLv3"

    const-string v6, "TLSv1"

    const-string v7, "TLSv1.1"

    const-string v8, "TLSv1.2"

    .line 98
    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->SUPPORTED_PROTOCOLS:[Ljava/lang/String;

    .line 106
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine;->SUPPORTED_PROTOCOLS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->SUPPORTED_PROTOCOLS_SET:Ljava/util/Set;

    .line 117
    sget-object v0, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->nioBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    sput-wide v0, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_ADDR:J

    .line 119
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->OK:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_UNWRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_UNWRAP_OK:Ljavax/net/ssl/SSLEngineResult;

    .line 120
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->CLOSED:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_UNWRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    invoke-direct {v0, v1, v2, v3, v3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_UNWRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;

    .line 121
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->OK:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_WRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    invoke-direct {v0, v1, v2, v3, v3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_WRAP_OK:Ljavax/net/ssl/SSLEngineResult;

    .line 122
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->CLOSED:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_WRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    invoke-direct {v0, v1, v2, v3, v3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_WRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;

    .line 123
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->CLOSED:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    invoke-direct {v0, v1, v2, v3, v3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine;->CLOSED_NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult;

    return-void
.end method

.method public constructor <init>(JLio/netty/buffer/ByteBufAllocator;Ljava/lang/String;)V
    .locals 10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 188
    sget-object v6, Lio/netty/handler/ssl/OpenSslContext;->NONE_PROTOCOL_NEGOTIATOR:Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;

    sget-object v7, Lio/netty/handler/ssl/OpenSslEngineMap;->EMPTY:Lio/netty/handler/ssl/OpenSslEngineMap;

    sget-object v9, Lio/netty/handler/ssl/ClientAuth;->NONE:Lio/netty/handler/ssl/ClientAuth;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v9}, Lio/netty/handler/ssl/OpenSslEngine;-><init>(JLio/netty/buffer/ByteBufAllocator;ZLio/netty/handler/ssl/OpenSslSessionContext;Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;Lio/netty/handler/ssl/OpenSslEngineMap;ZLio/netty/handler/ssl/ClientAuth;)V

    return-void
.end method

.method constructor <init>(JLio/netty/buffer/ByteBufAllocator;ZLio/netty/handler/ssl/OpenSslSessionContext;Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;Lio/netty/handler/ssl/OpenSslEngineMap;ZLio/netty/handler/ssl/ClientAuth;)V
    .locals 13

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v12, p9

    .line 197
    invoke-direct/range {v0 .. v12}, Lio/netty/handler/ssl/OpenSslEngine;-><init>(JLio/netty/buffer/ByteBufAllocator;ZLio/netty/handler/ssl/OpenSslSessionContext;Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;Lio/netty/handler/ssl/OpenSslEngineMap;ZLjava/lang/String;I[Ljava/security/cert/Certificate;Lio/netty/handler/ssl/ClientAuth;)V

    return-void
.end method

.method constructor <init>(JLio/netty/buffer/ByteBufAllocator;ZLio/netty/handler/ssl/OpenSslSessionContext;Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;Lio/netty/handler/ssl/OpenSslEngineMap;ZLjava/lang/String;I[Ljava/security/cert/Certificate;Lio/netty/handler/ssl/ClientAuth;)V
    .locals 1

    .line 207
    invoke-direct {p0, p9, p10}, Ljavax/net/ssl/SSLEngine;-><init>(Ljava/lang/String;I)V

    .line 149
    sget-object p9, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    iput-object p9, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 154
    sget-object p9, Lio/netty/handler/ssl/ClientAuth;->NONE:Lio/netty/handler/ssl/ClientAuth;

    iput-object p9, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    const/4 p9, 0x1

    new-array p10, p9, [Ljava/nio/ByteBuffer;

    .line 172
    iput-object p10, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer:[Ljava/nio/ByteBuffer;

    new-array p9, p9, [Ljava/nio/ByteBuffer;

    .line 173
    iput-object p9, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleDstBuffer:[Ljava/nio/ByteBuffer;

    .line 208
    invoke-static {}, Lio/netty/handler/ssl/OpenSsl;->ensureAvailability()V

    const-wide/16 p9, 0x0

    cmp-long v0, p1, p9

    if-eqz v0, :cond_1

    const-string p9, "alloc"

    .line 213
    invoke-static {p3, p9}, Lio/netty/util/internal/ObjectUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/netty/buffer/ByteBufAllocator;

    iput-object p3, p0, Lio/netty/handler/ssl/OpenSslEngine;->alloc:Lio/netty/buffer/ByteBufAllocator;

    const-string p3, "apn"

    .line 214
    invoke-static {p6, p3}, Lio/netty/util/internal/ObjectUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;

    iput-object p3, p0, Lio/netty/handler/ssl/OpenSslEngine;->apn:Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;

    if-eqz p4, :cond_0

    .line 215
    sget-object p3, Lio/netty/handler/ssl/ClientAuth;->NONE:Lio/netty/handler/ssl/ClientAuth;

    goto :goto_0

    :cond_0
    const-string p3, "clientAuth"

    invoke-static {p12, p3}, Lio/netty/util/internal/ObjectUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/netty/handler/ssl/ClientAuth;

    :goto_0
    iput-object p3, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    xor-int/lit8 p3, p4, 0x1

    .line 216
    invoke-static {p1, p2, p3}, Lorg/apache/tomcat/jni/SSL;->newSSL(JZ)J

    move-result-wide p1

    iput-wide p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    .line 217
    new-instance p1, Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

    invoke-direct {p1, p0, p5}, Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;-><init>(Lio/netty/handler/ssl/OpenSslEngine;Lio/netty/handler/ssl/OpenSslSessionContext;)V

    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->session:Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

    .line 218
    iget-wide p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {p1, p2}, Lorg/apache/tomcat/jni/SSL;->makeNetworkBIO(J)J

    move-result-wide p1

    iput-wide p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    .line 219
    iput-boolean p4, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    .line 220
    iput-object p7, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineMap:Lio/netty/handler/ssl/OpenSslEngineMap;

    .line 221
    iput-boolean p8, p0, Lio/netty/handler/ssl/OpenSslEngine;->rejectRemoteInitiatedRenegation:Z

    .line 222
    iput-object p11, p0, Lio/netty/handler/ssl/OpenSslEngine;->localCerts:[Ljava/security/cert/Certificate;

    return-void

    .line 210
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "sslCtx"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lio/netty/handler/ssl/OpenSslEngine;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lio/netty/handler/ssl/OpenSslEngine;)J
    .locals 2

    .line 63
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    return-wide v0
.end method

.method static synthetic access$200(Lio/netty/handler/ssl/OpenSslEngine;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->toJavaCipherSuite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$302(Lio/netty/handler/ssl/OpenSslEngine;Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;)Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
    .locals 0

    .line 63
    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    return-object p1
.end method

.method static synthetic access$400(Lio/netty/handler/ssl/OpenSslEngine;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    return p0
.end method

.method static synthetic access$500()[Ljava/security/cert/Certificate;
    .locals 1

    .line 63
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

    return-object v0
.end method

.method static synthetic access$600()[Ljavax/security/cert/X509Certificate;
    .locals 1

    .line 63
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

    return-object v0
.end method

.method static synthetic access$700(Lio/netty/handler/ssl/OpenSslEngine;)Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;
    .locals 0

    .line 63
    iget-object p0, p0, Lio/netty/handler/ssl/OpenSslEngine;->apn:Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;

    return-object p0
.end method

.method static synthetic access$800(Lio/netty/handler/ssl/OpenSslEngine;)[Ljava/security/cert/Certificate;
    .locals 0

    .line 63
    iget-object p0, p0, Lio/netty/handler/ssl/OpenSslEngine;->localCerts:[Ljava/security/cert/Certificate;

    return-object p0
.end method

.method private checkEngineClosed()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 1146
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1147
    :cond_0
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->ENGINE_CLOSED:Ljavax/net/ssl/SSLException;

    throw v0
.end method

.method private checkPendingHandshakeException()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLHandshakeException;
        }
    .end annotation

    .line 544
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeException:Ljavax/net/ssl/SSLHandshakeException;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 546
    iput-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeException:Ljavax/net/ssl/SSLHandshakeException;

    .line 547
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 548
    throw v0
.end method

.method private closeAll()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 773
    iput-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->receivedShutdown:Z

    .line 774
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->closeOutbound()V

    .line 775
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->closeInbound()V

    return-void
.end method

.method private getEngineStatus()Ljavax/net/ssl/SSLEngineResult$Status;
    .locals 1

    .line 1192
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/net/ssl/SSLEngineResult$Status;->CLOSED:Ljavax/net/ssl/SSLEngineResult$Status;

    goto :goto_0

    :cond_0
    sget-object v0, Ljavax/net/ssl/SSLEngineResult$Status;->OK:Ljavax/net/ssl/SSLEngineResult$Status;

    :goto_0
    return-object v0
.end method

.method private getHandshakeStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    .locals 1

    .line 1216
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->needPendingStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1217
    invoke-static {p1}, Lio/netty/handler/ssl/OpenSslEngine;->pendingStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p1

    return-object p1

    .line 1219
    :cond_0
    sget-object p1, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    return-object p1
.end method

.method private handshake()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 1157
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-ne v0, v1, :cond_0

    .line 1158
    sget-object v0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    return-object v0

    .line 1160
    :cond_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->checkEngineClosed()V

    .line 1161
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->doHandshake(J)I

    move-result v0

    if-gtz v0, :cond_2

    .line 1163
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->checkPendingHandshakeException()V

    .line 1165
    iget-wide v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v1, v2, v0}, Lorg/apache/tomcat/jni/SSL;->getError(JI)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const-string v0, "SSL_do_handshake"

    .line 1173
    invoke-direct {p0, v0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;)V

    goto :goto_0

    .line 1170
    :cond_1
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->pendingWrittenBytesInBIO(J)I

    move-result v0

    invoke-static {v0}, Lio/netty/handler/ssl/OpenSslEngine;->pendingStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object v0

    return-object v0

    .line 1178
    :cond_2
    :goto_0
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->session:Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

    invoke-virtual {v0}, Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;->handshakeFinished()V

    .line 1180
    sget-object v0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    return-object v0
.end method

.method private isDestroyed()Z
    .locals 1

    .line 1358
    iget v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->destroyed:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private mayFinishHandshake(Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 1197
    sget-object v0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v0, v1, :cond_0

    .line 1200
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->handshake()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static memoryAddress(Lio/netty/buffer/ByteBuf;)J
    .locals 2

    .line 1184
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->hasMemoryAddress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1185
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->memoryAddress()J

    move-result-wide v0

    return-wide v0

    .line 1187
    :cond_0
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->nioBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    return-wide v0
.end method

.method private needPendingStatus()Z
    .locals 2

    .line 1223
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v0, v1, :cond_1

    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private newResult(IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 767
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->getEngineStatus()Ljavax/net/ssl/SSLEngineResult$Status;

    move-result-object v1

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-eq p3, v2, :cond_0

    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->getHandshakeStatus()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p3

    :cond_0
    invoke-direct {p0, p3}, Lio/netty/handler/ssl/OpenSslEngine;->mayFinishHandshake(Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p3

    invoke-direct {v0, v1, p3, p1, p2}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    return-object v0
.end method

.method private pendingAppData()I
    .locals 2

    .line 762
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->pendingReadableBytesInSSL(J)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static pendingStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    .locals 0

    if-lez p0, :cond_0

    .line 1153
    sget-object p0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_WRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    goto :goto_0

    :cond_0
    sget-object p0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_UNWRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    :goto_0
    return-object p0
.end method

.method private readEncryptedData(Ljava/nio/ByteBuffer;I)I
    .locals 5

    .line 377
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, p2, :cond_0

    .line 378
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 379
    invoke-static {p1}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 380
    iget-wide v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v3, v4, v1, v2, p2}, Lorg/apache/tomcat/jni/SSL;->readFromBIO(JJI)I

    move-result p2

    if-lez p2, :cond_2

    add-int/2addr v0, p2

    .line 382
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return p2

    .line 386
    :cond_0
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->alloc:Lio/netty/buffer/ByteBufAllocator;

    invoke-interface {v0, p2}, Lio/netty/buffer/ByteBufAllocator;->directBuffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 388
    :try_start_0
    invoke-static {v0}, Lio/netty/handler/ssl/OpenSslEngine;->memoryAddress(Lio/netty/buffer/ByteBuf;)J

    move-result-wide v1

    .line 390
    iget-wide v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v3, v4, v1, v2, p2}, Lorg/apache/tomcat/jni/SSL;->readFromBIO(JJI)I

    move-result p2

    if-lez p2, :cond_1

    .line 392
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    .line 393
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, p2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 v2, 0x0

    .line 394
    invoke-virtual {v0, v2, p1}, Lio/netty/buffer/ByteBuf;->getBytes(ILjava/nio/ByteBuffer;)Lio/netty/buffer/ByteBuf;

    .line 395
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 399
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return p2

    :cond_1
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    :cond_2
    return p2

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    throw p1
.end method

.method private readPendingBytesFromBIO(Ljava/nio/ByteBuffer;IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 409
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->pendingWrittenBytesInBIO(J)I

    move-result v0

    if-lez v0, :cond_5

    .line 413
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-ge v1, v0, :cond_1

    .line 415
    new-instance p1, Ljavax/net/ssl/SSLEngineResult;

    sget-object v1, Ljavax/net/ssl/SSLEngineResult$Status;->BUFFER_OVERFLOW:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-eq p4, v2, :cond_0

    invoke-direct {p0, v0}, Lio/netty/handler/ssl/OpenSslEngine;->getHandshakeStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p4

    :cond_0
    invoke-direct {p0, p4}, Lio/netty/handler/ssl/OpenSslEngine;->mayFinishHandshake(Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p4

    invoke-direct {p1, v1, p4, p2, p3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    return-object p1

    .line 421
    :cond_1
    invoke-direct {p0, p1, v0}, Lio/netty/handler/ssl/OpenSslEngine;->readEncryptedData(Ljava/nio/ByteBuffer;I)I

    move-result p1

    if-gtz p1, :cond_2

    .line 426
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->clearError()V

    goto :goto_0

    :cond_2
    add-int/2addr p3, p1

    sub-int/2addr v0, p1

    .line 434
    :goto_0
    iget-boolean p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z

    if-eqz p1, :cond_3

    .line 435
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 438
    :cond_3
    new-instance p1, Ljavax/net/ssl/SSLEngineResult;

    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->getEngineStatus()Ljavax/net/ssl/SSLEngineResult$Status;

    move-result-object v1

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-eq p4, v2, :cond_4

    invoke-direct {p0, v0}, Lio/netty/handler/ssl/OpenSslEngine;->getHandshakeStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p4

    :cond_4
    invoke-direct {p0, p4}, Lio/netty/handler/ssl/OpenSslEngine;->mayFinishHandshake(Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p4

    invoke-direct {p1, v1, p4, p2, p3}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V

    return-object p1

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method private readPlaintextData(Ljava/nio/ByteBuffer;)I
    .locals 8

    .line 341
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 342
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 343
    invoke-static {p1}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 344
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    sub-int/2addr v3, v0

    .line 345
    iget-wide v4, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v4, v5, v1, v2, v3}, Lorg/apache/tomcat/jni/SSL;->readFromSSL(JJI)I

    move-result v1

    if-lez v1, :cond_2

    add-int/2addr v0, v1

    .line 347
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    .line 350
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 351
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    const/16 v2, 0x4919

    sub-int v3, v1, v0

    .line 352
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 353
    iget-object v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->alloc:Lio/netty/buffer/ByteBufAllocator;

    invoke-interface {v3, v2}, Lio/netty/buffer/ByteBufAllocator;->directBuffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v3

    .line 355
    :try_start_0
    invoke-static {v3}, Lio/netty/handler/ssl/OpenSslEngine;->memoryAddress(Lio/netty/buffer/ByteBuf;)J

    move-result-wide v4

    .line 357
    iget-wide v6, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v6, v7, v4, v5, v2}, Lorg/apache/tomcat/jni/SSL;->readFromSSL(JJI)I

    move-result v2

    if-lez v2, :cond_1

    add-int/2addr v0, v2

    .line 359
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 v0, 0x0

    .line 360
    invoke-virtual {v3, v0, p1}, Lio/netty/buffer/ByteBuf;->getBytes(ILjava/nio/ByteBuffer;)Lio/netty/buffer/ByteBuf;

    .line 361
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    :cond_1
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->release()Z

    move v1, v2

    :cond_2
    :goto_0
    return v1

    :catchall_0
    move-exception p1

    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->release()Z

    throw p1
.end method

.method private rejectRemoteInitiatedRenegation()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLHandshakeException;
        }
    .end annotation

    .line 779
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->rejectRemoteInitiatedRenegation:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->getHandshakeCount(J)I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 782
    :cond_0
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 783
    new-instance v0, Ljavax/net/ssl/SSLHandshakeException;

    const-string v1, "remote-initiated renegotation not allowed"

    invoke-direct {v0, v1}, Ljavax/net/ssl/SSLHandshakeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private resetSingleDstBuffer()V
    .locals 3

    .line 806
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleDstBuffer:[Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    return-void
.end method

.method private resetSingleSrcBuffer()V
    .locals 3

    .line 797
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer:[Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    return-void
.end method

.method private setClientAuth(Lio/netty/handler/ssl/ClientAuth;)V
    .locals 5

    .line 1293
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 1296
    :cond_0
    monitor-enter p0

    .line 1297
    :try_start_0
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    if-ne v0, p1, :cond_1

    .line 1299
    monitor-exit p0

    return-void

    .line 1301
    :cond_1
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$1;->$SwitchMap$io$netty$handler$ssl$ClientAuth:[I

    invoke-virtual {p1}, Lio/netty/handler/ssl/ClientAuth;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/16 v2, 0xa

    if-eq v0, v1, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    goto :goto_0

    .line 1309
    :cond_2
    iget-wide v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v3, v4, v1, v2}, Lorg/apache/tomcat/jni/SSL;->setVerify(JII)V

    goto :goto_0

    .line 1306
    :cond_3
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1, v3, v2}, Lorg/apache/tomcat/jni/SSL;->setVerify(JII)V

    goto :goto_0

    .line 1303
    :cond_4
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lorg/apache/tomcat/jni/SSL;->setVerify(JII)V

    .line 1312
    :goto_0
    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    .line 1313
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private shutdownWithError(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 556
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->getLastError()Ljava/lang/String;

    move-result-object v0

    .line 557
    invoke-direct {p0, p1, v0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private shutdownWithError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 561
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->logger:Lio/netty/util/internal/logging/InternalLogger;

    invoke-interface {v0}, Lio/netty/util/internal/logging/InternalLogger;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 562
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->logger:Lio/netty/util/internal/logging/InternalLogger;

    const-string v1, "{} failed: OpenSSL error: {}"

    invoke-interface {v0, v1, p1, p2}, Lio/netty/util/internal/logging/InternalLogger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 566
    :cond_0
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 567
    iget-object p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-ne p1, v0, :cond_1

    .line 568
    new-instance p1, Ljavax/net/ssl/SSLException;

    invoke-direct {p1, p2}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 570
    :cond_1
    new-instance p1, Ljavax/net/ssl/SSLHandshakeException;

    invoke-direct {p1, p2}, Ljavax/net/ssl/SSLHandshakeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private singleDstBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;
    .locals 2

    .line 801
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleDstBuffer:[Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    return-object v0
.end method

.method private singleSrcBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;
    .locals 2

    .line 792
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer:[Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    return-object v0
.end method

.method private toJavaCipherSuite(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1235
    :cond_0
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->getVersion(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/netty/handler/ssl/OpenSslEngine;->toJavaCipherSuitePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1236
    invoke-static {p1, v0}, Lio/netty/handler/ssl/CipherSuiteConverter;->toJava(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static toJavaCipherSuitePrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1244
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1247
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    :cond_1
    :goto_0
    const/16 p0, 0x53

    if-eq v0, p0, :cond_3

    const/16 p0, 0x54

    if-eq v0, p0, :cond_2

    const-string p0, "UNKNOWN"

    return-object p0

    :cond_2
    const-string p0, "TLS"

    return-object p0

    :cond_3
    const-string p0, "SSL"

    return-object p0
.end method

.method private writeEncryptedData(Ljava/nio/ByteBuffer;)I
    .locals 7

    .line 306
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 307
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 309
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 310
    invoke-static {p1}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    int-to-long v4, v0

    add-long/2addr v2, v4

    .line 311
    iget-wide v4, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v4, v5, v2, v3, v1}, Lorg/apache/tomcat/jni/SSL;->writeToBIO(JJI)I

    move-result v1

    if-ltz v1, :cond_2

    add-int/2addr v0, v1

    .line 313
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_1

    .line 316
    :cond_0
    iget-object v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->alloc:Lio/netty/buffer/ByteBufAllocator;

    invoke-interface {v2, v1}, Lio/netty/buffer/ByteBufAllocator;->directBuffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v2

    .line 318
    :try_start_0
    invoke-static {v2}, Lio/netty/handler/ssl/OpenSslEngine;->memoryAddress(Lio/netty/buffer/ByteBuf;)J

    move-result-wide v3

    const/4 v5, 0x0

    .line 320
    invoke-virtual {v2, v5, p1}, Lio/netty/buffer/ByteBuf;->setBytes(ILjava/nio/ByteBuffer;)Lio/netty/buffer/ByteBuf;

    .line 322
    iget-wide v5, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v5, v6, v3, v4, v1}, Lorg/apache/tomcat/jni/SSL;->writeToBIO(JJI)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/2addr v0, v1

    .line 324
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    .line 326
    :cond_1
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 329
    :goto_0
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z

    :cond_2
    :goto_1
    return v1

    :catchall_0
    move-exception p1

    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z

    throw p1
.end method

.method private writePlaintextData(Ljava/nio/ByteBuffer;)I
    .locals 8

    .line 268
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 269
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    sub-int v2, v1, v0

    const/16 v3, 0x4000

    .line 270
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 273
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 274
    invoke-static {p1}, Lorg/apache/tomcat/jni/Buffer;->address(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    int-to-long v5, v0

    add-long/2addr v3, v5

    .line 275
    iget-wide v5, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v5, v6, v3, v4, v2}, Lorg/apache/tomcat/jni/SSL;->writeToSSL(JJI)I

    move-result v1

    if-lez v1, :cond_2

    add-int/2addr v0, v1

    .line 277
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_1

    .line 280
    :cond_0
    iget-object v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->alloc:Lio/netty/buffer/ByteBufAllocator;

    invoke-interface {v3, v2}, Lio/netty/buffer/ByteBufAllocator;->directBuffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v3

    .line 282
    :try_start_0
    invoke-static {v3}, Lio/netty/handler/ssl/OpenSslEngine;->memoryAddress(Lio/netty/buffer/ByteBuf;)J

    move-result-wide v4

    add-int v6, v0, v2

    .line 284
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 v6, 0x0

    .line 286
    invoke-virtual {v3, v6, p1}, Lio/netty/buffer/ByteBuf;->setBytes(ILjava/nio/ByteBuffer;)Lio/netty/buffer/ByteBuf;

    .line 287
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 289
    iget-wide v6, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v6, v7, v4, v5, v2}, Lorg/apache/tomcat/jni/SSL;->writeToSSL(JJI)I

    move-result v1

    if-lez v1, :cond_1

    add-int/2addr v0, v1

    .line 291
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    .line 293
    :cond_1
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    :goto_0
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->release()Z

    :cond_2
    :goto_1
    return v1

    :catchall_0
    move-exception p1

    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->release()Z

    throw p1
.end method


# virtual methods
.method public declared-synchronized beginHandshake()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 1096
    :try_start_0
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$1;->$SwitchMap$io$netty$handler$ssl$OpenSslEngine$HandshakeState:[I

    iget-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    invoke-virtual {v1}, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_6

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 1141
    :cond_0
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    .line 1113
    :cond_1
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    if-nez v0, :cond_4

    .line 1130
    iget-wide v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v2, v3}, Lorg/apache/tomcat/jni/SSL;->renegotiate(J)I

    move-result v0

    if-ne v0, v1, :cond_2

    iget-wide v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v2, v3}, Lorg/apache/tomcat/jni/SSL;->doHandshake(J)I

    move-result v0

    if-eq v0, v1, :cond_3

    :cond_2
    const-string v0, "renegotiation failed"

    .line 1131
    invoke-direct {p0, v0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;)V

    .line 1134
    :cond_3
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/16 v2, 0x2000

    invoke-static {v0, v1, v2}, Lorg/apache/tomcat/jni/SSL;->setState(JI)V

    .line 1137
    :goto_0
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    iput-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 1138
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->handshake()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    goto :goto_1

    .line 1115
    :cond_4
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->RENEGOTIATION_UNSUPPORTED:Ljavax/net/ssl/SSLException;

    throw v0

    .line 1098
    :cond_5
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->checkEngineClosed()V

    .line 1106
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    iput-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1143
    :cond_6
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized closeInbound()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 857
    :try_start_0
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isInboundDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 858
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 861
    :try_start_1
    iput-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isInboundDone:Z

    .line 862
    iput-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    .line 864
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 866
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v0, v1, :cond_2

    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->receivedShutdown:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 867
    :cond_1
    new-instance v0, Ljavax/net/ssl/SSLException;

    const-string v1, "Inbound closed before receiving peer\'s close_notify: possible truncation attack?"

    invoke-direct {v0, v1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 870
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized closeOutbound()V
    .locals 3

    monitor-enter p0

    .line 879
    :try_start_0
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 880
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 883
    :try_start_1
    iput-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z

    .line 884
    iput-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    .line 886
    iget-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v2, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v1, v2, :cond_2

    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_2

    .line 887
    iget-wide v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v1, v2}, Lorg/apache/tomcat/jni/SSL;->getShutdown(J)I

    move-result v1

    and-int/2addr v1, v0

    if-eq v1, v0, :cond_3

    .line 889
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->shutdownSSL(J)I

    move-result v0

    if-gez v0, :cond_3

    .line 891
    iget-wide v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v1, v2, v0}, Lorg/apache/tomcat/jni/SSL;->getError(JI)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 911
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->clearError()V

    goto :goto_0

    .line 904
    :pswitch_0
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->logger:Lio/netty/util/internal/logging/InternalLogger;

    invoke-interface {v0}, Lio/netty/util/internal/logging/InternalLogger;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 905
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->logger:Lio/netty/util/internal/logging/InternalLogger;

    const-string v1, "SSL_shutdown failed: OpenSSL error: {}"

    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->getLastError()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lio/netty/util/internal/logging/InternalLogger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 908
    :cond_1
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    goto :goto_0

    .line 918
    :cond_2
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 920
    :cond_3
    :goto_0
    :pswitch_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1352
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1354
    invoke-virtual {p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    return-void
.end method

.method public getDelegatedTask()Ljava/lang/Runnable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getEnableSessionCreation()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getEnabledCipherSuites()[Ljava/lang/String;
    .locals 3

    .line 936
    monitor-enter p0

    .line 937
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    .line 938
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->getCiphers(J)[Ljava/lang/String;

    move-result-object v0

    .line 942
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 944
    sget-object v0, Lio/netty/util/internal/EmptyArrays;->EMPTY_STRINGS:[Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 946
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 947
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lio/netty/handler/ssl/OpenSslEngine;->toJavaCipherSuite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 949
    aput-object v2, v0, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0

    .line 940
    :cond_3
    :try_start_1
    sget-object v0, Lio/netty/util/internal/EmptyArrays;->EMPTY_STRINGS:[Ljava/lang/String;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 942
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getEnabledProtocols()[Ljava/lang/String;
    .locals 3

    .line 1006
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "SSLv2Hello"

    .line 1008
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1011
    monitor-enter p0

    .line 1012
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_5

    .line 1013
    iget-wide v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v1, v2}, Lorg/apache/tomcat/jni/SSL;->getOptions(J)I

    move-result v1

    .line 1017
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/high16 v2, 0x4000000

    and-int/2addr v2, v1

    if-nez v2, :cond_0

    const-string v2, "TLSv1"

    .line 1019
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/high16 v2, 0x10000000

    and-int/2addr v2, v1

    if-nez v2, :cond_1

    const-string v2, "TLSv1.1"

    .line 1022
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const/high16 v2, 0x8000000

    and-int/2addr v2, v1

    if-nez v2, :cond_2

    const-string v2, "TLSv1.2"

    .line 1025
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const/high16 v2, 0x1000000

    and-int/2addr v2, v1

    if-nez v2, :cond_3

    const-string v2, "SSLv2"

    .line 1028
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const/high16 v2, 0x2000000

    and-int/2addr v1, v2

    if-nez v1, :cond_4

    const-string v1, "SSLv3"

    .line 1031
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1033
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0

    :cond_5
    const/4 v1, 0x1

    :try_start_1
    new-array v1, v1, [Ljava/lang/String;

    .line 1015
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1017
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getHandshakeSession()Ljavax/net/ssl/SSLSession;
    .locals 2

    .line 227
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v0, v1, :cond_0

    .line 229
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->session:Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public declared-synchronized getHandshakeStatus()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    .locals 2

    monitor-enter p0

    .line 1208
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->needPendingStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1209
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->pendingWrittenBytesInBIO(J)I

    move-result v0

    invoke-static {v0}, Lio/netty/handler/ssl/OpenSslEngine;->pendingStatus(I)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1211
    :cond_0
    :try_start_1
    sget-object v0, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getNeedClientAuth()Z
    .locals 2

    .line 1279
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    sget-object v1, Lio/netty/handler/ssl/ClientAuth;->REQUIRE:Lio/netty/handler/ssl/ClientAuth;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSSLParameters()Ljavax/net/ssl/SSLParameters;
    .locals 3

    .line 1330
    invoke-super {p0}, Ljavax/net/ssl/SSLEngine;->getSSLParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object v0

    .line 1332
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->javaVersion()I

    move-result v1

    const/4 v2, 0x7

    if-lt v1, v2, :cond_0

    .line 1333
    iget-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->endPointIdentificationAlgorithm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljavax/net/ssl/SSLParameters;->setEndpointIdentificationAlgorithm(Ljava/lang/String;)V

    .line 1334
    iget-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->algorithmConstraints:Ljava/lang/Object;

    invoke-static {v0, v1}, Lio/netty/handler/ssl/SslParametersUtils;->setAlgorithmConstraints(Ljavax/net/ssl/SSLParameters;Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method

.method public getSession()Ljavax/net/ssl/SSLSession;
    .locals 1

    .line 1091
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->session:Lio/netty/handler/ssl/OpenSslEngine$OpenSslSession;

    return-object v0
.end method

.method public getSupportedCipherSuites()[Ljava/lang/String;
    .locals 2

    .line 929
    invoke-static {}, Lio/netty/handler/ssl/OpenSsl;->availableCipherSuites()Ljava/util/Set;

    move-result-object v0

    .line 930
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getSupportedProtocols()[Ljava/lang/String;
    .locals 1

    .line 1001
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->SUPPORTED_PROTOCOLS:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getUseClientMode()Z
    .locals 1

    .line 1269
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    return v0
.end method

.method public getWantClientAuth()Z
    .locals 2

    .line 1289
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientAuth:Lio/netty/handler/ssl/ClientAuth;

    sget-object v1, Lio/netty/handler/ssl/ClientAuth;->OPTIONAL:Lio/netty/handler/ssl/ClientAuth;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public declared-synchronized isInboundDone()Z
    .locals 1

    monitor-enter p0

    .line 874
    :try_start_0
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isInboundDone:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isOutboundDone()Z
    .locals 1

    monitor-enter p0

    .line 924
    :try_start_0
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setEnableSessionCreation(Z)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 1319
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setEnabledCipherSuites([Ljava/lang/String;)V
    .locals 6

    const-string v0, "cipherSuites"

    .line 958
    invoke-static {p1, v0}, Lio/netty/util/internal/ObjectUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 960
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 961
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    if-nez v3, :cond_0

    goto :goto_1

    .line 966
    :cond_0
    invoke-static {v3}, Lio/netty/handler/ssl/CipherSuiteConverter;->toOpenSsl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    move-object v4, v3

    .line 971
    :cond_1
    invoke-static {v4}, Lio/netty/handler/ssl/OpenSsl;->isCipherSuiteAvailable(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 975
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3a

    .line 976
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 972
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unsupported cipher suite: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 979
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-eqz p1, :cond_5

    .line 982
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 984
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 986
    monitor-enter p0

    .line 987
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    .line 989
    :try_start_1
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setCipherSuites(JLjava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 996
    :try_start_2
    monitor-exit p0

    return-void

    :catch_0
    move-exception v0

    .line 991
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "failed to enable cipher suites: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 994
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed to enable cipher suites: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p1

    .line 996
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 980
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "empty cipher suites"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setEnabledProtocols([Ljava/lang/String;)V
    .locals 10

    if-eqz p1, :cond_d

    .line 1047
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    aget-object v7, p1, v1

    .line 1048
    sget-object v8, Lio/netty/handler/ssl/OpenSslEngine;->SUPPORTED_PROTOCOLS_SET:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    const-string v8, "SSLv2"

    .line 1051
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const-string v8, "SSLv3"

    .line 1053
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const-string v8, "TLSv1"

    .line 1055
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const-string v8, "TLSv1.1"

    .line 1057
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const-string v8, "TLSv1.2"

    .line 1059
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v6, 0x1

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1049
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Protocol "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not supported."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1063
    :cond_6
    monitor-enter p0

    .line 1064
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_c

    .line 1066
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/16 p1, 0xfff

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    if-nez v2, :cond_7

    .line 1069
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/high16 p1, 0x1000000

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    :cond_7
    if-nez v3, :cond_8

    .line 1072
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/high16 p1, 0x2000000

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    :cond_8
    if-nez v4, :cond_9

    .line 1075
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/high16 p1, 0x4000000

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    :cond_9
    if-nez v5, :cond_a

    .line 1078
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/high16 p1, 0x10000000

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    :cond_a
    if-nez v6, :cond_b

    .line 1081
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    const/high16 p1, 0x8000000

    invoke-static {v0, v1, p1}, Lorg/apache/tomcat/jni/SSL;->setOptions(JI)V

    .line 1086
    :cond_b
    monitor-exit p0

    return-void

    .line 1084
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed to enable protocols: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p1

    .line 1086
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 1040
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setNeedClientAuth(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1274
    sget-object p1, Lio/netty/handler/ssl/ClientAuth;->REQUIRE:Lio/netty/handler/ssl/ClientAuth;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/netty/handler/ssl/ClientAuth;->NONE:Lio/netty/handler/ssl/ClientAuth;

    :goto_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->setClientAuth(Lio/netty/handler/ssl/ClientAuth;)V

    return-void
.end method

.method public setSSLParameters(Ljavax/net/ssl/SSLParameters;)V
    .locals 2

    .line 1341
    invoke-super {p0, p1}, Ljavax/net/ssl/SSLEngine;->setSSLParameters(Ljavax/net/ssl/SSLParameters;)V

    .line 1343
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->javaVersion()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    .line 1344
    invoke-virtual {p1}, Ljavax/net/ssl/SSLParameters;->getEndpointIdentificationAlgorithm()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->endPointIdentificationAlgorithm:Ljava/lang/String;

    .line 1345
    invoke-virtual {p1}, Ljavax/net/ssl/SSLParameters;->getAlgorithmConstraints()Ljava/security/AlgorithmConstraints;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslEngine;->algorithmConstraints:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setUseClientMode(Z)V
    .locals 1

    .line 1262
    iget-boolean v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->clientMode:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 1263
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setWantClientAuth(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1284
    sget-object p1, Lio/netty/handler/ssl/ClientAuth;->OPTIONAL:Lio/netty/handler/ssl/ClientAuth;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/netty/handler/ssl/ClientAuth;->NONE:Lio/netty/handler/ssl/ClientAuth;

    :goto_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->setClientAuth(Lio/netty/handler/ssl/ClientAuth;)V

    return-void
.end method

.method public declared-synchronized shutdown()V
    .locals 5

    monitor-enter p0

    .line 248
    :try_start_0
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->DESTROYED_UPDATER:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineMap:Lio/netty/handler/ssl/OpenSslEngineMap;

    iget-wide v3, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-interface {v0, v3, v4}, Lio/netty/handler/ssl/OpenSslEngineMap;->remove(J)Lio/netty/handler/ssl/OpenSslEngine;

    .line 250
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->freeSSL(J)V

    .line 251
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    invoke-static {v0, v1}, Lorg/apache/tomcat/jni/SSL;->freeBIO(J)V

    const-wide/16 v0, 0x0

    .line 252
    iput-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->networkBIO:J

    iput-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    .line 255
    iput-boolean v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    iput-boolean v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z

    iput-boolean v2, p0, Lio/netty/handler/ssl/OpenSslEngine;->isInboundDone:Z

    .line 259
    :cond_0
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->clearError()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized sslPointer()J
    .locals 2

    monitor-enter p0

    .line 241
    :try_start_0
    iget-wide v0, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized unwrap(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 831
    :try_start_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p2}, Lio/netty/handler/ssl/OpenSslEngine;->singleDstBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/ssl/OpenSslEngine;->unwrap([Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 833
    :try_start_1
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V

    .line 834
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleDstBuffer()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 833
    :try_start_2
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V

    .line 834
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleDstBuffer()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unwrap(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 841
    :try_start_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/ssl/OpenSslEngine;->unwrap([Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 843
    :try_start_1
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unwrap(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 813
    :try_start_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v0 .. v6}, Lio/netty/handler/ssl/OpenSslEngine;->unwrap([Ljava/nio/ByteBuffer;II[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 815
    :try_start_1
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unwrap([Ljava/nio/ByteBuffer;II[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    monitor-enter p0

    .line 578
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 579
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->CLOSED_NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_0
    if-eqz v0, :cond_1b

    .line 586
    :try_start_1
    array-length v7, v0

    if-ge v2, v7, :cond_1a

    add-int v7, v2, v3

    array-length v8, v0

    if-gt v7, v8, :cond_1a

    if-eqz v4, :cond_19

    .line 595
    array-length v3, v4

    if-ge v5, v3, :cond_18

    add-int v3, v5, v6

    array-length v8, v4

    if-gt v3, v8, :cond_18

    move v6, v5

    const-wide/16 v10, 0x0

    :goto_0
    if-ge v6, v3, :cond_3

    .line 603
    aget-object v12, v4, v6

    if-eqz v12, :cond_2

    .line 607
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v13

    if-nez v13, :cond_1

    .line 610
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v10, v12

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 608
    :cond_1
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 605
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dsts["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 613
    :cond_3
    sget-object v6, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    .line 615
    iget-object v12, v1, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v13, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v12, v13, :cond_6

    .line 616
    iget-object v6, v1, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v12, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v6, v12, :cond_4

    .line 618
    sget-object v6, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_IMPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    iput-object v6, v1, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 621
    :cond_4
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->handshake()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object v6

    .line 622
    sget-object v12, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_WRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-ne v6, v12, :cond_5

    .line 623
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_WRAP_OK:Ljavax/net/ssl/SSLEngineResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 625
    :cond_5
    :try_start_2
    iget-boolean v12, v1, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    if-eqz v12, :cond_6

    .line 626
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->NEED_WRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_6
    move v12, v2

    const-wide/16 v13, 0x0

    :goto_1
    if-ge v12, v7, :cond_8

    .line 633
    :try_start_3
    aget-object v15, v0, v12

    if-eqz v15, :cond_7

    .line 637
    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v15

    int-to-long v8, v15

    add-long/2addr v13, v8

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 635
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "srcs["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    const-wide/16 v8, 0x4919

    cmp-long v12, v13, v8

    if-gtz v12, :cond_17

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-ge v2, v7, :cond_c

    .line 653
    :cond_9
    aget-object v12, v0, v2

    .line 654
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v13

    if-nez v13, :cond_a

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 661
    :cond_a
    invoke-direct {v1, v12}, Lio/netty/handler/ssl/OpenSslEngine;->writeEncryptedData(Ljava/nio/ByteBuffer;)I

    move-result v12

    if-lez v12, :cond_b

    add-int/2addr v9, v12

    if-ne v12, v13, :cond_c

    goto :goto_2

    :goto_3
    if-lt v2, v7, :cond_9

    goto :goto_4

    .line 678
    :cond_b
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->clearError()V

    .line 684
    :cond_c
    :goto_4
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->rejectRemoteInitiatedRenegation()V

    const/4 v0, 0x2

    const-wide/16 v12, 0x0

    cmp-long v2, v10, v12

    if-lez v2, :cond_12

    :goto_5
    if-ge v5, v3, :cond_13

    .line 693
    aget-object v2, v4, v5

    .line 694
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v7

    if-nez v7, :cond_d

    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 699
    :cond_d
    invoke-direct {v1, v2}, Lio/netty/handler/ssl/OpenSslEngine;->readPlaintextData(Ljava/nio/ByteBuffer;)I

    move-result v7

    .line 703
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->rejectRemoteInitiatedRenegation()V

    if-lez v7, :cond_f

    add-int/2addr v8, v7

    .line 708
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_6

    .line 712
    :cond_e
    invoke-direct {v1, v9, v8, v6}, Lio/netty/handler/ssl/OpenSslEngine;->newResult(IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 715
    :cond_f
    :try_start_4
    iget-wide v10, v1, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v10, v11, v7}, Lorg/apache/tomcat/jni/SSL;->getError(JI)I

    move-result v2

    if-eq v2, v0, :cond_11

    const/4 v7, 0x3

    if-eq v2, v7, :cond_11

    const/4 v7, 0x6

    if-eq v2, v7, :cond_10

    const-string v2, "SSL_read"

    .line 729
    invoke-direct {v1, v2}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;)V

    goto :goto_5

    .line 719
    :cond_10
    iget-boolean v0, v1, Lio/netty/handler/ssl/OpenSslEngine;->receivedShutdown:Z

    if-nez v0, :cond_11

    .line 720
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->closeAll()V

    .line 726
    :cond_11
    invoke-direct {v1, v9, v8, v6}, Lio/netty/handler/ssl/OpenSslEngine;->newResult(IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 736
    :cond_12
    :try_start_5
    iget-wide v2, v1, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    sget-wide v4, Lio/netty/handler/ssl/OpenSslEngine;->EMPTY_ADDR:J

    invoke-static {v2, v3, v4, v5, v8}, Lorg/apache/tomcat/jni/SSL;->readFromSSL(JJI)I

    move-result v2

    if-gtz v2, :cond_13

    .line 738
    invoke-static {}, Lorg/apache/tomcat/jni/SSL;->getLastErrorNumber()I

    move-result v2

    int-to-long v2, v2

    .line 739
    invoke-static {v2, v3}, Lio/netty/handler/ssl/OpenSsl;->isError(J)Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v4, "SSL_read"

    .line 740
    invoke-static {v2, v3}, Lorg/apache/tomcat/jni/SSL;->getErrorString(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v2}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    :cond_13
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->pendingAppData()I

    move-result v2

    if-lez v2, :cond_15

    .line 746
    new-instance v0, Ljavax/net/ssl/SSLEngineResult;

    sget-object v2, Ljavax/net/ssl/SSLEngineResult$Status;->BUFFER_OVERFLOW:Ljavax/net/ssl/SSLEngineResult$Status;

    sget-object v3, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->FINISHED:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-eq v6, v3, :cond_14

    invoke-virtual/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->getHandshakeStatus()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object v6

    :cond_14
    invoke-direct {v1, v6}, Lio/netty/handler/ssl/OpenSslEngine;->mayFinishHandshake(Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object v3

    invoke-direct {v0, v2, v3, v9, v8}, Ljavax/net/ssl/SSLEngineResult;-><init>(Ljavax/net/ssl/SSLEngineResult$Status;Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    .line 752
    :cond_15
    :try_start_6
    iget-boolean v2, v1, Lio/netty/handler/ssl/OpenSslEngine;->receivedShutdown:Z

    if-nez v2, :cond_16

    iget-wide v2, v1, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v2, v3}, Lorg/apache/tomcat/jni/SSL;->getShutdown(J)I

    move-result v2

    and-int/2addr v2, v0

    if-ne v2, v0, :cond_16

    .line 753
    invoke-direct/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->closeAll()V

    .line 756
    :cond_16
    invoke-direct {v1, v9, v8, v6}, Lio/netty/handler/ssl/OpenSslEngine;->newResult(IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_17
    const/4 v0, 0x1

    .line 642
    :try_start_7
    iput-boolean v0, v1, Lio/netty/handler/ssl/OpenSslEngine;->isInboundDone:Z

    .line 643
    iput-boolean v0, v1, Lio/netty/handler/ssl/OpenSslEngine;->isOutboundDone:Z

    .line 644
    iput-boolean v0, v1, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    .line 645
    invoke-virtual/range {p0 .. p0}, Lio/netty/handler/ssl/OpenSslEngine;->shutdown()V

    .line 646
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine;->ENCRYPTED_PACKET_OVERSIZED:Ljavax/net/ssl/SSLException;

    throw v0

    .line 596
    :cond_18
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "offset: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (expected: offset <= offset + length <= dsts.length ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "))"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 593
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "dsts is null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 588
    :cond_1a
    new-instance v4, Ljava/lang/IndexOutOfBoundsException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "offset: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", length: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (expected: offset <= offset + length <= srcs.length ("

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "))"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 584
    :cond_1b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "srcs"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public unwrap([Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 788
    array-length v3, p1

    array-length v6, p2

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    invoke-virtual/range {v0 .. v6}, Lio/netty/handler/ssl/OpenSslEngine;->unwrap([Ljava/nio/ByteBuffer;II[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized wrap(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 822
    :try_start_0
    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslEngine;->singleSrcBuffer(Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/ssl/OpenSslEngine;->wrap([Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    :try_start_1
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->resetSingleSrcBuffer()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized wrap([Ljava/nio/ByteBuffer;IILjava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    monitor-enter p0

    .line 450
    :try_start_0
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    sget-object p1, Lio/netty/handler/ssl/OpenSslEngine;->CLOSED_NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_0
    if-eqz p1, :cond_f

    if-eqz p4, :cond_e

    .line 462
    :try_start_1
    array-length v0, p1

    if-ge p2, v0, :cond_d

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_d

    .line 468
    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result p3

    if-nez p3, :cond_c

    .line 472
    sget-object p3, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NOT_HANDSHAKING:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    .line 474
    iget-object v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v2, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq v1, v2, :cond_3

    .line 475
    iget-object p3, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    if-eq p3, v1, :cond_1

    .line 477
    sget-object p3, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_IMPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    iput-object p3, p0, Lio/netty/handler/ssl/OpenSslEngine;->handshakeState:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 480
    :cond_1
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->handshake()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    move-result-object p3

    .line 481
    sget-object v1, Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;->NEED_UNWRAP:Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;

    if-ne p3, v1, :cond_2

    .line 482
    sget-object p1, Lio/netty/handler/ssl/OpenSslEngine;->NEED_UNWRAP_OK:Ljavax/net/ssl/SSLEngineResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 485
    :cond_2
    :try_start_2
    iget-boolean v1, p0, Lio/netty/handler/ssl/OpenSslEngine;->engineClosed:Z

    if-eqz v1, :cond_3

    .line 486
    sget-object p1, Lio/netty/handler/ssl/OpenSslEngine;->NEED_UNWRAP_CLOSED:Ljavax/net/ssl/SSLEngineResult;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_3
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge p2, v0, :cond_a

    .line 496
    :try_start_3
    aget-object v3, p1, p2

    if-eqz v3, :cond_9

    .line 500
    :cond_4
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 503
    invoke-direct {p0, v3}, Lio/netty/handler/ssl/OpenSslEngine;->writePlaintextData(Ljava/nio/ByteBuffer;)I

    move-result v4

    if-lez v4, :cond_5

    add-int/2addr v2, v4

    goto :goto_1

    .line 507
    :cond_5
    iget-wide v5, p0, Lio/netty/handler/ssl/OpenSslEngine;->ssl:J

    invoke-static {v5, v6, v4}, Lorg/apache/tomcat/jni/SSL;->getError(JI)I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_7

    const/4 v5, 0x3

    if-eq v4, v5, :cond_7

    const/4 v5, 0x6

    if-eq v4, v5, :cond_6

    const-string v4, "SSL_write"

    .line 521
    invoke-direct {p0, v4}, Lio/netty/handler/ssl/OpenSslEngine;->shutdownWithError(Ljava/lang/String;)V

    goto :goto_1

    .line 511
    :cond_6
    iget-boolean v4, p0, Lio/netty/handler/ssl/OpenSslEngine;->receivedShutdown:Z

    if-nez v4, :cond_7

    .line 512
    invoke-direct {p0}, Lio/netty/handler/ssl/OpenSslEngine;->closeAll()V

    .line 525
    :cond_7
    :goto_1
    invoke-direct {p0, p4, v2, v1, p3}, Lio/netty/handler/ssl/OpenSslEngine;->readPendingBytesFromBIO(Ljava/nio/ByteBuffer;IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v4, :cond_4

    .line 527
    monitor-exit p0

    return-object v4

    :cond_8
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 498
    :cond_9
    :try_start_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "srcs["

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "] is null"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    if-nez v2, :cond_b

    .line 534
    invoke-direct {p0, p4, v1, v1, p3}, Lio/netty/handler/ssl/OpenSslEngine;->readPendingBytesFromBIO(Ljava/nio/ByteBuffer;IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz p1, :cond_b

    .line 536
    monitor-exit p0

    return-object p1

    .line 540
    :cond_b
    :try_start_5
    invoke-direct {p0, v2, v1, p3}, Lio/netty/handler/ssl/OpenSslEngine;->newResult(IILjavax/net/ssl/SSLEngineResult$HandshakeStatus;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object p1

    .line 469
    :cond_c
    :try_start_6
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1

    .line 463
    :cond_d
    new-instance p4, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "offset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", length: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " (expected: offset <= offset + length <= srcs.length ("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "))"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p4

    .line 459
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "dst is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 456
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "srcs is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
