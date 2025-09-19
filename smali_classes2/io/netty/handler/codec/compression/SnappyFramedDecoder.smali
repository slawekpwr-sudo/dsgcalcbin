.class public Lio/netty/handler/codec/compression/SnappyFramedDecoder;
.super Lio/netty/handler/codec/ByteToMessageDecoder;
.source "SnappyFramedDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;
    }
.end annotation


# static fields
.field private static final MAX_UNCOMPRESSED_DATA_SIZE:I = 0x10004

.field private static final SNAPPY:[B


# instance fields
.field private corrupted:Z

.field private final snappy:Lio/netty/handler/codec/compression/Snappy;

.field private started:Z

.field private final validateChecksums:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 48
    fill-array-data v0, :array_0

    sput-object v0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->SNAPPY:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x73t
        0x4et
        0x61t
        0x50t
        0x70t
        0x59t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, v0}, Lio/netty/handler/codec/compression/SnappyFramedDecoder;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 75
    invoke-direct {p0}, Lio/netty/handler/codec/ByteToMessageDecoder;-><init>()V

    .line 51
    new-instance v0, Lio/netty/handler/codec/compression/Snappy;

    invoke-direct {v0}, Lio/netty/handler/codec/compression/Snappy;-><init>()V

    iput-object v0, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->snappy:Lio/netty/handler/codec/compression/Snappy;

    .line 76
    iput-boolean p1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->validateChecksums:Z

    return-void
.end method

.method private static mapChunkType(B)Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;
    .locals 1

    if-nez p0, :cond_0

    .line 200
    sget-object p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->COMPRESSED_DATA:Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 202
    sget-object p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->UNCOMPRESSED_DATA:Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    return-object p0

    :cond_1
    const/4 v0, -0x1

    if-ne p0, v0, :cond_2

    .line 204
    sget-object p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->STREAM_IDENTIFIER:Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    return-object p0

    :cond_2
    const/16 v0, 0x80

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_3

    .line 206
    sget-object p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->RESERVED_SKIPPABLE:Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    return-object p0

    .line 208
    :cond_3
    sget-object p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->RESERVED_UNSKIPPABLE:Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    return-object p0
.end method


# virtual methods
.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 7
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

    .line 81
    iget-boolean v0, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->corrupted:Z

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p1

    invoke-virtual {p2, p1}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 87
    :try_start_0
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readerIndex()I

    move-result v1

    .line 88
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    return-void

    .line 95
    :cond_1
    invoke-virtual {p2, v1}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v4

    int-to-byte v5, v4

    .line 96
    invoke-static {v5}, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->mapChunkType(B)Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;

    move-result-object v5

    add-int/2addr v1, v0

    .line 97
    invoke-virtual {p2, v1}, Lio/netty/buffer/ByteBuf;->getUnsignedMedium(I)I

    move-result v1

    invoke-static {v1}, Lio/netty/buffer/ByteBufUtil;->swapMedium(I)I

    move-result v1

    .line 99
    sget-object v6, Lio/netty/handler/codec/compression/SnappyFramedDecoder$1;->$SwitchMap$io$netty$handler$codec$compression$SnappyFramedDecoder$ChunkType:[I

    invoke-virtual {v5}, Lio/netty/handler/codec/compression/SnappyFramedDecoder$ChunkType;->ordinal()I

    move-result v5

    aget v5, v6, v5

    if-eq v5, v0, :cond_f

    const/4 v6, 0x2

    if-eq v5, v6, :cond_c

    const/4 v6, 0x3

    if-eq v5, v6, :cond_b

    if-eq v5, v3, :cond_6

    const/4 v4, 0x5

    if-eq v5, v4, :cond_2

    goto/16 :goto_2

    .line 159
    :cond_2
    iget-boolean v4, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->started:Z

    if-eqz v4, :cond_5

    add-int/lit8 v4, v1, 0x4

    if-ge v2, v4, :cond_3

    return-void

    .line 167
    :cond_3
    invoke-virtual {p2, v3}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    .line 168
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readInt()I

    move-result v2

    invoke-static {v2}, Lio/netty/buffer/ByteBufUtil;->swapInt(I)I

    move-result v2

    .line 169
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    const/4 v4, 0x0

    invoke-interface {p1, v4}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    .line 170
    iget-boolean v5, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->validateChecksums:Z

    if-eqz v5, :cond_4

    .line 171
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :try_start_1
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readerIndex()I

    move-result v6

    add-int/2addr v6, v1

    sub-int/2addr v6, v3

    invoke-virtual {p2, v6}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    .line 174
    iget-object v1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->snappy:Lio/netty/handler/codec/compression/Snappy;

    invoke-virtual {v1, p2, p1}, Lio/netty/handler/codec/compression/Snappy;->decode(Lio/netty/buffer/ByteBuf;Lio/netty/buffer/ByteBuf;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    :try_start_2
    invoke-virtual {p2, v5}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    .line 178
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result p2

    invoke-static {v2, p1, v4, p2}, Lio/netty/handler/codec/compression/Snappy;->validateChecksum(ILio/netty/buffer/ByteBuf;II)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 176
    invoke-virtual {p2, v5}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    throw p1

    .line 180
    :cond_4
    iget-object v2, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->snappy:Lio/netty/handler/codec/compression/Snappy;

    sub-int/2addr v1, v3

    invoke-virtual {p2, v1}, Lio/netty/buffer/ByteBuf;->readSlice(I)Lio/netty/buffer/ByteBuf;

    move-result-object p2

    invoke-virtual {v2, p2, p1}, Lio/netty/handler/codec/compression/Snappy;->decode(Lio/netty/buffer/ByteBuf;Lio/netty/buffer/ByteBuf;)V

    .line 182
    :goto_0
    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object p1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->snappy:Lio/netty/handler/codec/compression/Snappy;

    invoke-virtual {p1}, Lio/netty/handler/codec/compression/Snappy;->reset()V

    goto/16 :goto_2

    .line 160
    :cond_5
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    const-string p2, "Received COMPRESSED_DATA tag before STREAM_IDENTIFIER"

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 138
    :cond_6
    iget-boolean p1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->started:Z

    if-eqz p1, :cond_a

    const p1, 0x10004

    if-gt v1, p1, :cond_9

    add-int/lit8 p1, v1, 0x4

    if-ge v2, p1, :cond_7

    return-void

    .line 149
    :cond_7
    invoke-virtual {p2, v3}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    .line 150
    iget-boolean p1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->validateChecksums:Z

    if-eqz p1, :cond_8

    .line 151
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readInt()I

    move-result p1

    invoke-static {p1}, Lio/netty/buffer/ByteBufUtil;->swapInt(I)I

    move-result p1

    .line 152
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readerIndex()I

    move-result v2

    add-int/lit8 v4, v1, -0x4

    invoke-static {p1, p2, v2, v4}, Lio/netty/handler/codec/compression/Snappy;->validateChecksum(ILio/netty/buffer/ByteBuf;II)V

    goto :goto_1

    .line 154
    :cond_8
    invoke-virtual {p2, v3}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    :goto_1
    sub-int/2addr v1, v3

    .line 156
    invoke-virtual {p2, v1}, Lio/netty/buffer/ByteBuf;->readSlice(I)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->retain()Lio/netty/buffer/ByteBuf;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 142
    :cond_9
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    const-string p2, "Received UNCOMPRESSED_DATA larger than 65540 bytes"

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 139
    :cond_a
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    const-string p2, "Received UNCOMPRESSED_DATA tag before STREAM_IDENTIFIER"

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 135
    :cond_b
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Found reserved unskippable chunk type: 0x"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 120
    :cond_c
    iget-boolean p1, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->started:Z

    if-eqz p1, :cond_e

    add-int/2addr v1, v3

    if-ge v2, v1, :cond_d

    return-void

    .line 129
    :cond_d
    invoke-virtual {p2, v1}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    goto :goto_2

    .line 121
    :cond_e
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    const-string p2, "Received RESERVED_SKIPPABLE tag before STREAM_IDENTIFIER"

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 101
    :cond_f
    sget-object p1, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->SNAPPY:[B

    array-length p1, p1

    if-ne v1, p1, :cond_12

    .line 105
    sget-object p1, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->SNAPPY:[B

    array-length p1, p1

    add-int/2addr p1, v3

    if-ge v2, p1, :cond_10

    goto :goto_2

    .line 109
    :cond_10
    new-array p1, v1, [B

    .line 110
    invoke-virtual {p2, v3}, Lio/netty/buffer/ByteBuf;->skipBytes(I)Lio/netty/buffer/ByteBuf;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/netty/buffer/ByteBuf;->readBytes([B)Lio/netty/buffer/ByteBuf;

    .line 112
    sget-object p2, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->SNAPPY:[B

    invoke-static {p1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 117
    iput-boolean v0, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->started:Z

    :goto_2
    return-void

    .line 113
    :cond_11
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    const-string p2, "Unexpected stream identifier contents. Mismatched snappy protocol version?"

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 102
    :cond_12
    new-instance p1, Lio/netty/handler/codec/compression/DecompressionException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unexpected length of stream identifier: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lio/netty/handler/codec/compression/DecompressionException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 187
    iput-boolean v0, p0, Lio/netty/handler/codec/compression/SnappyFramedDecoder;->corrupted:Z

    .line 188
    throw p1
.end method
