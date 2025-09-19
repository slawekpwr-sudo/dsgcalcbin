.class public final Lredis/clients/util/RedisOutputStream;
.super Ljava/io/FilterOutputStream;
.source "RedisOutputStream.java"


# static fields
.field private static final DigitOnes:[B

.field private static final DigitTens:[B

.field private static final digits:[B

.field private static final sizeTable:[I


# instance fields
.field protected final buf:[B

.field protected count:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0xa

    new-array v0, v0, [I

    .line 17
    fill-array-data v0, :array_0

    sput-object v0, Lredis/clients/util/RedisOutputStream;->sizeTable:[I

    const/16 v0, 0x64

    new-array v1, v0, [B

    .line 20
    fill-array-data v1, :array_1

    sput-object v1, Lredis/clients/util/RedisOutputStream;->DigitTens:[B

    new-array v0, v0, [B

    .line 27
    fill-array-data v0, :array_2

    sput-object v0, Lredis/clients/util/RedisOutputStream;->DigitOnes:[B

    const/16 v0, 0x24

    new-array v0, v0, [B

    .line 34
    fill-array-data v0, :array_3

    sput-object v0, Lredis/clients/util/RedisOutputStream;->digits:[B

    return-void

    nop

    :array_0
    .array-data 4
        0x9
        0x63
        0x3e7
        0x270f
        0x1869f
        0xf423f
        0x98967f
        0x5f5e0ff
        0x3b9ac9ff
        0x7fffffff
    .end array-data

    :array_1
    .array-data 1
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x31t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x32t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x33t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x34t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x35t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x36t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x37t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x38t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
        0x39t
    .end array-data

    :array_2
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
    .end array-data

    :array_3
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
        0x67t
        0x68t
        0x69t
        0x6at
        0x6bt
        0x6ct
        0x6dt
        0x6et
        0x6ft
        0x70t
        0x71t
        0x72t
        0x73t
        0x74t
        0x75t
        0x76t
        0x77t
        0x78t
        0x79t
        0x7at
    .end array-data
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    const/16 v0, 0x2000

    .line 39
    invoke-direct {p0, p1, v0}, Lredis/clients/util/RedisOutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    if-lez p2, :cond_0

    .line 47
    new-array p1, p2, [B

    iput-object p1, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    return-void

    .line 45
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Buffer size <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private flushBuffer()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget v0, p0, Lredis/clients/util/RedisOutputStream;->count:I

    if-lez v0, :cond_0

    .line 52
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 53
    iput v3, p0, Lredis/clients/util/RedisOutputStream;->count:I

    :cond_0
    return-void
.end method

.method public static isSurrogate(C)Z
    .locals 1

    const v0, 0xd800

    if-lt p0, v0, :cond_0

    const v0, 0xdfff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static utf8Length(Ljava/lang/String;)I
    .locals 5

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-eq v1, v0, :cond_3

    .line 104
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x80

    if-ge v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    const/16 v4, 0x800

    if-ge v3, v4, :cond_1

    add-int/lit8 v2, v2, 0x2

    goto :goto_1

    .line 109
    :cond_1
    invoke-static {v3}, Lredis/clients/util/RedisOutputStream;->isSurrogate(C)Z

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x4

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x3

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method


# virtual methods
.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 217
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget v0, p0, Lredis/clients/util/RedisOutputStream;->count:I

    iget-object v1, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v1, v1

    if-ne v0, v1, :cond_0

    .line 59
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 61
    :cond_0
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lredis/clients/util/RedisOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v1, v0

    if-lt p3, v1, :cond_0

    .line 72
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 73
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 75
    :cond_0
    array-length v0, v0

    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v0, v1

    if-lt p3, v0, :cond_1

    .line 76
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 79
    :cond_1
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    iget p1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/2addr p1, p3

    iput p1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    :goto_0
    return-void
.end method

.method public writeAsciiCrLf(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-eq v1, v0, :cond_1

    .line 88
    iget v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    iget-object v3, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v3, v3

    if-ne v2, v3, :cond_0

    .line 89
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 91
    :cond_0
    iget-object v2, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v3, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lredis/clients/util/RedisOutputStream;->count:I

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 94
    :cond_1
    invoke-virtual {p0}, Lredis/clients/util/RedisOutputStream;->writeCrLf()V

    return-void
.end method

.method public writeCrLf()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v0, v0

    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v0, v1

    const/4 v1, 0x2

    if-lt v1, v0, :cond_0

    .line 121
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 124
    :cond_0
    iget-object v0, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    const/16 v2, 0xd

    aput-byte v2, v0, v1

    .line 125
    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    const/16 v2, 0xa

    aput-byte v2, v0, v1

    return-void
.end method

.method public writeIntCrLf(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gez p1, :cond_0

    const/16 v0, 0x2d

    .line 178
    invoke-virtual {p0, v0}, Lredis/clients/util/RedisOutputStream;->write(B)V

    neg-int p1, p1

    :cond_0
    const/4 v0, 0x0

    .line 183
    :goto_0
    sget-object v1, Lredis/clients/util/RedisOutputStream;->sizeTable:[I

    aget v1, v1, v0

    if-le p1, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 187
    iget-object v1, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v1, v1

    iget v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v1, v2

    if-lt v0, v1, :cond_2

    .line 188
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 192
    :cond_2
    iget v1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/2addr v1, v0

    :goto_1
    const/high16 v2, 0x10000

    if-lt p1, v2, :cond_3

    .line 195
    div-int/lit8 v2, p1, 0x64

    shl-int/lit8 v3, v2, 0x6

    shl-int/lit8 v4, v2, 0x5

    add-int/2addr v3, v4

    shl-int/lit8 v4, v2, 0x2

    add-int/2addr v3, v4

    sub-int/2addr p1, v3

    .line 198
    iget-object v3, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    add-int/lit8 v1, v1, -0x1

    sget-object v4, Lredis/clients/util/RedisOutputStream;->DigitOnes:[B

    aget-byte v4, v4, p1

    aput-byte v4, v3, v1

    add-int/lit8 v1, v1, -0x1

    .line 199
    sget-object v4, Lredis/clients/util/RedisOutputStream;->DigitTens:[B

    aget-byte p1, v4, p1

    aput-byte p1, v3, v1

    move p1, v2

    goto :goto_1

    :cond_3
    :goto_2
    const v2, 0xcccd

    mul-int v2, v2, p1

    ushr-int/lit8 v2, v2, 0x13

    shl-int/lit8 v3, v2, 0x3

    shl-int/lit8 v4, v2, 0x1

    add-int/2addr v3, v4

    sub-int/2addr p1, v3

    .line 205
    iget-object v3, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    add-int/lit8 v1, v1, -0x1

    sget-object v4, Lredis/clients/util/RedisOutputStream;->digits:[B

    aget-byte p1, v4, p1

    aput-byte p1, v3, v1

    if-nez v2, :cond_4

    .line 209
    iget p1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/2addr p1, v0

    iput p1, p0, Lredis/clients/util/RedisOutputStream;->count:I

    .line 211
    invoke-virtual {p0}, Lredis/clients/util/RedisOutputStream;->writeCrLf()V

    return-void

    :cond_4
    move p1, v2

    goto :goto_2
.end method

.method public writeUtf8CrLf(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x80

    if-ge v1, v0, :cond_2

    .line 133
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v2, :cond_0

    goto :goto_1

    .line 135
    :cond_0
    iget v2, p0, Lredis/clients/util/RedisOutputStream;->count:I

    iget-object v4, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v4, v4

    if-ne v2, v4, :cond_1

    .line 136
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 138
    :cond_1
    iget-object v2, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v4, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    int-to-byte v3, v3

    aput-byte v3, v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v1, v0, :cond_a

    .line 142
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ge v3, v2, :cond_4

    .line 144
    iget v4, p0, Lredis/clients/util/RedisOutputStream;->count:I

    iget-object v5, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v5, v5

    if-ne v4, v5, :cond_3

    .line 145
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 147
    :cond_3
    iget-object v4, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    int-to-byte v3, v3

    aput-byte v3, v4, v5

    goto/16 :goto_2

    :cond_4
    const/16 v4, 0x800

    if-ge v3, v4, :cond_6

    const/4 v4, 0x2

    .line 149
    iget-object v5, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v5, v5

    iget v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v5, v6

    if-lt v4, v5, :cond_5

    .line 150
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 152
    :cond_5
    iget-object v4, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v3, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 153
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    aput-byte v3, v4, v5

    goto/16 :goto_2

    .line 154
    :cond_6
    invoke-static {v3}, Lredis/clients/util/RedisOutputStream;->isSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, 0x4

    .line 155
    iget-object v5, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v5, v5

    iget v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v5, v6

    if-lt v4, v5, :cond_7

    .line 156
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    :cond_7
    add-int/lit8 v4, v1, 0x1

    .line 158
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    .line 159
    iget-object v3, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v1, 0x12

    or-int/lit16 v6, v6, 0xf0

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    .line 160
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v1, 0xc

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    .line 161
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v1, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    .line 162
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, v3, v5

    move v1, v4

    goto :goto_2

    :cond_8
    const/4 v4, 0x3

    .line 164
    iget-object v5, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    array-length v5, v5

    iget v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    sub-int/2addr v5, v6

    if-lt v4, v5, :cond_9

    .line 165
    invoke-direct {p0}, Lredis/clients/util/RedisOutputStream;->flushBuffer()V

    .line 167
    :cond_9
    iget-object v4, p0, Lredis/clients/util/RedisOutputStream;->buf:[B

    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v3, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 168
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    shr-int/lit8 v6, v3, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 169
    iget v5, p0, Lredis/clients/util/RedisOutputStream;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lredis/clients/util/RedisOutputStream;->count:I

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    aput-byte v3, v4, v5

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 173
    :cond_a
    invoke-virtual {p0}, Lredis/clients/util/RedisOutputStream;->writeCrLf()V

    return-void
.end method
