.class public Lbuffer/IoBufferWrapper;
.super Lbuffer/IoBuffer;
.source "IoBufferWrapper.java"


# instance fields
.field private final buf:Lbuffer/IoBuffer;


# direct methods
.method protected constructor <init>(Lbuffer/IoBuffer;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Lbuffer/IoBuffer;-><init>()V

    if-eqz p1, :cond_0

    .line 30
    iput-object p1, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    return-void

    .line 28
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "buf"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 561
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public arrayOffset()I
    .locals 1

    .line 565
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->arrayOffset()I

    move-result v0

    return v0
.end method

.method public asCharBuffer()Ljava/nio/CharBuffer;
    .locals 1

    .line 224
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asCharBuffer()Ljava/nio/CharBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asDoubleBuffer()Ljava/nio/DoubleBuffer;
    .locals 1

    .line 430
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asDoubleBuffer()Ljava/nio/DoubleBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asFloatBuffer()Ljava/nio/FloatBuffer;
    .locals 1

    .line 408
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asInputStream()Ljava/io/InputStream;
    .locals 1

    .line 541
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public asIntBuffer()Ljava/nio/IntBuffer;
    .locals 1

    .line 364
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asLongBuffer()Ljava/nio/LongBuffer;
    .locals 1

    .line 386
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 545
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public asReadOnlyBuffer()Lbuffer/IoBuffer;
    .locals 1

    .line 557
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asReadOnlyBuffer()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method public asShortBuffer()Ljava/nio/ShortBuffer;
    .locals 1

    .line 254
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    return-object v0
.end method

.method public buf()Ljava/nio/ByteBuffer;
    .locals 1

    .line 43
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public capacity()I
    .locals 1

    .line 47
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->capacity()I

    move-result v0

    return v0
.end method

.method public capacity(I)Lbuffer/IoBuffer;
    .locals 1

    .line 578
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->capacity(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public clear()Lbuffer/IoBuffer;
    .locals 1

    .line 79
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public compact()Lbuffer/IoBuffer;
    .locals 1

    .line 176
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public compareTo(Lbuffer/IoBuffer;)I
    .locals 1

    .line 193
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lbuffer/IoBuffer;

    invoke-virtual {p0, p1}, Lbuffer/IoBufferWrapper;->compareTo(Lbuffer/IoBuffer;)I

    move-result p1

    return p1
.end method

.method public duplicate()Lbuffer/IoBuffer;
    .locals 1

    .line 549
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->duplicate()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 189
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public expand(I)Lbuffer/IoBuffer;
    .locals 1

    .line 523
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->expand(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public expand(II)Lbuffer/IoBuffer;
    .locals 1

    .line 518
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->expand(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public fill(BI)Lbuffer/IoBuffer;
    .locals 1

    .line 489
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->fill(BI)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public fill(I)Lbuffer/IoBuffer;
    .locals 1

    .line 499
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->fill(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public fillAndReset(BI)Lbuffer/IoBuffer;
    .locals 1

    .line 494
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->fillAndReset(BI)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public fillAndReset(I)Lbuffer/IoBuffer;
    .locals 1

    .line 504
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->fillAndReset(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public flip()Lbuffer/IoBuffer;
    .locals 1

    .line 94
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public free()V
    .locals 1

    .line 595
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->free()V

    return-void
.end method

.method public get()B
    .locals 1

    .line 112
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->get()B

    move-result v0

    return v0
.end method

.method public get(I)B
    .locals 1

    .line 125
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->get(I)B

    move-result p1

    return p1
.end method

.method public get([B)Lbuffer/IoBuffer;
    .locals 1

    .line 151
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public get([BII)Lbuffer/IoBuffer;
    .locals 1

    .line 138
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->get([BII)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public getChar()C
    .locals 1

    .line 206
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getChar()C

    move-result v0

    return v0
.end method

.method public getChar(I)C
    .locals 1

    .line 215
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getChar(I)C

    move-result p1

    return p1
.end method

.method public getDouble()D
    .locals 2

    .line 412
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public getDouble(I)D
    .locals 2

    .line 421
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public getEnum(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 663
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnum(ILjava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnum(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 659
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnum(Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumInt(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 679
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumInt(ILjava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumInt(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 675
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumInt(Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSet(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 717
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumSet(ILjava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSet(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 713
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumSet(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetInt(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 733
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumSetInt(ILjava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetInt(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 729
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumSetInt(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetLong(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 741
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumSetLong(ILjava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetLong(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 737
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumSetLong(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetShort(ILjava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 725
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumSetShort(ILjava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumSetShort(Ljava/lang/Class;)Ljava/util/EnumSet;
    .locals 1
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

    .line 721
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumSetShort(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    return-object p1
.end method

.method public getEnumShort(ILjava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(I",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 671
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getEnumShort(ILjava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumShort(Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 667
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getEnumShort(Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getFloat()F
    .locals 1

    .line 390
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public getFloat(I)F
    .locals 1

    .line 399
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getFloat(I)F

    move-result p1

    return p1
.end method

.method public getHexDump()Ljava/lang/String;
    .locals 1

    .line 434
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getHexDump()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHexDump(I)Ljava/lang/String;
    .locals 1

    .line 643
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getHexDump(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getInt()I
    .locals 1

    .line 258
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public getInt(I)I
    .locals 1

    .line 351
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getInt(I)I

    move-result p1

    return p1
.end method

.method public getLong()J
    .locals 2

    .line 368
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong(I)J
    .locals 2

    .line 377
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getMediumInt()I
    .locals 1

    .line 617
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getMediumInt()I

    move-result v0

    return v0
.end method

.method public getMediumInt(I)I
    .locals 1

    .line 625
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getMediumInt(I)I

    move-result p1

    return p1
.end method

.method public getObject()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getObject(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 532
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getObject(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getParentBuffer()Lbuffer/IoBuffer;
    .locals 1

    .line 35
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    return-object v0
.end method

.method public getPrefixedString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 450
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getPrefixedString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPrefixedString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 446
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getPrefixedString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getShort()S
    .locals 1

    .line 228
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public getShort(I)S
    .locals 1

    .line 241
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getShort(I)S

    move-result p1

    return p1
.end method

.method public getSlice(I)Lbuffer/IoBuffer;
    .locals 1

    .line 147
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getSlice(I)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getSlice(II)Lbuffer/IoBuffer;
    .locals 1

    .line 143
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getSlice(II)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->getString(ILjava/nio/charset/CharsetDecoder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 442
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getString(Ljava/nio/charset/CharsetDecoder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUnsigned()S
    .locals 1

    .line 116
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getUnsigned()S

    move-result v0

    return v0
.end method

.method public getUnsigned(I)S
    .locals 1

    .line 129
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getUnsigned(I)S

    move-result p1

    return p1
.end method

.method public getUnsignedInt()J
    .locals 2

    .line 262
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getUnsignedInt()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUnsignedInt(I)J
    .locals 2

    .line 355
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getUnsignedInt(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getUnsignedMediumInt()I
    .locals 1

    .line 621
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getUnsignedMediumInt()I

    move-result v0

    return v0
.end method

.method public getUnsignedMediumInt(I)I
    .locals 1

    .line 629
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getUnsignedMediumInt(I)I

    move-result p1

    return p1
.end method

.method public getUnsignedShort()I
    .locals 1

    .line 232
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->getUnsignedShort()I

    move-result v0

    return v0
.end method

.method public getUnsignedShort(I)I
    .locals 1

    .line 245
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->getUnsignedShort(I)I

    move-result p1

    return p1
.end method

.method public hasArray()Z
    .locals 1

    .line 591
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->hasArray()Z

    move-result v0

    return v0
.end method

.method public hasRemaining()Z
    .locals 1

    .line 108
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 185
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public indexOf(B)I
    .locals 1

    .line 655
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->indexOf(B)I

    move-result p1

    return p1
.end method

.method public isAutoExpand()Z
    .locals 1

    .line 509
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->isAutoExpand()Z

    move-result v0

    return v0
.end method

.method public isAutoShrink()Z
    .locals 1

    .line 603
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->isAutoShrink()Z

    move-result v0

    return v0
.end method

.method public isDerived()Z
    .locals 1

    .line 599
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->isDerived()Z

    move-result v0

    return v0
.end method

.method public isDirect()Z
    .locals 1

    .line 39
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->isDirect()Z

    move-result v0

    return v0
.end method

.method public isReadOnly()Z
    .locals 1

    .line 583
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->isReadOnly()Z

    move-result v0

    return v0
.end method

.method public limit()I
    .locals 1

    .line 60
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->limit()I

    move-result v0

    return v0
.end method

.method public limit(I)Lbuffer/IoBuffer;
    .locals 1

    .line 64
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public mark()Lbuffer/IoBuffer;
    .locals 1

    .line 69
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->mark()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public markValue()I
    .locals 1

    .line 587
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->markValue()I

    move-result v0

    return v0
.end method

.method public minimumCapacity()I
    .locals 1

    .line 569
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->minimumCapacity()I

    move-result v0

    return v0
.end method

.method public minimumCapacity(I)Lbuffer/IoBuffer;
    .locals 1

    .line 573
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->minimumCapacity(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;
    .locals 1

    .line 201
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public order()Ljava/nio/ByteOrder;
    .locals 1

    .line 197
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    return-object v0
.end method

.method public position()I
    .locals 1

    .line 51
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v0

    return v0
.end method

.method public position(I)Lbuffer/IoBuffer;
    .locals 1

    .line 55
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public prefixedDataAvailable(I)Z
    .locals 1

    .line 647
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->prefixedDataAvailable(I)Z

    move-result p1

    return p1
.end method

.method public prefixedDataAvailable(II)Z
    .locals 1

    .line 651
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->prefixedDataAvailable(II)Z

    move-result p1

    return p1
.end method

.method public put(B)Lbuffer/IoBuffer;
    .locals 1

    .line 120
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public put(IB)Lbuffer/IoBuffer;
    .locals 1

    .line 133
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->put(IB)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public put(Lbuffer/IoBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 156
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(Lbuffer/IoBuffer;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public put(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 161
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public put([B)Lbuffer/IoBuffer;
    .locals 1

    .line 171
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public put([BII)Lbuffer/IoBuffer;
    .locals 1

    .line 166
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->put([BII)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putChar(C)Lbuffer/IoBuffer;
    .locals 1

    .line 210
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putChar(C)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putChar(IC)Lbuffer/IoBuffer;
    .locals 1

    .line 219
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putChar(IC)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putDouble(D)Lbuffer/IoBuffer;
    .locals 1

    .line 416
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putDouble(D)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putDouble(ID)Lbuffer/IoBuffer;
    .locals 1

    .line 425
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putDouble(ID)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnum(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 688
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnum(ILjava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnum(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 683
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnum(Ljava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumInt(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 708
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumInt(ILjava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumInt(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 703
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumInt(Ljava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSet(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 750
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumSet(ILjava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSet(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 745
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumSet(Ljava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetInt(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 770
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumSetInt(ILjava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetInt(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 765
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumSetInt(Ljava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetLong(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 780
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumSetLong(ILjava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetLong(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 775
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumSetLong(Ljava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetShort(ILjava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 760
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumSetShort(ILjava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumSetShort(Ljava/util/Set;)Lbuffer/IoBuffer;
    .locals 1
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

    .line 755
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumSetShort(Ljava/util/Set;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumShort(ILjava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 698
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putEnumShort(ILjava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putEnumShort(Ljava/lang/Enum;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;)",
            "Lbuffer/IoBuffer;"
        }
    .end annotation

    .line 693
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putEnumShort(Ljava/lang/Enum;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putFloat(F)Lbuffer/IoBuffer;
    .locals 1

    .line 394
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putFloat(F)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putFloat(IF)Lbuffer/IoBuffer;
    .locals 1

    .line 403
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putFloat(IF)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putInt(I)Lbuffer/IoBuffer;
    .locals 1

    .line 266
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putInt(II)Lbuffer/IoBuffer;
    .locals 1

    .line 359
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putInt(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putLong(IJ)Lbuffer/IoBuffer;
    .locals 1

    .line 381
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putLong(IJ)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putLong(J)Lbuffer/IoBuffer;
    .locals 1

    .line 372
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putLong(J)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putMediumInt(I)Lbuffer/IoBuffer;
    .locals 1

    .line 633
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putMediumInt(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putMediumInt(II)Lbuffer/IoBuffer;
    .locals 1

    .line 638
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putMediumInt(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putObject(Ljava/lang/Object;)Lbuffer/IoBuffer;
    .locals 1

    .line 536
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putObject(Ljava/lang/Object;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;IIBLjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lbuffer/IoBuffer;->putPrefixedString(Ljava/lang/CharSequence;IIBLjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 474
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lbuffer/IoBuffer;->putPrefixedString(Ljava/lang/CharSequence;IILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putPrefixedString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putPrefixedString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 464
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putPrefixedString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putShort(IS)Lbuffer/IoBuffer;
    .locals 1

    .line 249
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putShort(IS)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putShort(S)Lbuffer/IoBuffer;
    .locals 1

    .line 236
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 454
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putString(Ljava/lang/CharSequence;ILjava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 459
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putString(Ljava/lang/CharSequence;Ljava/nio/charset/CharsetEncoder;)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(B)Lbuffer/IoBuffer;
    .locals 1

    .line 785
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsigned(B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(I)Lbuffer/IoBuffer;
    .locals 1

    .line 805
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsigned(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(IB)Lbuffer/IoBuffer;
    .locals 1

    .line 790
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsigned(IB)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(II)Lbuffer/IoBuffer;
    .locals 1

    .line 810
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsigned(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(IJ)Lbuffer/IoBuffer;
    .locals 1

    .line 820
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putUnsigned(IJ)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(IS)Lbuffer/IoBuffer;
    .locals 1

    .line 800
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsigned(IS)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(J)Lbuffer/IoBuffer;
    .locals 1

    .line 815
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsigned(J)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsigned(S)Lbuffer/IoBuffer;
    .locals 1

    .line 795
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsigned(S)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(B)Lbuffer/IoBuffer;
    .locals 1

    .line 271
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedInt(B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(I)Lbuffer/IoBuffer;
    .locals 1

    .line 291
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedInt(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(IB)Lbuffer/IoBuffer;
    .locals 1

    .line 276
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedInt(IB)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(II)Lbuffer/IoBuffer;
    .locals 1

    .line 296
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedInt(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(IJ)Lbuffer/IoBuffer;
    .locals 1

    .line 306
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putUnsignedInt(IJ)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(IS)Lbuffer/IoBuffer;
    .locals 1

    .line 286
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedInt(IS)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(J)Lbuffer/IoBuffer;
    .locals 1

    .line 301
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedInt(J)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedInt(S)Lbuffer/IoBuffer;
    .locals 1

    .line 281
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedInt(S)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(B)Lbuffer/IoBuffer;
    .locals 1

    .line 311
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedShort(B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(I)Lbuffer/IoBuffer;
    .locals 1

    .line 331
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedShort(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(IB)Lbuffer/IoBuffer;
    .locals 1

    .line 316
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedShort(IB)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(II)Lbuffer/IoBuffer;
    .locals 1

    .line 336
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedShort(II)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(IJ)Lbuffer/IoBuffer;
    .locals 1

    .line 346
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/IoBuffer;->putUnsignedShort(IJ)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(IS)Lbuffer/IoBuffer;
    .locals 1

    .line 326
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedShort(IS)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(J)Lbuffer/IoBuffer;
    .locals 1

    .line 341
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1, p2}, Lbuffer/IoBuffer;->putUnsignedShort(J)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public putUnsignedShort(S)Lbuffer/IoBuffer;
    .locals 1

    .line 321
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putUnsignedShort(S)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public remaining()I
    .locals 1

    .line 104
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->remaining()I

    move-result v0

    return v0
.end method

.method public reset()Lbuffer/IoBuffer;
    .locals 1

    .line 74
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->reset()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public rewind()Lbuffer/IoBuffer;
    .locals 1

    .line 99
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->rewind()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public setAutoExpand(Z)Lbuffer/IoBuffer;
    .locals 1

    .line 513
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public setAutoShrink(Z)Lbuffer/IoBuffer;
    .locals 1

    .line 607
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->setAutoShrink(Z)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public shrink()Lbuffer/IoBuffer;
    .locals 1

    .line 612
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->shrink()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public skip(I)Lbuffer/IoBuffer;
    .locals 1

    .line 484
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->skip(I)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public slice()Lbuffer/IoBuffer;
    .locals 1

    .line 553
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->slice()Lbuffer/IoBuffer;

    move-result-object v0

    return-object v0
.end method

.method public sweep()Lbuffer/IoBuffer;
    .locals 1

    .line 84
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->sweep()Lbuffer/IoBuffer;

    return-object p0
.end method

.method public sweep(B)Lbuffer/IoBuffer;
    .locals 1

    .line 89
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->sweep(B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lbuffer/IoBufferWrapper;->buf:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
