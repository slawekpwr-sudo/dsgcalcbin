.class public abstract Lbuffer/IoBuffer;
.super Ljava/lang/Object;
.source "IoBuffer.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lbuffer/IoBuffer;",
        ">;"
    }
.end annotation


# static fields
.field private static allocator:Lbuffer/IoBufferAllocator;

.field private static useDirectBuffer:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lbuffer/SimpleBufferAllocator;

    invoke-direct {v0}, Lbuffer/SimpleBufferAllocator;-><init>()V

    sput-object v0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    const/4 v0, 0x0

    .line 25
    sput-boolean v0, Lbuffer/IoBuffer;->useDirectBuffer:Z

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allocate(I)Lbuffer/IoBuffer;
    .locals 1

    .line 53
    sget-boolean v0, Lbuffer/IoBuffer;->useDirectBuffer:Z

    invoke-static {p0, v0}, Lbuffer/IoBuffer;->allocate(IZ)Lbuffer/IoBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static allocate(IZ)Lbuffer/IoBuffer;
    .locals 2

    if-ltz p0, :cond_0

    .line 60
    sget-object v0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    invoke-interface {v0, p0, p1}, Lbuffer/IoBufferAllocator;->allocate(IZ)Lbuffer/IoBuffer;

    move-result-object p0

    return-object p0

    .line 58
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capacity: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getAllocator()Lbuffer/IoBufferAllocator;
    .locals 1

    .line 28
    sget-object v0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    return-object v0
.end method

.method public static isUseDirectBuffer()Z
    .locals 1

    .line 45
    sget-boolean v0, Lbuffer/IoBuffer;->useDirectBuffer:Z

    return v0
.end method

.method protected static normalizeCapacity(I)I
    .locals 2

    const v0, 0x7fffffff

    if-gez p0, :cond_0

    return v0

    .line 80
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v1

    if-ge v1, p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    shl-int p0, v1, p0

    if-gez p0, :cond_2

    const p0, 0x7fffffff

    :cond_2
    return p0
.end method

.method public static setAllocator(Lbuffer/IoBufferAllocator;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 35
    sget-object v0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    .line 36
    sput-object p0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    if-eqz v0, :cond_0

    .line 38
    invoke-interface {v0}, Lbuffer/IoBufferAllocator;->dispose()V

    :cond_0
    return-void

    .line 33
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "allocator"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setUseDirectBuffer(Z)V
    .locals 0

    return-void
.end method

.method public static wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 65
    sget-object v0, Lbuffer/IoBuffer;->allocator:Lbuffer/IoBufferAllocator;

    invoke-interface {v0, p0}, Lbuffer/IoBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static wrap([B)Lbuffer/IoBuffer;
    .locals 0

    .line 69
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lbuffer/IoBuffer;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static wrap([BII)Lbuffer/IoBuffer;
    .locals 0

    .line 73
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lbuffer/IoBuffer;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract array()[B
.end method

.method public abstract arrayOffset()I
.end method

.method public abstract asCharBuffer()Ljava/nio/CharBuffer;
.end method

.method public abstract asDoubleBuffer()Ljava/nio/DoubleBuffer;
.end method

.method public abstract asFloatBuffer()Ljava/nio/FloatBuffer;
.end method

.method public abstract asInputStream()Ljava/io/InputStream;
.end method

.method public abstract asIntBuffer()Ljava/nio/IntBuffer;
.end method

.method public abstract asLongBuffer()Ljava/nio/LongBuffer;
.end method

.method public abstract asOutputStream()Ljava/io/OutputStream;
.end method

.method public abstract asReadOnlyBuffer()Lbuffer/IoBuffer;
.end method

.method public abstract asShortBuffer()Ljava/nio/ShortBuffer;
.end method

.method public abstract buf()Ljava/nio/ByteBuffer;
.end method

.method public abstract capacity()I
.end method

.method public abstract capacity(I)Lbuffer/IoBuffer;
.end method

.method public abstract clear()Lbuffer/IoBuffer;
.end method

.method public abstract compact()Lbuffer/IoBuffer;
.end method

.method public abstract duplicate()Lbuffer/IoBuffer;
.end method

.method public abstract expand(I)Lbuffer/IoBuffer;
.end method

.method public abstract expand(II)Lbuffer/IoBuffer;
.end method

.method public abstract fill(BI)Lbuffer/IoBuffer;
.end method

.method public abstract fill(I)Lbuffer/IoBuffer;
.end method

.method public abstract fillAndReset(BI)Lbuffer/IoBuffer;
.end method

.method public abstract fillAndReset(I)Lbuffer/IoBuffer;
.end method

.method public abstract flip()Lbuffer/IoBuffer;
.end method

.method public abstract free()V
.end method

.method public abstract get()B
.end method

.method public abstract get(I)B
.end method

.method public abstract get([B)Lbuffer/IoBuffer;
.end method

.method public abstract get([BII)Lbuffer/IoBuffer;
.end method

.method public abstract getChar()C
.end method

.method public abstract getChar(I)C
.end method

.method public abstract getDouble()D
.end method

.method public abstract getDouble(I)D
.end method

.method public abstract getEnum(ILjava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getEnum(Ljava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getEnumInt(ILjava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getEnumInt(Ljava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getEnumSet(ILjava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSet(Ljava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetInt(ILjava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetInt(Ljava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetLong(ILjava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetLong(Ljava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetShort(ILjava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumSetShort(Ljava/lang/Class;)Ljava/util/EnumSet;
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
.end method

.method public abstract getEnumShort(ILjava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getEnumShort(Ljava/lang/Class;)Ljava/lang/Enum;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract getFloat()F
.end method

.method public abstract getFloat(I)F
.end method

.method public abstract getHexDump()Ljava/lang/String;
.end method

.method public abstract getHexDump(I)Ljava/lang/String;
.end method

.method public abstract getInt()I
.end method

.method public abstract getInt(I)I
.end method

.method public abstract getLong()J
.end method

.method public abstract getLong(I)J
.end method

.method public abstract getMediumInt()I
.end method

.method public abstract getMediumInt(I)I
.end method

.method public abstract getObject()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation
.end method

.method public abstract getObject(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation
.end method

.method public abstract getPrefixedString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract getPrefixedString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract getShort()S
.end method

.method public abstract getShort(I)S
.end method

.method public abstract getSlice(I)Lbuffer/IoBuffer;
.end method

.method public abstract getSlice(II)Lbuffer/IoBuffer;
.end method

.method public abstract getString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract getString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract getUnsigned()S
.end method

.method public abstract getUnsigned(I)S
.end method

.method public abstract getUnsignedInt()J
.end method

.method public abstract getUnsignedInt(I)J
.end method

.method public abstract getUnsignedMediumInt()I
.end method

.method public abstract getUnsignedMediumInt(I)I
.end method

.method public abstract getUnsignedShort()I
.end method

.method public abstract getUnsignedShort(I)I
.end method

.method public abstract hasArray()Z
.end method

.method public abstract hasRemaining()Z
.end method

.method public abstract indexOf(B)I
.end method

.method public abstract isAutoExpand()Z
.end method

.method public abstract isAutoShrink()Z
.end method

.method public abstract isDerived()Z
.end method

.method public abstract isDirect()Z
.end method

.method public abstract isReadOnly()Z
.end method

.method public abstract limit()I
.end method

.method public abstract limit(I)Lbuffer/IoBuffer;
.end method

.method public abstract mark()Lbuffer/IoBuffer;
.end method

.method public abstract markValue()I
.end method

.method public abstract minimumCapacity()I
.end method

.method public abstract minimumCapacity(I)Lbuffer/IoBuffer;
.end method

.method public abstract order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;
.end method

.method public abstract order()Ljava/nio/ByteOrder;
.end method

.method public abstract position()I
.end method

.method public abstract position(I)Lbuffer/IoBuffer;
.end method

.method public abstract prefixedDataAvailable(I)Z
.end method

.method public abstract prefixedDataAvailable(II)Z
.end method

.method public abstract put(B)Lbuffer/IoBuffer;
.end method

.method public abstract put(IB)Lbuffer/IoBuffer;
.end method

.method public abstract put(Lbuffer/IoBuffer;)Lbuffer/IoBuffer;
.end method

.method public abstract put(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
.end method

.method public abstract put([B)Lbuffer/IoBuffer;
.end method

.method public abstract put([BII)Lbuffer/IoBuffer;
.end method

.method public abstract putChar(C)Lbuffer/IoBuffer;
.end method

.method public abstract putChar(IC)Lbuffer/IoBuffer;
.end method

.method public abstract putDouble(D)Lbuffer/IoBuffer;
.end method

.method public abstract putDouble(ID)Lbuffer/IoBuffer;
.end method

.method public abstract putEnum(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putEnum(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putEnumInt(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putEnumInt(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putEnumSet(ILjava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSet(Ljava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetInt(ILjava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetInt(Ljava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetLong(ILjava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetLong(Ljava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetShort(ILjava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumSetShort(Ljava/util/Set;)Lbuffer/IoBuffer;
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
.end method

.method public abstract putEnumShort(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putEnumShort(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation
.end method

.method public abstract putFloat(F)Lbuffer/IoBuffer;
.end method

.method public abstract putFloat(IF)Lbuffer/IoBuffer;
.end method

.method public abstract putInt(I)Lbuffer/IoBuffer;
.end method

.method public abstract putInt(II)Lbuffer/IoBuffer;
.end method

.method public abstract putLong(IJ)Lbuffer/IoBuffer;
.end method

.method public abstract putLong(J)Lbuffer/IoBuffer;
.end method

.method public abstract putMediumInt(I)Lbuffer/IoBuffer;
.end method

.method public abstract putMediumInt(II)Lbuffer/IoBuffer;
.end method

.method public abstract putObject(Ljava/lang/Object;)Lbuffer/IoBuffer;
.end method

.method public abstract putPrefixedString(Ljava/lang/CharSequence;IIBLjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putPrefixedString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putPrefixedString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putShort(IS)Lbuffer/IoBuffer;
.end method

.method public abstract putShort(S)Lbuffer/IoBuffer;
.end method

.method public abstract putString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation
.end method

.method public abstract putUnsigned(B)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(I)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(IB)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(II)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(IJ)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(IS)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(J)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsigned(S)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(B)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(I)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(IB)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(II)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(IJ)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(IS)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(J)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedInt(S)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(B)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(I)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(IB)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(II)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(IJ)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(IS)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(J)Lbuffer/IoBuffer;
.end method

.method public abstract putUnsignedShort(S)Lbuffer/IoBuffer;
.end method

.method public abstract remaining()I
.end method

.method public abstract reset()Lbuffer/IoBuffer;
.end method

.method public abstract rewind()Lbuffer/IoBuffer;
.end method

.method public abstract setAutoExpand(Z)Lbuffer/IoBuffer;
.end method

.method public abstract setAutoShrink(Z)Lbuffer/IoBuffer;
.end method

.method public abstract shrink()Lbuffer/IoBuffer;
.end method

.method public abstract skip(I)Lbuffer/IoBuffer;
.end method

.method public abstract slice()Lbuffer/IoBuffer;
.end method

.method public abstract sweep()Lbuffer/IoBuffer;
.end method

.method public abstract sweep(B)Lbuffer/IoBuffer;
.end method
