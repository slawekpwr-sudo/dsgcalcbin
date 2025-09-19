.class public Lbuffer/CachedBufferAllocator;
.super Ljava/lang/Object;
.source "CachedBufferAllocator.java"

# interfaces
.implements Lbuffer/IoBufferAllocator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbuffer/CachedBufferAllocator$CachedBuffer;
    }
.end annotation


# static fields
.field private static final DEFAULT_MAX_CACHED_BUFFER_SIZE:I = 0x40000

.field private static final DEFAULT_MAX_POOL_SIZE:I = 0x8


# instance fields
.field private final directBuffers:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Queue<",
            "Lbuffer/CachedBufferAllocator$CachedBuffer;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private final heapBuffers:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Queue<",
            "Lbuffer/CachedBufferAllocator$CachedBuffer;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private final maxCachedBufferSize:I

.field private final maxPoolSize:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x8

    const/high16 v1, 0x40000

    .line 24
    invoke-direct {p0, v0, v1}, Lbuffer/CachedBufferAllocator;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_1

    if-ltz p2, :cond_0

    .line 33
    iput p1, p0, Lbuffer/CachedBufferAllocator;->maxPoolSize:I

    .line 34
    iput p2, p0, Lbuffer/CachedBufferAllocator;->maxCachedBufferSize:I

    .line 35
    new-instance p1, Lbuffer/CachedBufferAllocator$1;

    invoke-direct {p1, p0}, Lbuffer/CachedBufferAllocator$1;-><init>(Lbuffer/CachedBufferAllocator;)V

    iput-object p1, p0, Lbuffer/CachedBufferAllocator;->heapBuffers:Ljava/lang/ThreadLocal;

    .line 40
    new-instance p1, Lbuffer/CachedBufferAllocator$2;

    invoke-direct {p1, p0}, Lbuffer/CachedBufferAllocator$2;-><init>(Lbuffer/CachedBufferAllocator;)V

    iput-object p1, p0, Lbuffer/CachedBufferAllocator;->directBuffers:Ljava/lang/ThreadLocal;

    return-void

    .line 31
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "maxCachedBufferSize: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 29
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "maxPoolSize: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method static synthetic access$0(Lbuffer/CachedBufferAllocator;)I
    .locals 0

    .line 19
    iget p0, p0, Lbuffer/CachedBufferAllocator;->maxCachedBufferSize:I

    return p0
.end method

.method static synthetic access$1(Lbuffer/CachedBufferAllocator;)Ljava/lang/ThreadLocal;
    .locals 0

    .line 21
    iget-object p0, p0, Lbuffer/CachedBufferAllocator;->directBuffers:Ljava/lang/ThreadLocal;

    return-object p0
.end method

.method static synthetic access$2(Lbuffer/CachedBufferAllocator;)Ljava/lang/ThreadLocal;
    .locals 0

    .line 20
    iget-object p0, p0, Lbuffer/CachedBufferAllocator;->heapBuffers:Ljava/lang/ThreadLocal;

    return-object p0
.end method

.method static synthetic access$3(Lbuffer/CachedBufferAllocator;)I
    .locals 0

    .line 18
    iget p0, p0, Lbuffer/CachedBufferAllocator;->maxPoolSize:I

    return p0
.end method


# virtual methods
.method public allocate(IZ)Lbuffer/IoBuffer;
    .locals 3

    .line 69
    invoke-static {p1}, Lbuffer/IoBuffer;->normalizeCapacity(I)I

    move-result v0

    .line 71
    iget v1, p0, Lbuffer/CachedBufferAllocator;->maxCachedBufferSize:I

    if-eqz v1, :cond_1

    if-le v0, v1, :cond_1

    if-eqz p2, :cond_0

    .line 73
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lbuffer/CachedBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p2

    goto :goto_1

    .line 75
    :cond_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lbuffer/CachedBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p2

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    .line 80
    iget-object v1, p0, Lbuffer/CachedBufferAllocator;->directBuffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Queue;

    goto :goto_0

    .line 82
    :cond_2
    iget-object v1, p0, Lbuffer/CachedBufferAllocator;->heapBuffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Queue;

    .line 85
    :goto_0
    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbuffer/IoBuffer;

    if-eqz v1, :cond_3

    .line 87
    invoke-virtual {v1}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    const/4 p2, 0x0

    .line 88
    invoke-virtual {v1, p2}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    .line 89
    sget-object p2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, p2}, Lbuffer/IoBuffer;->order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;

    move-object p2, v1

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_4

    .line 91
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lbuffer/CachedBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p2

    goto :goto_1

    .line 93
    :cond_4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lbuffer/CachedBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p2

    .line 97
    :goto_1
    invoke-virtual {p2, p1}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    return-object p2
.end method

.method public allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;
    .locals 0

    .line 102
    invoke-virtual {p0, p1, p2}, Lbuffer/CachedBufferAllocator;->allocate(IZ)Lbuffer/IoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Lbuffer/IoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public dispose()V
    .locals 0

    return-void
.end method

.method public getMaxCachedBufferSize()I
    .locals 1

    .line 53
    iget v0, p0, Lbuffer/CachedBufferAllocator;->maxCachedBufferSize:I

    return v0
.end method

.method public getMaxPoolSize()I
    .locals 1

    .line 49
    iget v0, p0, Lbuffer/CachedBufferAllocator;->maxPoolSize:I

    return v0
.end method

.method newPoolMap()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Queue<",
            "Lbuffer/CachedBufferAllocator$CachedBuffer;",
            ">;>;"
        }
    .end annotation

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 63
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7fffffff

    .line 64
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_0
    const/4 v3, 0x1

    shl-int/2addr v3, v2

    .line 60
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 106
    new-instance v0, Lbuffer/CachedBufferAllocator$CachedBuffer;

    invoke-direct {v0, p0, p1}, Lbuffer/CachedBufferAllocator$CachedBuffer;-><init>(Lbuffer/CachedBufferAllocator;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method
