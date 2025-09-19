.class public Lcom/yanhua/femv2/net/message/YHConverter;
.super Ljava/lang/Object;
.source "YHConverter.java"


# static fields
.field private static final HEX_DIGIT:[C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [C

    .line 281
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/net/message/YHConverter;->HEX_DIGIT:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byte2bytes(B)[B
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static byte2int(B)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static byteToHex(B)Ljava/lang/String;
    .locals 0

    and-int/lit16 p0, p0, 0xff

    .line 235
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bytesReverseOrder([B)[B
    .locals 5

    .line 183
    array-length v0, p0

    .line 184
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x1

    .line 186
    aget-byte v4, p0, v2

    aput-byte v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static bytesToString([B)Ljava/lang/String;
    .locals 4

    .line 78
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 79
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 81
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLong([B)J
    .locals 2

    .line 211
    :try_start_0
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 212
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 214
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static hBytesToFloat([B)F
    .locals 2

    const/4 v0, 0x0

    .line 170
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    .line 172
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public static hBytesToInt([B)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 93
    aget-byte v2, p0, v0

    if-ltz v2, :cond_0

    .line 94
    aget-byte v2, p0, v0

    goto :goto_1

    :cond_0
    add-int/lit16 v1, v1, 0x100

    .line 97
    aget-byte v2, p0, v0

    :goto_1
    add-int/2addr v1, v2

    mul-int/lit16 v1, v1, 0x100

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 101
    :cond_1
    aget-byte v0, p0, v2

    if-ltz v0, :cond_2

    .line 102
    aget-byte p0, p0, v2

    goto :goto_2

    :cond_2
    add-int/lit16 v1, v1, 0x100

    .line 105
    aget-byte p0, p0, v2

    :goto_2
    add-int/2addr v1, p0

    return v1
.end method

.method public static hBytesToShort([B)S
    .locals 4

    const/4 v0, 0x0

    .line 132
    aget-byte v1, p0, v0

    const/16 v2, 0x100

    if-ltz v1, :cond_0

    .line 133
    aget-byte v1, p0, v0

    add-int/2addr v1, v0

    goto :goto_0

    .line 136
    :cond_0
    aget-byte v0, p0, v0

    add-int v1, v2, v0

    :goto_0
    mul-int/lit16 v1, v1, 0x100

    const/4 v0, 0x1

    .line 139
    aget-byte v3, p0, v0

    if-ltz v3, :cond_1

    .line 140
    aget-byte p0, p0, v0

    goto :goto_1

    :cond_1
    add-int/2addr v1, v2

    .line 143
    aget-byte p0, p0, v0

    :goto_1
    add-int/2addr v1, p0

    int-to-short p0, v1

    return p0
.end method

.method public static lBytesToFloat([B)F
    .locals 2

    const/4 v0, 0x3

    .line 177
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    .line 179
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public static lBytesToInt([B)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_1

    sub-int/2addr v3, v1

    .line 113
    aget-byte v4, p0, v3

    if-ltz v4, :cond_0

    .line 114
    aget-byte v3, p0, v3

    goto :goto_1

    :cond_0
    add-int/lit16 v2, v2, 0x100

    .line 117
    aget-byte v3, p0, v3

    :goto_1
    add-int/2addr v2, v3

    mul-int/lit16 v2, v2, 0x100

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 121
    :cond_1
    aget-byte v1, p0, v0

    if-ltz v1, :cond_2

    .line 122
    aget-byte p0, p0, v0

    goto :goto_2

    :cond_2
    add-int/lit16 v2, v2, 0x100

    .line 125
    aget-byte p0, p0, v0

    :goto_2
    add-int/2addr v2, p0

    return v2
.end method

.method public static lBytesToShort([B)S
    .locals 4

    const/4 v0, 0x1

    .line 151
    aget-byte v1, p0, v0

    const/16 v2, 0x100

    const/4 v3, 0x0

    if-ltz v1, :cond_0

    .line 152
    aget-byte v0, p0, v0

    add-int/2addr v0, v3

    goto :goto_0

    .line 155
    :cond_0
    aget-byte v0, p0, v0

    add-int/2addr v0, v2

    :goto_0
    mul-int/lit16 v0, v0, 0x100

    .line 158
    aget-byte v1, p0, v3

    if-ltz v1, :cond_1

    .line 159
    aget-byte p0, p0, v3

    goto :goto_1

    :cond_1
    add-int/2addr v0, v2

    .line 162
    aget-byte p0, p0, v3

    :goto_1
    add-int/2addr v0, p0

    int-to-short p0, v0

    return p0
.end method

.method public static reverseFloat(F)F
    .locals 0

    .line 202
    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(F)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToFloat([B)F

    move-result p0

    return p0
.end method

.method public static reverseInt(I)I
    .locals 0

    .line 192
    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(I)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToInt([B)I

    move-result p0

    return p0
.end method

.method public static reverseShort(S)S
    .locals 0

    .line 197
    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(S)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToShort([B)S

    move-result p0

    return p0
.end method

.method public static stringToBytes(Ljava/lang/String;)[B
    .locals 0

    .line 87
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public static stringToBytes(Ljava/lang/String;I)[B
    .locals 1

    .line 71
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    if-ge v0, p1, :cond_0

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public static toHH(D)[B
    .locals 0

    .line 67
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/yanhua/femv2/net/message/YHConverter;->toHH(J)[B

    move-result-object p0

    return-object p0
.end method

.method public static toHH(F)[B
    .locals 0

    .line 59
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toHH(I)[B

    move-result-object p0

    return-object p0
.end method

.method public static toHH(I)[B
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static toHH(J)[B
    .locals 6

    const/16 v0, 0x8

    new-array v1, v0, [B

    const-wide/16 v2, 0xff

    and-long v4, p0, v2

    long-to-int v5, v4

    int-to-byte v4, v5

    const/4 v5, 0x7

    aput-byte v4, v1, v5

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x6

    aput-byte v0, v1, v4

    const/16 v0, 0x10

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x5

    aput-byte v0, v1, v4

    const/16 v0, 0x18

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x4

    aput-byte v0, v1, v4

    const/16 v0, 0x20

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x3

    aput-byte v0, v1, v4

    const/16 v0, 0x28

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x2

    aput-byte v0, v1, v4

    const/16 v0, 0x30

    shr-long v4, p0, v0

    and-long/2addr v4, v2

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x1

    aput-byte v0, v1, v4

    const/16 v0, 0x38

    shr-long/2addr p0, v0

    and-long/2addr p0, v2

    long-to-int p1, p0

    int-to-byte p0, p1

    const/4 p1, 0x0

    aput-byte p0, v1, p1

    return-object v1
.end method

.method public static toHH(S)[B
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static toHexString(B)Ljava/lang/String;
    .locals 3

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-gez p0, :cond_0

    add-int/lit16 p0, p0, 0x100

    :cond_0
    and-int/lit8 v1, p0, 0xf

    shr-int/lit8 p0, p0, 0x4

    .line 255
    sget-object v2, Lcom/yanhua/femv2/net/message/YHConverter;->HEX_DIGIT:[C

    aget-char p0, v2, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 256
    sget-object p0, Lcom/yanhua/femv2/net/message/YHConverter;->HEX_DIGIT:[C

    aget-char p0, p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 257
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 260
    array-length v1, p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {p0, v0, v1}, Lcom/yanhua/femv2/net/message/YHConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([BII)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 267
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_2

    add-int v2, v1, p1

    .line 269
    aget-byte v2, p0, v2

    if-gez v2, :cond_1

    add-int/lit16 v2, v2, 0x100

    :cond_1
    and-int/lit8 v3, v2, 0xf

    shr-int/lit8 v2, v2, 0x4

    .line 275
    sget-object v4, Lcom/yanhua/femv2/net/message/YHConverter;->HEX_DIGIT:[C

    aget-char v2, v4, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 276
    sget-object v2, Lcom/yanhua/femv2/net/message/YHConverter;->HEX_DIGIT:[C

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    .line 277
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 279
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toLH(D)[B
    .locals 0

    .line 63
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p0

    long-to-float p0, p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(F)[B

    move-result-object p0

    return-object p0
.end method

.method public static toLH(F)[B
    .locals 0

    .line 55
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(I)[B

    move-result-object p0

    return-object p0
.end method

.method public static toLH(I)[B
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static toLH(S)[B
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x1

    aput-byte p0, v0, v1

    return-object v0
.end method
