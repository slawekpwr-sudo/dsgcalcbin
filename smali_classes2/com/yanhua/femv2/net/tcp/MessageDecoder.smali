.class public Lcom/yanhua/femv2/net/tcp/MessageDecoder;
.super Lio/netty/handler/codec/ByteToMessageDecoder;
.source "MessageDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;
    }
.end annotation


# static fields
.field private static final END_LEAD_CODE:[B

.field private static final MAX_SIZE_OF_MSG:I = 0x400

.field private static final START_LEAD_CODE:[B

.field private static isProcess:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static leadHeadCode:[B

.field public static leadTailCode:[B

.field private static state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

.field private static final stateKey:Lio/netty/util/AttributeKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/AttributeKey<",
            "Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;",
            ">;"
        }
    .end annotation
.end field

.field private static waitForProcessQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private static workBuff:Lbuffer/IoBuffer;


# instance fields
.field e1Str:Ljava/lang/String;

.field e2Str:Ljava/lang/String;

.field s1Str:Ljava/lang/String;

.field s2Str:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "state"

    .line 25
    invoke-static {v0}, Lio/netty/util/AttributeKey;->valueOf(Ljava/lang/String;)Lio/netty/util/AttributeKey;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->stateKey:Lio/netty/util/AttributeKey;

    .line 27
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->isProcess:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 28
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->waitForProcessQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0x400

    .line 29
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoShrink(Z)Lbuffer/IoBuffer;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->workBuff:Lbuffer/IoBuffer;

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 31
    fill-array-data v1, :array_0

    sput-object v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    new-array v1, v0, [B

    .line 32
    fill-array-data v1, :array_1

    sput-object v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->END_LEAD_CODE:[B

    new-array v1, v0, [B

    .line 33
    sput-object v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->leadHeadCode:[B

    new-array v0, v0, [B

    .line 34
    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->leadTailCode:[B

    .line 35
    new-instance v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    return-void

    nop

    :array_0
    .array-data 1
        -0x6t
        -0x5t
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x41t
        -0x51t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lio/netty/handler/codec/ByteToMessageDecoder;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 1

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->waitForProcessQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object v0
.end method

.method static synthetic access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;
    .locals 1

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    return-object v0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/net/tcp/MessageDecoder;I)I
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->findMatch(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()[B
    .locals 1

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->END_LEAD_CODE:[B

    return-object v0
.end method

.method static synthetic access$400()[B
    .locals 1

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    return-object v0
.end method

.method static synthetic access$500()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->isProcess:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method private findMatch(I)I
    .locals 7

    .line 489
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "netty:MessageDecoder fromIndex:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, p1, 0x1

    .line 490
    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->limit()I

    move-result v3

    const-string v4, "netty:MessageDecoder count:"

    if-ge v2, v3, :cond_4

    add-int/lit8 v1, v1, 0x1

    .line 492
    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3, p1}, Lbuffer/IoBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    sget-object v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    aget-byte v5, v5, v0

    const/4 v6, 0x1

    if-ne v3, v5, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 493
    :goto_1
    sget-object v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5, v2}, Lbuffer/IoBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    sget-object v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    aget-byte v5, v5, v6

    if-ne v2, v5, :cond_1

    const/4 v2, 0x1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_2
    if-eqz v3, :cond_2

    if-eqz v2, :cond_2

    .line 495
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return p1

    :cond_2
    if-eqz v2, :cond_3

    const/4 v6, 0x2

    :cond_3
    add-int/2addr p1, v6

    goto :goto_0

    .line 501
    :cond_4
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method private process(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 358
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->isProcess:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 360
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->isProcess:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 361
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;-><init>(Lcom/yanhua/femv2/net/tcp/MessageDecoder;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method protected declared-synchronized decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/buffer/ByteBuf;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 58
    :try_start_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "netty:MessageDecoder:thread:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", start"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p1

    if-lez p1, :cond_8

    .line 61
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p1

    new-array p1, p1, [B

    .line 62
    invoke-virtual {p2, p1}, Lio/netty/buffer/ByteBuf;->readBytes([B)Lio/netty/buffer/ByteBuf;

    .line 63
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MessageDecoder: recvData:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :try_start_1
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->remaining()I

    move-result p2

    .line 70
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->hasRemaining()Z

    .line 71
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 73
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->capacity()I

    move-result v0

    invoke-virtual {p2, v0}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 74
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->capacity()I

    move-result p2

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v0

    sub-int/2addr p2, v0

    array-length v0, p1

    if-ge p2, v0, :cond_0

    .line 76
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    add-int/2addr v0, v1

    invoke-virtual {p2, v0}, Lbuffer/IoBuffer;->capacity(I)Lbuffer/IoBuffer;

    .line 79
    :cond_0
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 82
    sget-object p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p1, p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    const/4 p1, 0x0

    :cond_1
    const/4 p2, 0x0

    .line 84
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->limit()I

    move-result v0

    const/4 v1, 0x1

    if-ge p2, v0, :cond_6

    .line 86
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->mark()Lbuffer/IoBuffer;

    .line 87
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "netty:MessageDecoder(currentPos):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 88
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "netty:MessageDecoder(mark):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->mark()Lbuffer/IoBuffer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 89
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "netty:MessageDecoder(limit):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->limit()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->findMatch(I)I

    move-result v0

    .line 92
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "netty:MessageDecoder(startPos):"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ltz v0, :cond_6

    .line 96
    sget-object v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    add-int/lit8 v3, v0, 0x2

    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->getInt(I)I

    move-result v2

    .line 98
    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->remaining()I

    move-result v3

    add-int/lit8 v4, v2, 0x2

    if-ge v3, v4, :cond_3

    .line 101
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->reset()Lbuffer/IoBuffer;

    if-eqz v0, :cond_2

    .line 104
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2, v0}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 106
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    .line 107
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "netty:MessageDecoder(throw data):"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 108
    invoke-virtual {v0}, Lbuffer/IoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 107
    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_2
    const/4 p2, 0x1

    goto/16 :goto_3

    :cond_3
    add-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x4

    .line 114
    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->END_LEAD_CODE:[B

    aget-byte v3, v3, p1

    sget-object v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5, v2}, Lbuffer/IoBuffer;->get(I)B

    move-result v5

    if-ne v3, v5, :cond_5

    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->END_LEAD_CODE:[B

    aget-byte v3, v3, v1

    sget-object v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    add-int/lit8 v2, v2, 0x1

    .line 115
    invoke-virtual {v5, v2}, Lbuffer/IoBuffer;->get(I)B

    move-result v2

    if-eq v3, v2, :cond_4

    goto/16 :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x4

    .line 124
    new-array p2, v4, [B

    .line 125
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "netty:MessageDecoder(process-remaining):"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 126
    invoke-virtual {v4}, Lbuffer/IoBuffer;->remaining()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 125
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 127
    sget-object v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 128
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    .line 129
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "netty:MessageDecoder(process):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    invoke-static {p2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 129
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 131
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "netty:MessageDecoder(process-remaining2):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 132
    invoke-virtual {v3}, Lbuffer/IoBuffer;->remaining()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 131
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 133
    invoke-static {p2}, Lcom/yanhua/femv2/net/message/YHMessageParser;->parser([B)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p2

    .line 134
    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->remaining()I

    move-result p2

    .line 137
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    .line 138
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 141
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result p2

    if-nez p2, :cond_1

    .line 142
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "netty:MessageDecoder(process-):"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 143
    invoke-virtual {v0}, Lbuffer/IoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 142
    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    :goto_1
    add-int/lit8 p2, p2, 0x2

    .line 120
    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    goto/16 :goto_0

    :cond_6
    :goto_2
    const/4 p2, 0x0

    :goto_3
    if-nez p2, :cond_8

    .line 155
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result p2

    if-eqz p2, :cond_7

    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    aget-byte p2, p2, p1

    sget-object p3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p3, p3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    sget-object v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 156
    invoke-virtual {v0}, Lbuffer/IoBuffer;->limit()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p3, v0}, Lbuffer/IoBuffer;->get(I)B

    move-result p3

    if-ne p2, p3, :cond_7

    .line 157
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 158
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 159
    sget-object p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p2, p2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    sget-object p3, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->START_LEAD_CODE:[B

    aget-byte p1, p3, p1

    invoke-virtual {p2, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    goto :goto_4

    .line 161
    :cond_7
    sget-object p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p1, p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 162
    sget-object p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p1, p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 166
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 167
    sget-object p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p1, p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 168
    sget-object p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->state:Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    iget-object p1, p1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 355
    :cond_8
    :goto_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
