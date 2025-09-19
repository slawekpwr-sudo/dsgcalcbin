.class public Lredis/clients/util/MurmurHash;
.super Ljava/lang/Object;
.source "MurmurHash.java"

# interfaces
.implements Lredis/clients/util/Hashing;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hash(Ljava/nio/ByteBuffer;I)I
    .locals 4

    .line 56
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    .line 57
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 62
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    :goto_0
    xor-int/2addr p1, v1

    .line 65
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x5bd1e995

    if-lt v1, v2, :cond_0

    .line 66
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    mul-int v1, v1, v3

    ushr-int/lit8 v2, v1, 0x18

    xor-int/2addr v1, v2

    mul-int v1, v1, v3

    mul-int p1, p1, v3

    goto :goto_0

    .line 76
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-lez v1, :cond_1

    .line 77
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 80
    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 81
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    xor-int/2addr p1, v1

    mul-int p1, p1, v3

    :cond_1
    ushr-int/lit8 v1, p1, 0xd

    xor-int/2addr p1, v1

    mul-int p1, p1, v3

    ushr-int/lit8 v1, p1, 0xf

    xor-int/2addr p1, v1

    .line 89
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return p1
.end method

.method public static hash([BI)I
    .locals 0

    .line 33
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p1}, Lredis/clients/util/MurmurHash;->hash(Ljava/nio/ByteBuffer;I)I

    move-result p0

    return p0
.end method

.method public static hash([BIII)I
    .locals 0

    .line 45
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p3}, Lredis/clients/util/MurmurHash;->hash(Ljava/nio/ByteBuffer;I)I

    move-result p0

    return p0
.end method

.method public static hash64A(Ljava/nio/ByteBuffer;I)J
    .locals 9

    .line 102
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    .line 103
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    int-to-long v1, p1

    .line 108
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    int-to-long v3, p1

    const-wide v5, -0x395b586ca42e166bL    # -2.0946245025644615E32

    mul-long v3, v3, v5

    xor-long/2addr v1, v3

    .line 111
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    const/16 v3, 0x8

    const/16 v4, 0x2f

    if-lt p1, v3, :cond_0

    .line 112
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v7

    mul-long v7, v7, v5

    ushr-long v3, v7, v4

    xor-long/2addr v3, v7

    mul-long v3, v3, v5

    xor-long/2addr v1, v3

    mul-long v1, v1, v5

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    if-lez p1, :cond_1

    .line 123
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 126
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 127
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v7

    xor-long/2addr v1, v7

    mul-long v1, v1, v5

    :cond_1
    ushr-long v7, v1, v4

    xor-long/2addr v1, v7

    mul-long v1, v1, v5

    ushr-long v3, v1, v4

    xor-long/2addr v1, v3

    .line 135
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-wide v1
.end method

.method public static hash64A([BI)J
    .locals 0

    .line 94
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p1}, Lredis/clients/util/MurmurHash;->hash64A(Ljava/nio/ByteBuffer;I)J

    move-result-wide p0

    return-wide p0
.end method

.method public static hash64A([BIII)J
    .locals 0

    .line 98
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p3}, Lredis/clients/util/MurmurHash;->hash64A(Ljava/nio/ByteBuffer;I)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public hash(Ljava/lang/String;)J
    .locals 2

    .line 144
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/util/MurmurHash;->hash([B)J

    move-result-wide v0

    return-wide v0
.end method

.method public hash([B)J
    .locals 2

    const v0, 0x1234abcd

    .line 140
    invoke-static {p1, v0}, Lredis/clients/util/MurmurHash;->hash64A([BI)J

    move-result-wide v0

    return-wide v0
.end method
