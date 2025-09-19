.class public abstract Lbuffer/AbstractIoBuffer;
.super Lbuffer/IoBuffer;
.source "AbstractIoBuffer.java"


# static fields
.field private static final BYTE_MASK:J = 0xffL

.field private static final INT_MASK:J = 0xffffffffL

.field private static final SHORT_MASK:J = 0xffffL


# instance fields
.field private autoExpand:Z

.field private autoShrink:Z

.field private final derived:Z

.field private mark:I

.field private minimumCapacity:I

.field private recapacityAllowed:Z


# direct methods
.method protected constructor <init>(Lbuffer/AbstractIoBuffer;)V
    .locals 2

    .line 52
    invoke-direct {p0}, Lbuffer/IoBuffer;-><init>()V

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    const/4 v1, -0x1

    .line 43
    iput v1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    .line 53
    invoke-static {}, Lbuffer/IoBuffer;->getAllocator()Lbuffer/IoBufferAllocator;

    move-result-object v1

    invoke-static {v1}, Lbuffer/AbstractIoBuffer;->setAllocator(Lbuffer/IoBufferAllocator;)V

    const/4 v1, 0x0

    .line 54
    iput-boolean v1, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    .line 55
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->derived:Z

    .line 56
    iget p1, p1, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    iput p1, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    return-void
.end method

.method protected constructor <init>(Lbuffer/IoBufferAllocator;I)V
    .locals 2

    .line 45
    invoke-direct {p0}, Lbuffer/IoBuffer;-><init>()V

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    const/4 v1, -0x1

    .line 43
    iput v1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    .line 46
    invoke-static {p1}, Lbuffer/AbstractIoBuffer;->setAllocator(Lbuffer/IoBufferAllocator;)V

    .line 47
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    const/4 p1, 0x0

    .line 48
    iput-boolean p1, p0, Lbuffer/AbstractIoBuffer;->derived:Z

    .line 49
    iput p2, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    return-void
.end method

.method private autoExpand(I)Lbuffer/IoBuffer;
    .locals 1

    .line 1916
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isAutoExpand()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1917
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->expand(IZ)Lbuffer/IoBuffer;

    :cond_0
    return-object p0
.end method

.method private autoExpand(II)Lbuffer/IoBuffer;
    .locals 1

    .line 1924
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isAutoExpand()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1925
    invoke-direct {p0, p1, p2, v0}, Lbuffer/AbstractIoBuffer;->expand(IIZ)Lbuffer/IoBuffer;

    :cond_0
    return-object p0
.end method

.method private static checkFieldSize(I)V
    .locals 3

    if-ltz p0, :cond_0

    return-void

    .line 1933
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fieldSize cannot be negative: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private enumConversionErrorMessage(Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 1786
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const/4 p1, 0x2

    aput-object p2, v0, p1

    const-string p1, "%s.%s has an ordinal value too large for a %s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private expand(IIZ)Lbuffer/IoBuffer;
    .locals 1

    .line 156
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_3

    add-int/2addr p1, p2

    if-eqz p3, :cond_0

    .line 162
    invoke-static {p1}, Lbuffer/IoBuffer;->normalizeCapacity(I)I

    move-result p2

    goto :goto_0

    :cond_0
    move p2, p1

    .line 167
    :goto_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->capacity()I

    move-result p3

    if-le p2, p3, :cond_1

    .line 168
    invoke-virtual {p0, p2}, Lbuffer/AbstractIoBuffer;->capacity(I)Lbuffer/IoBuffer;

    .line 171
    :cond_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result p2

    if-le p1, p2, :cond_2

    .line 172
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :cond_2
    return-object p0

    .line 157
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Derived buffers and their parent can\'t be expanded."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private expand(IZ)Lbuffer/IoBuffer;
    .locals 1

    .line 148
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lbuffer/AbstractIoBuffer;->expand(IIZ)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method private getMediumInt(BBB)I
    .locals 2

    shl-int/lit8 v0, p1, 0x10

    const/high16 v1, 0xff0000

    and-int/2addr v0, v1

    shl-int/lit8 p2, p2, 0x8

    const v1, 0xff00

    and-int/2addr p2, v1

    or-int/2addr p2, v0

    and-int/lit16 p3, p3, 0xff

    or-int/2addr p2, p3

    const/16 p3, 0x80

    and-int/2addr p1, p3

    if-ne p1, p3, :cond_0

    const/high16 p1, -0x1000000

    or-int/2addr p2, p1

    :cond_0
    return p2
.end method

.method private toEnum(Ljava/lang/Class;I)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)TT;"
        }
    .end annotation

    .line 1777
    invoke-virtual {p1}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v0

    .line 1778
    array-length v1, v0

    if-gt p2, v1, :cond_0

    .line 1781
    aget-object p1, v0, p2

    return-object p1

    .line 1779
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, v2

    const/4 p2, 0x1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, p2

    const-string p1, "%d is too large of an ordinal to convert to the enum %s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;J)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1822
    invoke-static {p1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 1824
    invoke-virtual {p1}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Enum;

    .line 1825
    array-length v1, p1

    const-wide/16 v2, 0x1

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v1, :cond_0

    return-object v0

    .line 1828
    :cond_0
    aget-object v5, p1, v4

    and-long v6, v2, p2

    cmp-long v8, v6, v2

    if-nez v8, :cond_1

    .line 1830
    invoke-virtual {v0, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v5, 0x1

    shl-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method private toLong(Ljava/util/Set;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/util/Set<",
            "TE;>;)J"
        }
    .end annotation

    .line 1905
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    return-wide v1

    .line 1906
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Enum;

    .line 1907
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/16 v5, 0x40

    if-ge v4, v5, :cond_1

    const-wide/16 v4, 0x1

    .line 1905
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    shl-long v3, v4, v3

    or-long/2addr v1, v3

    goto :goto_0

    .line 1908
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The enum set is too large to fit in a bit vector: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final asCharBuffer()Ljava/nio/CharBuffer;
    .locals 1

    .line 463
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asCharBuffer()Ljava/nio/CharBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final asDoubleBuffer()Ljava/nio/DoubleBuffer;
    .locals 1

    .line 679
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asDoubleBuffer()Ljava/nio/DoubleBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final asFloatBuffer()Ljava/nio/FloatBuffer;
    .locals 1

    .line 655
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asInputStream()Ljava/io/InputStream;
    .locals 1

    .line 917
    new-instance v0, Lbuffer/AbstractIoBuffer$1;

    invoke-direct {v0, p0}, Lbuffer/AbstractIoBuffer$1;-><init>(Lbuffer/AbstractIoBuffer;)V

    return-object v0
.end method

.method public final asIntBuffer()Ljava/nio/IntBuffer;
    .locals 1

    .line 607
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final asLongBuffer()Ljava/nio/LongBuffer;
    .locals 1

    .line 631
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 964
    new-instance v0, Lbuffer/AbstractIoBuffer$2;

    invoke-direct {v0, p0}, Lbuffer/AbstractIoBuffer$2;-><init>(Lbuffer/AbstractIoBuffer;)V

    return-object v0
.end method

.method public final asReadOnlyBuffer()Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 683
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    .line 684
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->asReadOnlyBuffer0()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected abstract asReadOnlyBuffer0()Lbuffer/IoBuffer;
.end method

.method public final asShortBuffer()Ljava/nio/ShortBuffer;
    .locals 1

    .line 487
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected abstract buf(Ljava/nio/ByteBuffer;)V
.end method

.method public final capacity()I
    .locals 1

    .line 83
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    return v0
.end method

.method public final capacity(I)Lbuffer/IoBuffer;
    .locals 6

    .line 87
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_2

    .line 90
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->capacity()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 91
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 92
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    .line 93
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v2

    .line 94
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 95
    invoke-static {}, Lbuffer/AbstractIoBuffer;->getAllocator()Lbuffer/IoBufferAllocator;

    move-result-object v4

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isDirect()Z

    move-result v5

    invoke-interface {v4, p1, v5}, Lbuffer/IoBufferAllocator;->allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 96
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 97
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 98
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->buf(Ljava/nio/ByteBuffer;)V

    .line 99
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 100
    iget p1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    if-ltz p1, :cond_0

    .line 101
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    iget v1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 102
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 105
    :cond_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 106
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :cond_1
    return-object p0

    .line 88
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Derived buffers and their parent can\'t be expanded."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final clear()Lbuffer/IoBuffer;
    .locals 1

    .line 265
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v0, -0x1

    .line 266
    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0
.end method

.method public final compact()Lbuffer/IoBuffer;
    .locals 5

    .line 396
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    .line 397
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->capacity()I

    move-result v1

    if-nez v1, :cond_0

    return-object p0

    .line 401
    :cond_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isAutoShrink()Z

    move-result v2

    if-eqz v2, :cond_4

    ushr-int/lit8 v2, v1, 0x2

    if-gt v0, v2, :cond_4

    iget v2, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    if-le v1, v2, :cond_4

    shl-int/lit8 v3, v0, 0x1

    .line 405
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v3, v1

    :goto_0
    ushr-int/lit8 v4, v3, 0x1

    if-ge v4, v2, :cond_3

    .line 409
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ne v2, v1, :cond_1

    return-object p0

    .line 414
    :cond_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v1

    if-gt v0, v2, :cond_2

    .line 419
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 420
    invoke-static {}, Lbuffer/AbstractIoBuffer;->getAllocator()Lbuffer/IoBufferAllocator;

    move-result-object v3

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isDirect()Z

    move-result v4

    invoke-interface {v3, v2, v4}, Lbuffer/IoBufferAllocator;->allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 421
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 422
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->buf(Ljava/nio/ByteBuffer;)V

    .line 423
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 416
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The amount of the remaining bytes is greater than the new capacity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move v3, v4

    goto :goto_0

    .line 425
    :cond_4
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    :goto_1
    const/4 v0, -0x1

    .line 428
    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0
.end method

.method public compareTo(Lbuffer/IoBuffer;)I
    .locals 5

    .line 785
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v1

    invoke-virtual {p1}, Lbuffer/IoBuffer;->remaining()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 786
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v1

    .line 788
    invoke-virtual {p1}, Lbuffer/IoBuffer;->position()I

    move-result v2

    :goto_0
    if-lt v1, v0, :cond_0

    .line 802
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p1}, Lbuffer/IoBuffer;->remaining()I

    move-result p1

    sub-int/2addr v0, p1

    return v0

    .line 789
    :cond_0
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v3

    .line 790
    invoke-virtual {p1, v2}, Lbuffer/IoBuffer;->get(I)B

    move-result v4

    if-eq v3, v4, :cond_2

    if-ge v3, v4, :cond_1

    const/4 p1, -0x1

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lbuffer/IoBuffer;

    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->compareTo(Lbuffer/IoBuffer;)I

    move-result p1

    return p1
.end method

.method public final duplicate()Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 690
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    .line 691
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->duplicate0()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected abstract duplicate0()Lbuffer/IoBuffer;
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    .line 759
    instance-of v0, p1, Lbuffer/IoBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 762
    :cond_0
    check-cast p1, Lbuffer/IoBuffer;

    .line 763
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p1}, Lbuffer/IoBuffer;->remaining()I

    move-result v2

    if-eq v0, v2, :cond_1

    return v1

    .line 766
    :cond_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 767
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 769
    invoke-virtual {p1}, Lbuffer/IoBuffer;->limit()I

    move-result v4

    sub-int/2addr v4, v3

    :goto_0
    if-ge v2, v0, :cond_2

    return v3

    .line 770
    :cond_2
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v5

    .line 771
    invoke-virtual {p1, v4}, Lbuffer/IoBuffer;->get(I)B

    move-result v6

    if-eq v5, v6, :cond_3

    return v1

    :cond_3
    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_0
.end method

.method public final expand(I)Lbuffer/IoBuffer;
    .locals 2

    .line 144
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lbuffer/AbstractIoBuffer;->expand(IIZ)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final expand(II)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-direct {p0, p1, p2, v0}, Lbuffer/AbstractIoBuffer;->expand(IIZ)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public fill(BI)Lbuffer/IoBuffer;
    .locals 8

    .line 1624
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    ushr-int/lit8 v0, p2, 0x3

    and-int/lit8 p2, p2, 0x7

    const/high16 v1, 0xff0000

    const v2, 0xff00

    if-lez v0, :cond_1

    and-int/lit16 v3, p1, 0xff

    shl-int/lit8 v4, p1, 0x8

    and-int/2addr v4, v2

    or-int/2addr v3, v4

    shl-int/lit8 v4, p1, 0x10

    and-int/2addr v4, v1

    or-int/2addr v3, v4

    shl-int/lit8 v4, p1, 0x18

    or-int/2addr v3, v4

    int-to-long v3, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v5, v3

    const/16 v7, 0x20

    shl-long/2addr v3, v7

    or-long/2addr v3, v5

    :goto_0
    if-gtz v0, :cond_0

    goto :goto_1

    .line 1633
    :cond_0
    invoke-virtual {p0, v3, v4}, Lbuffer/AbstractIoBuffer;->putLong(J)Lbuffer/IoBuffer;

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    ushr-int/lit8 v0, p2, 0x2

    and-int/lit8 p2, p2, 0x3

    if-lez v0, :cond_2

    and-int/lit16 v0, p1, 0xff

    shl-int/lit8 v3, p1, 0x8

    and-int/2addr v2, v3

    or-int/2addr v0, v2

    shl-int/lit8 v2, p1, 0x10

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    shl-int/lit8 v1, p1, 0x18

    or-int/2addr v0, v1

    .line 1641
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    :cond_2
    shr-int/lit8 v0, p2, 0x1

    and-int/lit8 p2, p2, 0x1

    if-lez v0, :cond_3

    and-int/lit16 v0, p1, 0xff

    shl-int/lit8 v1, p1, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    .line 1648
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->putShort(S)Lbuffer/IoBuffer;

    :cond_3
    if-lez p2, :cond_4

    .line 1652
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    :cond_4
    return-object p0
.end method

.method public fill(I)Lbuffer/IoBuffer;
    .locals 3

    .line 1672
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    ushr-int/lit8 v0, p1, 0x3

    and-int/lit8 p1, p1, 0x7

    :goto_0
    if-gtz v0, :cond_3

    ushr-int/lit8 v0, p1, 0x2

    and-int/lit8 p1, p1, 0x3

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 1683
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    :cond_0
    shr-int/lit8 v0, p1, 0x1

    and-int/lit8 p1, p1, 0x1

    if-lez v0, :cond_1

    .line 1689
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->putShort(S)Lbuffer/IoBuffer;

    :cond_1
    if-lez p1, :cond_2

    .line 1693
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    :cond_2
    return-object p0

    :cond_3
    const-wide/16 v1, 0x0

    .line 1677
    invoke-virtual {p0, v1, v2}, Lbuffer/AbstractIoBuffer;->putLong(J)Lbuffer/IoBuffer;

    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public fillAndReset(BI)Lbuffer/IoBuffer;
    .locals 1

    .line 1659
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 1660
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 1663
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->fill(BI)Lbuffer/IoBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1665
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0

    :catchall_0
    move-exception p1

    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1666
    throw p1
.end method

.method public fillAndReset(I)Lbuffer/IoBuffer;
    .locals 1

    .line 1700
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 1701
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 1704
    :try_start_0
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->fill(I)Lbuffer/IoBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1706
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0

    :catchall_0
    move-exception p1

    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1707
    throw p1
.end method

.method public final flip()Lbuffer/IoBuffer;
    .locals 1

    .line 281
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 v0, -0x1

    .line 282
    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0
.end method

.method public final get()B
    .locals 1

    .line 303
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    return v0
.end method

.method public final get(I)B
    .locals 1

    .line 365
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    return p1
.end method

.method public get([B)Lbuffer/IoBuffer;
    .locals 2

    .line 826
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lbuffer/AbstractIoBuffer;->get([BII)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final get([BII)Lbuffer/IoBuffer;
    .locals 1

    .line 379
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final getChar()C
    .locals 1

    .line 443
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getChar()C

    move-result v0

    return v0
.end method

.method public final getChar(I)C
    .locals 1

    .line 453
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getChar(I)C

    move-result p1

    return p1
.end method

.method public final getDouble()D
    .locals 2

    .line 659
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public final getDouble(I)D
    .locals 2

    .line 669
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getEnum(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1717
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getUnsigned(I)S

    move-result p1

    invoke-direct {p0, p2, p1}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public getEnum(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1713
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsigned()S

    move-result v0

    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public getEnumInt(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1733
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getInt(I)I

    move-result p1

    invoke-direct {p0, p2, p1}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public getEnumInt(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1729
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public getEnumSet(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1794
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result p1

    int-to-long v0, p1

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    invoke-direct {p0, p2, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSet(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1790
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    invoke-direct {p0, p1, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetInt(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1810
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getInt(I)I

    move-result p1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-direct {p0, p2, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetInt(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1806
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-direct {p0, p1, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetLong(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1818
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getLong(I)J

    move-result-wide v0

    invoke-direct {p0, p2, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetLong(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1814
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getLong()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetShort(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1802
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getShort(I)S

    move-result p1

    int-to-long v0, p1

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    invoke-direct {p0, p2, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetShort(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/EnumSet<",
            "TE;>;"
        }
    .end annotation

    .line 1798
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getShort()S

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    invoke-direct {p0, p1, v0, v1}, Lbuffer/AbstractIoBuffer;->toEnumSet(Ljava/lang/Class;J)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumShort(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1725
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getUnsignedShort(I)I

    move-result p1

    invoke-direct {p0, p2, p1}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public getEnumShort(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1721
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsignedShort()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->toEnum(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Enum;

    return-object p1
.end method

.method public final getFloat()F
    .locals 1

    .line 635
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public final getFloat(I)F
    .locals 1

    .line 645
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p1

    return p1
.end method

.method public getHexDump()Ljava/lang/String;
    .locals 1

    const v0, 0x7fffffff

    .line 976
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->getHexDump(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHexDump(I)Ljava/lang/String;
    .locals 0

    .line 980
    invoke-static {p0, p1}, Lbuffer/IoBufferHexDumper;->getHexdump(Lbuffer/IoBuffer;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getInt()I
    .locals 1

    .line 491
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public final getInt(I)I
    .locals 1

    .line 597
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    return p1
.end method

.method public final getLong()J
    .locals 2

    .line 611
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getLong(I)J
    .locals 2

    .line 621
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getMediumInt()I
    .locals 5

    .line 850
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v0

    .line 851
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v1

    .line 852
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v2

    .line 853
    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0, v0, v1, v2}, Lbuffer/AbstractIoBuffer;->getMediumInt(BBB)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v2, v1, v0}, Lbuffer/AbstractIoBuffer;->getMediumInt(BBB)I

    move-result v0

    :goto_0
    return v0
.end method

.method public getMediumInt(I)I
    .locals 4

    .line 864
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v0

    add-int/lit8 v1, p1, 0x1

    .line 865
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v1

    add-int/lit8 p1, p1, 0x2

    .line 866
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result p1

    .line 867
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v0, v1, p1}, Lbuffer/AbstractIoBuffer;->getMediumInt(BBB)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, v1, v0}, Lbuffer/AbstractIoBuffer;->getMediumInt(BBB)I

    move-result p1

    :goto_0
    return p1
.end method

.method public getObject()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1446
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->getObject(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getObject(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 1450
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->prefixedDataAvailable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1453
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getInt()I

    move-result v1

    if-le v1, v0, :cond_1

    .line 1457
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v0

    .line 1458
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 1463
    :try_start_0
    new-instance v2, Lbuffer/AbstractIoBuffer$3;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->asInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, p0, v3, p1}, Lbuffer/AbstractIoBuffer$3;-><init>(Lbuffer/AbstractIoBuffer;Ljava/io/InputStream;Ljava/lang/ClassLoader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1497
    :try_start_1
    invoke-virtual {v2}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1503
    :try_start_2
    invoke-virtual {v2}, Ljava/io/ObjectInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1509
    :catch_0
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    return-object p1

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 1499
    :goto_0
    :try_start_3
    new-instance v2, Lbuffer/BufferDataException;

    invoke-direct {v2, p1}, Lbuffer/BufferDataException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    if-eqz v1, :cond_0

    .line 1503
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ObjectInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 1509
    :catch_3
    :cond_0
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1510
    throw p1

    .line 1455
    :cond_1
    new-instance p1, Lbuffer/BufferDataException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Object length should be greater than 4: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lbuffer/BufferDataException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1451
    :cond_2
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1
.end method

.method public getPrefixedString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1259
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->prefixedDataAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 1273
    :cond_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getInt()I

    move-result p1

    goto :goto_0

    .line 1268
    :cond_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsignedShort()I

    move-result v0

    move p1, v0

    goto :goto_0

    .line 1265
    :cond_2
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsigned()S

    move-result p1

    :goto_0
    if-nez p1, :cond_3

    const-string p1, ""

    return-object p1

    .line 1279
    :cond_3
    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-16"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_4

    goto :goto_1

    .line 1281
    :cond_4
    new-instance p1, Lbuffer/BufferDataException;

    const-string p2, "fieldSize is not even for a UTF-16 string."

    invoke-direct {p1, p2}, Lbuffer/BufferDataException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1283
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v0

    .line 1284
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    add-int/2addr v2, p1

    if-lt v0, v2, :cond_9

    .line 1288
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1289
    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 1290
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->averageCharsPerByte()F

    move-result v3

    mul-float p1, p1, v3

    float-to-int p1, p1

    add-int/2addr p1, v1

    .line 1291
    invoke-static {p1}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v3

    .line 1295
    :goto_2
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1296
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {p2, v4, v3, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v4

    goto :goto_3

    .line 1298
    :cond_6
    invoke-virtual {p2, v3}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v4

    .line 1301
    :goto_3
    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1302
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1303
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1304
    invoke-virtual {v3}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1307
    :cond_7
    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1308
    invoke-virtual {v3}, Ljava/nio/CharBuffer;->capacity()I

    move-result v4

    add-int/2addr v4, p1

    invoke-static {v4}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v4

    .line 1309
    invoke-virtual {v3}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    .line 1310
    invoke-virtual {v4, v3}, Ljava/nio/CharBuffer;->put(Ljava/nio/CharBuffer;)Ljava/nio/CharBuffer;

    move-object v3, v4

    goto :goto_2

    .line 1313
    :cond_8
    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_2

    .line 1286
    :cond_9
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1

    .line 1260
    :cond_a
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1
.end method

.method public getPrefixedString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 1255
    invoke-virtual {p0, v0, p1}, Lbuffer/AbstractIoBuffer;->getPrefixedString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getShort()S
    .locals 1

    .line 467
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public final getShort(I)S
    .locals 1

    .line 477
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    return p1
.end method

.method public final getSlice(I)Lbuffer/IoBuffer;
    .locals 4

    if-ltz p1, :cond_1

    .line 730
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 731
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    add-int/2addr v0, p1

    if-lt v1, v0, :cond_0

    .line 736
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 737
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->slice()Lbuffer/IoBuffer;

    move-result-object p1

    .line 738
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 739
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    return-object p1

    .line 734
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "position + length ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is greater "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "than limit ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 728
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getSlice(II)Lbuffer/IoBuffer;
    .locals 3

    if-ltz p2, :cond_2

    .line 705
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 706
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    if-gt p1, v1, :cond_1

    add-int/2addr p2, p1

    if-gt p2, v1, :cond_0

    .line 714
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->clear()Lbuffer/IoBuffer;

    .line 715
    invoke-virtual {p0, p2}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 716
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 717
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->slice()Lbuffer/IoBuffer;

    move-result-object p1

    .line 718
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 719
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p1

    .line 712
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "index + length ("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ") is greater "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "than limit ("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 708
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 703
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1070
    invoke-static {p1}, Lbuffer/AbstractIoBuffer;->checkFieldSize(I)V

    const-string v0, ""

    if-nez p1, :cond_0

    return-object v0

    .line 1073
    :cond_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 1076
    :cond_1
    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-16"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    and-int/lit8 v2, p1, 0x1

    if-nez v2, :cond_2

    goto :goto_0

    .line 1078
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fieldSize is not even."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1080
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    .line 1081
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v3

    add-int/2addr p1, v2

    if-lt v3, p1, :cond_10

    if-nez v1, :cond_7

    move v1, v2

    :goto_1
    if-ge v1, p1, :cond_5

    .line 1088
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    if-ne v1, p1, :cond_6

    .line 1093
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    goto :goto_5

    .line 1095
    :cond_6
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    goto :goto_5

    :cond_7
    move v1, v2

    :goto_3
    if-ge v1, p1, :cond_9

    .line 1098
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v4

    if-nez v4, :cond_8

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p0, v4}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v4

    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    :cond_9
    :goto_4
    if-ne v1, p1, :cond_a

    .line 1103
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    goto :goto_5

    .line 1105
    :cond_a
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1109
    :goto_5
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v1

    if-nez v1, :cond_b

    .line 1110
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1111
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object v0

    .line 1114
    :cond_b
    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 1115
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->averageCharsPerByte()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 1116
    invoke-static {v0}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v4

    .line 1120
    :cond_c
    :goto_6
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 1121
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {p2, v5, v4, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v5

    goto :goto_7

    .line 1123
    :cond_d
    invoke-virtual {p2, v4}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v5

    .line 1126
    :goto_7
    invoke-virtual {v5}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v6

    if-eqz v6, :cond_e

    .line 1127
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1128
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1129
    invoke-virtual {v4}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1132
    :cond_e
    invoke-virtual {v5}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v6

    if-eqz v6, :cond_f

    .line 1133
    invoke-virtual {v4}, Ljava/nio/CharBuffer;->capacity()I

    move-result v5

    add-int/2addr v5, v0

    invoke-static {v5}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v5

    .line 1134
    invoke-virtual {v4}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    .line 1135
    invoke-virtual {v5, v4}, Ljava/nio/CharBuffer;->put(Ljava/nio/CharBuffer;)Ljava/nio/CharBuffer;

    move-object v4, v5

    goto :goto_6

    .line 1137
    :cond_f
    invoke-virtual {v5}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1138
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1139
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1140
    invoke-virtual {v5}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_6

    .line 1084
    :cond_10
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1
.end method

.method public getString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 984
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 987
    :cond_0
    invoke-virtual {p1}, Ljava/nio/charset/CharsetDecoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-16"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 988
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    .line 989
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v0, :cond_3

    .line 994
    invoke-virtual {p0, v5}, Lbuffer/AbstractIoBuffer;->indexOf(B)I

    move-result v0

    if-gez v0, :cond_2

    move v0, v3

    :cond_1
    :goto_0
    move v7, v0

    goto :goto_5

    :cond_2
    add-int/lit8 v4, v0, 0x1

    :goto_1
    move v7, v4

    goto :goto_5

    :cond_3
    move v0, v2

    .line 1005
    :cond_4
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v7

    if-nez v7, :cond_5

    const/4 v7, 0x1

    goto :goto_2

    :cond_5
    const/4 v7, 0x0

    :goto_2
    add-int/lit8 v0, v0, 0x1

    if-lt v0, v3, :cond_6

    goto :goto_3

    .line 1011
    :cond_6
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v8

    if-eqz v8, :cond_7

    add-int/lit8 v0, v0, 0x1

    if-lt v0, v3, :cond_4

    :goto_3
    const/4 v0, -0x1

    goto :goto_4

    :cond_7
    if-eqz v7, :cond_4

    sub-int/2addr v0, v6

    :goto_4
    if-gez v0, :cond_8

    sub-int v0, v3, v2

    and-int/lit8 v0, v0, -0x2

    add-int/2addr v0, v2

    goto :goto_0

    :cond_8
    add-int/lit8 v4, v0, 0x2

    if-gt v4, v3, :cond_1

    goto :goto_1

    :goto_5
    if-ne v2, v0, :cond_9

    .line 1032
    invoke-virtual {p0, v7}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object v1

    .line 1035
    :cond_9
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1036
    invoke-virtual {p1}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 1037
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/nio/charset/CharsetDecoder;->averageCharsPerByte()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    add-int/lit8 v8, v0, 0x1

    .line 1038
    invoke-static {v8}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 1042
    :cond_a
    :goto_6
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1043
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {p1, v1, v0, v6}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v1

    goto :goto_7

    .line 1045
    :cond_b
    invoke-virtual {p1, v0}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v1

    .line 1048
    :goto_7
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 1049
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1050
    invoke-virtual {p0, v7}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1051
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1054
    :cond_c
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1055
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->capacity()I

    move-result v1

    add-int/2addr v1, v8

    invoke-static {v1}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v1

    .line 1056
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    .line 1057
    invoke-virtual {v1, v0}, Ljava/nio/CharBuffer;->put(Ljava/nio/CharBuffer;)Ljava/nio/CharBuffer;

    move-object v0, v1

    goto :goto_6

    .line 1059
    :cond_d
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1060
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1061
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1062
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_6
.end method

.method public final getUnsigned()S
    .locals 1

    .line 307
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0
.end method

.method public final getUnsigned(I)S
    .locals 0

    .line 369
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-short p1, p1

    return p1
.end method

.method public getUnsignedInt()J
    .locals 4

    .line 846
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getUnsignedInt(I)J
    .locals 4

    .line 913
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getInt(I)I

    move-result p1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getUnsignedMediumInt()I
    .locals 5

    .line 857
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsigned()S

    move-result v0

    .line 858
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsigned()S

    move-result v1

    .line 859
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getUnsigned()S

    move-result v2

    .line 860
    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    or-int/2addr v0, v2

    goto :goto_0

    :cond_0
    shl-int/lit8 v2, v2, 0x10

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public getUnsignedMediumInt(I)I
    .locals 4

    .line 871
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getUnsigned(I)S

    move-result v0

    add-int/lit8 v1, p1, 0x1

    .line 872
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->getUnsigned(I)S

    move-result v1

    add-int/lit8 p1, p1, 0x2

    .line 873
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getUnsigned(I)S

    move-result p1

    .line 874
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    or-int/2addr p1, v0

    goto :goto_0

    :cond_0
    shl-int/lit8 p1, p1, 0x10

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p1, v1

    or-int/2addr p1, v0

    :goto_0
    return p1
.end method

.method public getUnsignedShort()I
    .locals 2

    .line 838
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getUnsignedShort(I)I
    .locals 1

    .line 842
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->getShort(I)S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    return p1
.end method

.method public final hasRemaining()Z
    .locals 2

    .line 298
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-le v1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 749
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 751
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ge v1, v0, :cond_0

    return v2

    :cond_0
    mul-int/lit8 v2, v2, 0x1f

    .line 752
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method

.method public indexOf(B)I
    .locals 5

    .line 1593
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1594
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->arrayOffset()I

    move-result v0

    .line 1595
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v1

    add-int/2addr v1, v0

    .line 1596
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v2

    add-int/2addr v2, v0

    .line 1597
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->array()[B

    move-result-object v3

    :goto_0
    if-lt v1, v2, :cond_0

    goto :goto_2

    .line 1600
    :cond_0
    aget-byte v4, v3, v1

    if-ne v4, p1, :cond_1

    sub-int/2addr v1, v0

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1605
    :cond_2
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 1606
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    :goto_1
    if-lt v0, v1, :cond_3

    :goto_2
    const/4 p1, -0x1

    return p1

    .line 1609
    :cond_3
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->get(I)B

    move-result v2

    if-ne v2, p1, :cond_4

    return v0

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public final isAutoExpand()Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->autoExpand:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isAutoShrink()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->autoShrink:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isDerived()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->derived:Z

    return v0
.end method

.method public final isDirect()Z
    .locals 1

    .line 60
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    return v0
.end method

.method public final isReadOnly()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v0

    return v0
.end method

.method public final limit()I
    .locals 1

    .line 235
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    return v0
.end method

.method public final limit(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 239
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 240
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 241
    iget v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    if-le v0, p1, :cond_0

    const/4 p1, -0x1

    .line 242
    iput p1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    :cond_0
    return-object p0
.end method

.method public final mark()Lbuffer/IoBuffer;
    .locals 1

    .line 249
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 251
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0
.end method

.method public final markValue()I
    .locals 1

    .line 256
    iget v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return v0
.end method

.method public final minimumCapacity()I
    .locals 1

    .line 70
    iget v0, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    return v0
.end method

.method public final minimumCapacity(I)Lbuffer/IoBuffer;
    .locals 3

    if-ltz p1, :cond_0

    .line 77
    iput p1, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    return-object p0

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "minimumCapacity: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;
    .locals 1

    .line 438
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final order()Ljava/nio/ByteOrder;
    .locals 1

    .line 434
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    return-object v0
.end method

.method public final position()I
    .locals 1

    .line 221
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    return v0
.end method

.method public final position(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 225
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 226
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 227
    iget v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    if-le v0, p1, :cond_0

    const/4 p1, -0x1

    .line 228
    iput p1, p0, Lbuffer/AbstractIoBuffer;->mark:I

    :cond_0
    return-object p0
.end method

.method public prefixedDataAvailable(I)Z
    .locals 1

    const v0, 0x7fffffff

    .line 1559
    invoke-virtual {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->prefixedDataAvailable(II)Z

    move-result p1

    return p1
.end method

.method public prefixedDataAvailable(II)Z
    .locals 3

    .line 1563
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    if-ge v0, p1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-ne p1, v2, :cond_1

    .line 1578
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->getInt(I)I

    move-result v2

    goto :goto_0

    .line 1576
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "prefixLength: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1572
    :cond_2
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->getUnsignedShort(I)I

    move-result v2

    goto :goto_0

    .line 1569
    :cond_3
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->getUnsigned(I)S

    move-result v2

    :goto_0
    if-ltz v2, :cond_5

    if-gt v2, p2, :cond_5

    .line 1582
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result p2

    sub-int/2addr p2, p1

    if-lt p2, v2, :cond_4

    return v0

    :cond_4
    return v1

    .line 1584
    :cond_5
    new-instance p1, Lbuffer/BufferDataException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "dataLength: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lbuffer/BufferDataException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final put(B)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 311
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 312
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final put(IB)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 373
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 374
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public put(Lbuffer/IoBuffer;)Lbuffer/IoBuffer;
    .locals 0

    .line 830
    invoke-virtual {p1}, Lbuffer/IoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->put(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final put(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 384
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 385
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public put([B)Lbuffer/IoBuffer;
    .locals 2

    .line 834
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lbuffer/AbstractIoBuffer;->put([BII)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final put([BII)Lbuffer/IoBuffer;
    .locals 1

    .line 390
    invoke-direct {p0, p3}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 391
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putChar(C)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 447
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 448
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putChar(C)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putChar(IC)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 457
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 458
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putChar(IC)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putDouble(D)Lbuffer/IoBuffer;
    .locals 1

    const/16 v0, 0x8

    .line 663
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 664
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putDouble(ID)Lbuffer/IoBuffer;
    .locals 1

    const/16 v0, 0x8

    .line 673
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 674
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->putDouble(ID)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putEnum(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1745
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 1748
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    int-to-byte p2, p2

    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1746
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "byte"

    invoke-direct {p0, p2, v0}, Lbuffer/AbstractIoBuffer;->enumConversionErrorMessage(Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putEnum(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1737
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 1740
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1738
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "byte"

    invoke-direct {p0, p1, v1}, Lbuffer/AbstractIoBuffer;->enumConversionErrorMessage(Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public putEnumInt(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1773
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->putInt(II)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putEnumInt(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1769
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putEnumSet(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1849
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide/16 v2, -0x100

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p2, v0

    int-to-byte p2, p2

    .line 1853
    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1851
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The enum set is too large to fit in a byte: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putEnumSet(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1840
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide/16 v2, -0x100

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p1, v0

    int-to-byte p1, p1

    .line 1844
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1842
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The enum set is too large to fit in a byte: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public putEnumSetInt(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1885
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide v2, -0x100000000L

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p2, v0

    .line 1889
    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->putInt(II)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1887
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The enum set is too large to fit in an int: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putEnumSetInt(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1876
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide v2, -0x100000000L

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p1, v0

    .line 1880
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1878
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The enum set is too large to fit in an int: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public putEnumSetLong(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1898
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lbuffer/AbstractIoBuffer;->putLong(IJ)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putEnumSetLong(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1894
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lbuffer/AbstractIoBuffer;->putLong(J)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putEnumSetShort(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1867
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide/32 v2, -0x10000

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p2, v0

    int-to-short p2, p2

    .line 1871
    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->putShort(IS)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1869
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The enum set is too large to fit in a short: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putEnumSetShort(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/util/Set<",
            "TE;>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1858
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->toLong(Ljava/util/Set;)J

    move-result-wide v0

    const-wide/32 v2, -0x10000

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    long-to-int p1, v0

    int-to-short p1, p1

    .line 1862
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->putShort(S)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1860
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The enum set is too large to fit in a short: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public putEnumShort(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1761
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 1764
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    int-to-short p2, p2

    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->putShort(IS)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1762
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "short"

    invoke-direct {p0, p2, v0}, Lbuffer/AbstractIoBuffer;->enumConversionErrorMessage(Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putEnumShort(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 1753
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 1756
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->putShort(S)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1

    .line 1754
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "short"

    invoke-direct {p0, p1, v1}, Lbuffer/AbstractIoBuffer;->enumConversionErrorMessage(Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final putFloat(F)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 639
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 640
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putFloat(IF)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 649
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 650
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putFloat(IF)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putInt(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 495
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 496
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putInt(II)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 601
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 602
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putLong(IJ)Lbuffer/IoBuffer;
    .locals 1

    const/16 v0, 0x8

    .line 625
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 626
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putLong(J)Lbuffer/IoBuffer;
    .locals 1

    const/16 v0, 0x8

    .line 615
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 616
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putMediumInt(I)Lbuffer/IoBuffer;
    .locals 4

    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    int-to-byte p1, p1

    .line 890
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 891
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    goto :goto_0

    .line 893
    :cond_0
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    :goto_0
    return-object p0
.end method

.method public putMediumInt(II)Lbuffer/IoBuffer;
    .locals 4

    shr-int/lit8 v0, p2, 0x10

    int-to-byte v0, v0

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    int-to-byte p2, p2

    .line 903
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 904
    invoke-virtual {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object v0

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v0, v2, v1}, Lbuffer/IoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object v0

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->put(IB)Lbuffer/IoBuffer;

    goto :goto_0

    .line 906
    :cond_0
    invoke-virtual {p0, p1, p2}, Lbuffer/AbstractIoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object p2

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p2, v2, v1}, Lbuffer/IoBuffer;->put(IB)Lbuffer/IoBuffer;

    move-result-object p2

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p2, p1, v0}, Lbuffer/IoBuffer;->put(IB)Lbuffer/IoBuffer;

    :goto_0
    return-object p0
.end method

.method public putObject(Ljava/lang/Object;)Lbuffer/IoBuffer;
    .locals 5

    .line 1518
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    const/4 v1, 0x4

    .line 1519
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->skip(I)Lbuffer/IoBuffer;

    const/4 v2, 0x0

    .line 1523
    :try_start_0
    new-instance v3, Lbuffer/AbstractIoBuffer$4;

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->asOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lbuffer/AbstractIoBuffer$4;-><init>(Lbuffer/AbstractIoBuffer;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1536
    :try_start_1
    invoke-virtual {v3, p1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 1537
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1543
    :try_start_2
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1551
    :catch_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result p1

    .line 1552
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    sub-int v0, p1, v0

    sub-int/2addr v0, v1

    .line 1553
    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1554
    invoke-virtual {p0, p1}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0

    :catchall_0
    move-exception p1

    move-object v2, v3

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v2, v3

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 1539
    :goto_0
    :try_start_3
    new-instance v0, Lbuffer/BufferDataException;

    invoke-direct {v0, p1}, Lbuffer/BufferDataException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    if-eqz v2, :cond_0

    .line 1543
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 1549
    :catch_3
    :cond_0
    throw p1
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;IIBLjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p5

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v1, v6, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    const v7, 0x7fffffff

    goto :goto_0

    .line 1345
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "prefixLength: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    const v7, 0xffff

    goto :goto_0

    :cond_2
    const/16 v7, 0xff

    .line 1350
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v8

    const-string v9, "The specified string is too long."

    if-gt v8, v7, :cond_14

    .line 1352
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v8

    const/4 v10, 0x0

    if-nez v8, :cond_6

    if-eq v1, v6, :cond_5

    if-eq v1, v5, :cond_4

    if-eq v1, v4, :cond_3

    goto :goto_1

    .line 1363
    :cond_3
    invoke-virtual {v0, v10}, Lbuffer/AbstractIoBuffer;->putInt(I)Lbuffer/IoBuffer;

    goto :goto_1

    .line 1358
    :cond_4
    invoke-virtual {v0, v10}, Lbuffer/AbstractIoBuffer;->putShort(S)Lbuffer/IoBuffer;

    goto :goto_1

    .line 1355
    :cond_5
    invoke-virtual {v0, v10}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    :goto_1
    return-object v0

    :cond_6
    if-eqz v2, :cond_9

    if-eq v2, v6, :cond_9

    if-eq v2, v5, :cond_8

    if-ne v2, v4, :cond_7

    const/4 v8, 0x3

    goto :goto_2

    .line 1379
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "padding: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    const/4 v8, 0x1

    goto :goto_2

    :cond_9
    const/4 v8, 0x0

    .line 1384
    :goto_2
    invoke-static/range {p1 .. p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object v11

    .line 1385
    invoke-virtual {v0, v1}, Lbuffer/AbstractIoBuffer;->skip(I)Lbuffer/IoBuffer;

    .line 1386
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v12

    .line 1387
    invoke-virtual/range {p5 .. p5}, Ljava/nio/charset/CharsetEncoder;->reset()Ljava/nio/charset/CharsetEncoder;

    const/4 v13, 0x0

    .line 1392
    :goto_3
    invoke-virtual {v11}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result v14

    if-eqz v14, :cond_a

    .line 1393
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v14

    invoke-virtual {v3, v11, v14, v6}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v14

    goto :goto_4

    .line 1395
    :cond_a
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/nio/charset/CharsetEncoder;->flush(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v14

    .line 1398
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v15

    sub-int/2addr v15, v12

    if-gt v15, v7, :cond_13

    .line 1402
    invoke-virtual {v14}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v15

    if-eqz v15, :cond_e

    .line 1403
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v3

    sub-int/2addr v3, v12

    and-int/2addr v3, v8

    sub-int/2addr v2, v3

    move/from16 v15, p4

    invoke-virtual {v0, v15, v2}, Lbuffer/AbstractIoBuffer;->fill(BI)Lbuffer/IoBuffer;

    .line 1404
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    sub-int/2addr v2, v12

    if-eq v1, v6, :cond_d

    if-eq v1, v5, :cond_c

    if-eq v1, v4, :cond_b

    goto :goto_5

    :cond_b
    sub-int/2addr v12, v4

    .line 1415
    invoke-virtual {v0, v12, v2}, Lbuffer/AbstractIoBuffer;->putInt(II)Lbuffer/IoBuffer;

    goto :goto_5

    :cond_c
    sub-int/2addr v12, v5

    int-to-short v1, v2

    .line 1410
    invoke-virtual {v0, v12, v1}, Lbuffer/AbstractIoBuffer;->putShort(IS)Lbuffer/IoBuffer;

    goto :goto_5

    :cond_d
    sub-int/2addr v12, v6

    int-to-byte v1, v2

    .line 1407
    invoke-virtual {v0, v12, v1}, Lbuffer/AbstractIoBuffer;->put(IB)Lbuffer/IoBuffer;

    :goto_5
    return-object v0

    :cond_e
    move/from16 v15, p4

    .line 1421
    invoke-virtual {v14}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v16

    if-eqz v16, :cond_12

    .line 1422
    invoke-virtual/range {p0 .. p0}, Lbuffer/AbstractIoBuffer;->isAutoExpand()Z

    move-result v16

    if-eqz v16, :cond_11

    if-eqz v13, :cond_10

    if-ne v13, v6, :cond_f

    .line 1429
    invoke-virtual {v11}, Ljava/nio/CharBuffer;->remaining()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual/range {p5 .. p5}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v16

    mul-float v14, v14, v16

    float-to-double v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-direct {v0, v4}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    add-int/lit8 v13, v13, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x2

    goto :goto_3

    .line 1433
    :cond_f
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Expanded by "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/nio/CharBuffer;->remaining()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual/range {p5 .. p5}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v3

    mul-float v4, v4, v3

    float-to-double v3, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " but that wasn\'t enough for \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_10
    move-object/from16 v4, p1

    .line 1425
    invoke-virtual {v11}, Ljava/nio/CharBuffer;->remaining()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p5 .. p5}, Ljava/nio/charset/CharsetEncoder;->averageBytesPerChar()F

    move-result v14

    mul-float v5, v5, v14

    move/from16 v17, v7

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-direct {v0, v5}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    :cond_11
    move-object/from16 v4, p1

    move/from16 v17, v7

    goto :goto_6

    :cond_12
    move-object/from16 v4, p1

    move/from16 v17, v7

    const/4 v13, 0x0

    .line 1440
    :goto_6
    invoke-virtual {v14}, Ljava/nio/charset/CoderResult;->throwException()V

    :goto_7
    move/from16 v7, v17

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x1

    goto/16 :goto_3

    .line 1399
    :cond_13
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1351
    :cond_14
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    .line 1331
    invoke-virtual/range {v0 .. v5}, Lbuffer/AbstractIoBuffer;->putPrefixedString(Ljava/lang/CharSequence;IIBLjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1327
    invoke-virtual {p0, p1, p2, v0, p3}, Lbuffer/AbstractIoBuffer;->putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 1323
    invoke-virtual {p0, p1, v0, v1, p2}, Lbuffer/AbstractIoBuffer;->putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final putShort(IS)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 481
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 482
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putShort(S)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 471
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 472
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1196
    invoke-static {p2}, Lbuffer/AbstractIoBuffer;->checkFieldSize(I)V

    if-nez p2, :cond_0

    return-object p0

    .line 1200
    :cond_0
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 1201
    invoke-virtual {p3}, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-16"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    and-int/lit8 v1, p2, 0x1

    if-nez v1, :cond_1

    goto :goto_0

    .line 1203
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fieldSize is not even."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1205
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    .line 1206
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v2

    add-int/2addr v2, p2

    if-lt v1, v2, :cond_a

    .line 1209
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 v3, 0x0

    if-nez p2, :cond_4

    if-nez v0, :cond_3

    .line 1211
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    goto :goto_1

    .line 1213
    :cond_3
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1214
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1217
    :goto_1
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0

    .line 1220
    :cond_4
    invoke-static {p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p1

    .line 1221
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1222
    invoke-virtual {p3}, Ljava/nio/charset/CharsetEncoder;->reset()Ljava/nio/charset/CharsetEncoder;

    .line 1226
    :goto_2
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 1227
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p2

    const/4 v4, 0x1

    invoke-virtual {p3, p1, p2, v4}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object p2

    goto :goto_3

    .line 1229
    :cond_5
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/nio/charset/CharsetEncoder;->flush(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object p2

    .line 1232
    :goto_3
    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    .line 1247
    :cond_6
    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_2

    .line 1233
    :cond_7
    :goto_4
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 1234
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result p1

    if-ge p1, v2, :cond_9

    if-nez v0, :cond_8

    .line 1236
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    goto :goto_5

    .line 1238
    :cond_8
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1239
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1243
    :cond_9
    :goto_5
    invoke-virtual {p0, v2}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0

    .line 1208
    :cond_a
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1
.end method

.method public putString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1150
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 1153
    :cond_0
    invoke-static {p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 1154
    invoke-virtual {p2}, Ljava/nio/charset/CharsetEncoder;->reset()Ljava/nio/charset/CharsetEncoder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1160
    :goto_0
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 1161
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p2, v0, v3, v4}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v3

    goto :goto_1

    .line 1163
    :cond_1
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/nio/charset/CharsetEncoder;->flush(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v3

    .line 1166
    :goto_1
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v5

    if-eqz v5, :cond_2

    return-object p0

    .line 1170
    :cond_2
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1171
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isAutoExpand()Z

    move-result v5

    if-eqz v5, :cond_6

    if-eqz v2, :cond_4

    if-ne v2, v4, :cond_3

    .line 1178
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->remaining()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v4

    mul-float v3, v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-direct {p0, v3}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    goto :goto_2

    .line 1182
    :cond_3
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Expanded by "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->remaining()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result p2

    mul-float v0, v0, p2

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p2, v3

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " but that wasn\'t enough for \'"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1174
    :cond_4
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->remaining()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2}, Ljava/nio/charset/CharsetEncoder;->averageBytesPerChar()F

    move-result v4

    mul-float v3, v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-direct {p0, v3}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    const/4 v2, 0x0

    .line 1189
    :cond_6
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->throwException()V

    goto/16 :goto_0
.end method

.method public putUnsigned(B)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 317
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 318
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 341
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 342
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(IB)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 323
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 324
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(II)Lbuffer/IoBuffer;
    .locals 5

    const/4 v0, 0x1

    .line 347
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 348
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    int-to-long v1, p2

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    long-to-int p2, v1

    int-to-byte p2, p2

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(IJ)Lbuffer/IoBuffer;
    .locals 3

    const/4 v0, 0x1

    .line 359
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 360
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide/16 v1, 0xff

    and-long/2addr p2, v1

    long-to-int p3, p2

    int-to-byte p2, p3

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(IS)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 335
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 336
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(J)Lbuffer/IoBuffer;
    .locals 3

    const/4 v0, 0x1

    .line 353
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 354
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide/16 v1, 0xff

    and-long/2addr p1, v1

    long-to-int p2, p1

    int-to-byte p1, p2

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putUnsigned(S)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 329
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 330
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(B)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 501
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 502
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 525
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 526
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(IB)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 507
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 508
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p2, p2, 0xff

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(II)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x4

    .line 531
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 532
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(IJ)Lbuffer/IoBuffer;
    .locals 3

    const/4 v0, 0x4

    .line 543
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 544
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide v1, 0xffffffffL

    and-long/2addr p2, v1

    long-to-int p3, p2

    invoke-virtual {v0, p1, p3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(IS)Lbuffer/IoBuffer;
    .locals 2

    const/4 v0, 0x4

    .line 519
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 520
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const v1, 0xffff

    and-int/2addr p2, v1

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(J)Lbuffer/IoBuffer;
    .locals 3

    const/4 v0, 0x4

    .line 537
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 538
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide/16 v1, -0x1

    and-long/2addr p1, v1

    long-to-int p2, p1

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedInt(S)Lbuffer/IoBuffer;
    .locals 2

    const/4 v0, 0x4

    .line 513
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 514
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    const v1, 0xffff

    and-int/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(B)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 549
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 550
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p1, p1, 0xff

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(I)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 573
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 574
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(IB)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 555
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 556
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    and-int/lit16 p2, p2, 0xff

    int-to-short p2, p2

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(II)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 579
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 580
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    int-to-short p2, p2

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(IJ)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 591
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 592
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    long-to-int p3, p2

    int-to-short p2, p3

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(IS)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 567
    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(II)Lbuffer/IoBuffer;

    .line 568
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(J)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 585
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 586
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    long-to-int p2, p1

    int-to-short p1, p2

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final putUnsignedShort(S)Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x2

    .line 561
    invoke-direct {p0, v0}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 562
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final remaining()I
    .locals 2

    .line 293
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 294
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr v1, v0

    return v1
.end method

.method public final reset()Lbuffer/IoBuffer;
    .locals 1

    .line 260
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    return-object p0
.end method

.method public final rewind()Lbuffer/IoBuffer;
    .locals 1

    .line 287
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    const/4 v0, -0x1

    .line 288
    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0
.end method

.method public final setAutoExpand(Z)Lbuffer/IoBuffer;
    .locals 1

    .line 126
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_0

    .line 129
    iput-boolean p1, p0, Lbuffer/AbstractIoBuffer;->autoExpand:Z

    return-object p0

    .line 127
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Derived buffers and their parent can\'t be expanded."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setAutoShrink(Z)Lbuffer/IoBuffer;
    .locals 1

    .line 135
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_0

    .line 138
    iput-boolean p1, p0, Lbuffer/AbstractIoBuffer;->autoShrink:Z

    return-object p0

    .line 136
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Derived buffers and their parent can\'t be shrinked."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final shrink()Lbuffer/IoBuffer;
    .locals 7

    .line 180
    iget-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    if-eqz v0, :cond_4

    .line 183
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    .line 184
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->capacity()I

    move-result v1

    .line 185
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v2

    if-ne v1, v2, :cond_0

    return-object p0

    .line 190
    :cond_0
    iget v3, p0, Lbuffer/AbstractIoBuffer;->minimumCapacity:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v4, v1

    :cond_1
    ushr-int/lit8 v5, v4, 0x1

    if-ge v5, v3, :cond_2

    goto :goto_0

    :cond_2
    move v4, v5

    if-nez v3, :cond_1

    .line 199
    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ne v3, v1, :cond_3

    return-object p0

    .line 203
    :cond_3
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v1

    .line 204
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 205
    invoke-static {}, Lbuffer/AbstractIoBuffer;->getAllocator()Lbuffer/IoBufferAllocator;

    move-result-object v5

    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isDirect()Z

    move-result v6

    invoke-interface {v5, v3, v6}, Lbuffer/IoBufferAllocator;->allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/4 v5, 0x0

    .line 206
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 207
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 208
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 209
    invoke-virtual {p0, v3}, Lbuffer/AbstractIoBuffer;->buf(Ljava/nio/ByteBuffer;)V

    .line 210
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 211
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 212
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v0, -0x1

    .line 213
    iput v0, p0, Lbuffer/AbstractIoBuffer;->mark:I

    return-object p0

    .line 181
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Derived buffers and their parent can\'t be expanded."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(I)Lbuffer/IoBuffer;
    .locals 1

    .line 1619
    invoke-direct {p0, p1}, Lbuffer/AbstractIoBuffer;->autoExpand(I)Lbuffer/IoBuffer;

    .line 1620
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->position(I)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final slice()Lbuffer/IoBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 697
    iput-boolean v0, p0, Lbuffer/AbstractIoBuffer;->recapacityAllowed:Z

    .line 698
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->slice0()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected abstract slice0()Lbuffer/IoBuffer;
.end method

.method public final sweep()Lbuffer/IoBuffer;
    .locals 1

    .line 271
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->clear()Lbuffer/IoBuffer;

    .line 272
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, v0}, Lbuffer/AbstractIoBuffer;->fillAndReset(I)Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final sweep(B)Lbuffer/IoBuffer;
    .locals 1

    .line 276
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->clear()Lbuffer/IoBuffer;

    .line 277
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lbuffer/AbstractIoBuffer;->fillAndReset(BI)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 807
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->isDirect()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "DirectBuffer"

    .line 808
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "HeapBuffer"

    .line 810
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const-string v1, "[pos="

    .line 813
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 814
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->position()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lim="

    .line 815
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 816
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->limit()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cap="

    .line 817
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 818
    invoke-virtual {p0}, Lbuffer/AbstractIoBuffer;->capacity()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    .line 819
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x10

    .line 820
    invoke-virtual {p0, v1}, Lbuffer/AbstractIoBuffer;->getHexDump(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    .line 821
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 822
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
