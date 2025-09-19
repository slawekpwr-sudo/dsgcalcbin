.class public Lredis/clients/util/RedisInputStream;
.super Ljava/io/FilterInputStream;
.source "RedisInputStream.java"


# instance fields
.field protected final buf:[B

.field protected count:I

.field protected limit:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    const/16 v0, 0x2000

    .line 36
    invoke-direct {p0, p1, v0}, Lredis/clients/util/RedisInputStream;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    if-lez p2, :cond_0

    .line 32
    new-array p1, p2, [B

    iput-object p1, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    return-void

    .line 30
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Buffer size <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private ensureFill()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lredis/clients/jedis/exceptions/JedisConnectionException;
        }
    .end annotation

    .line 194
    iget v0, p0, Lredis/clients/util/RedisInputStream;->count:I

    iget v1, p0, Lredis/clients/util/RedisInputStream;->limit:I

    if-lt v0, v1, :cond_1

    .line 196
    :try_start_0
    iget-object v0, p0, Lredis/clients/util/RedisInputStream;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    iput v0, p0, Lredis/clients/util/RedisInputStream;->limit:I

    const/4 v0, 0x0

    .line 197
    iput v0, p0, Lredis/clients/util/RedisInputStream;->count:I

    .line 198
    iget v0, p0, Lredis/clients/util/RedisInputStream;->limit:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 199
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "Unexpected end of stream."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 202
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method private readLineBytesSlowly()[B
    .locals 6

    const/4 v0, 0x0

    .line 115
    :goto_0
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 117
    iget-object v1, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v2, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v1, v1, v2

    const/16 v2, 0xd

    const/16 v3, 0x10

    if-ne v1, v2, :cond_3

    .line 119
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 121
    iget-object v2, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v4, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v2, v2, v4

    const/16 v4, 0xa

    if-ne v2, v4, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [B

    goto :goto_1

    .line 141
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    :goto_1
    return-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 127
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 130
    :cond_2
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 131
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    :cond_3
    if-nez v0, :cond_4

    .line 134
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 137
    :cond_4
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0
.end method


# virtual methods
.method public read([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lredis/clients/jedis/exceptions/JedisConnectionException;
        }
    .end annotation

    .line 181
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 183
    iget v0, p0, Lredis/clients/util/RedisInputStream;->limit:I

    iget v1, p0, Lredis/clients/util/RedisInputStream;->count:I

    sub-int/2addr v0, v1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 184
    iget-object v0, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v1, p0, Lredis/clients/util/RedisInputStream;->count:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 185
    iget p1, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/2addr p1, p3

    iput p1, p0, Lredis/clients/util/RedisInputStream;->count:I

    return p3
.end method

.method public readByte()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lredis/clients/jedis/exceptions/JedisConnectionException;
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 41
    iget-object v0, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v1, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public readIntCrLf()I
    .locals 2

    .line 145
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readLongCrLf()J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public readLine()Ljava/lang/String;
    .locals 5

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    :goto_0
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 49
    iget-object v1, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v2, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v1, v1, v2

    const/16 v2, 0xd

    if-ne v1, v2, :cond_2

    .line 51
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 53
    iget-object v2, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    iget v3, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v2, v2, v3

    const/16 v3, 0xa

    if-ne v2, v3, :cond_1

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 66
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "It seems like server has closed the connection."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    int-to-char v1, v1

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    int-to-char v1, v2

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    int-to-char v1, v1

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public readLineBytes()[B
    .locals 6

    .line 80
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 82
    iget v0, p0, Lredis/clients/util/RedisInputStream;->count:I

    .line 83
    iget-object v1, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    .line 85
    :cond_0
    :goto_0
    iget v2, p0, Lredis/clients/util/RedisInputStream;->limit:I

    if-ne v0, v2, :cond_1

    .line 86
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->readLineBytesSlowly()[B

    move-result-object v0

    return-object v0

    :cond_1
    add-int/lit8 v3, v0, 0x1

    .line 89
    aget-byte v0, v1, v0

    const/16 v4, 0xd

    if-ne v0, v4, :cond_3

    if-ne v3, v2, :cond_2

    .line 91
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->readLineBytesSlowly()[B

    move-result-object v0

    return-object v0

    :cond_2
    add-int/lit8 v0, v3, 0x1

    .line 94
    aget-byte v2, v1, v3

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 100
    iget v2, p0, Lredis/clients/util/RedisInputStream;->count:I

    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x2

    .line 101
    new-array v4, v3, [B

    const/4 v5, 0x0

    .line 102
    invoke-static {v1, v2, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    iput v0, p0, Lredis/clients/util/RedisInputStream;->count:I

    return-object v4

    :cond_3
    move v0, v3

    goto :goto_0
.end method

.method public readLongCrLf()J
    .locals 7

    .line 149
    iget-object v0, p0, Lredis/clients/util/RedisInputStream;->buf:[B

    .line 151
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 153
    iget v1, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v1, v0, v1

    const/4 v2, 0x1

    const/16 v3, 0x2d

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 155
    iget v3, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/2addr v3, v2

    iput v3, p0, Lredis/clients/util/RedisInputStream;->count:I

    :cond_1
    const-wide/16 v2, 0x0

    .line 160
    :goto_1
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 162
    iget v4, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v4, v0, v4

    const/16 v5, 0xd

    if-ne v4, v5, :cond_4

    .line 164
    invoke-direct {p0}, Lredis/clients/util/RedisInputStream;->ensureFill()V

    .line 166
    iget v4, p0, Lredis/clients/util/RedisInputStream;->count:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lredis/clients/util/RedisInputStream;->count:I

    aget-byte v0, v0, v4

    const/16 v4, 0xa

    if-ne v0, v4, :cond_3

    if-eqz v1, :cond_2

    neg-long v2, v2

    :cond_2
    return-wide v2

    .line 167
    :cond_3
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "Unexpected character!"

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    const-wide/16 v5, 0xa

    mul-long v2, v2, v5

    int-to-long v4, v4

    add-long/2addr v2, v4

    const-wide/16 v4, 0x30

    sub-long/2addr v2, v4

    goto :goto_1
.end method
