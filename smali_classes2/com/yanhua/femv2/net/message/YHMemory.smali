.class public Lcom/yanhua/femv2/net/message/YHMemory;
.super Ljava/lang/Object;
.source "YHMemory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getByte([BII)B
    .locals 0

    .line 234
    :try_start_0
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 235
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 237
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getDouble([BII)D
    .locals 0

    .line 249
    :try_start_0
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 250
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 252
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static getInt([BIIZ)I
    .locals 2

    const/4 p2, 0x0

    const/4 v0, 0x4

    :try_start_0
    new-array v1, v0, [B

    .line 182
    invoke-static {v1, p2, p0, p1, v0}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    if-eqz p3, :cond_0

    .line 184
    invoke-static {v1}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToInt([B)I

    move-result p0

    return p0

    .line 186
    :cond_0
    invoke-static {v1}, Lcom/yanhua/femv2/net/message/YHConverter;->lBytesToInt([B)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p2
.end method

.method public static getLong([BII)J
    .locals 0

    .line 202
    :try_start_0
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 203
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 205
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static getShort([BII)S
    .locals 0

    .line 218
    :try_start_0
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 219
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 221
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getString([BII)Ljava/lang/String;
    .locals 2

    .line 261
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "utf-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {v0, p0, p1, p2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method public static isZero([B)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 154
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 158
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 159
    aget-byte v3, p0, v2

    if-eqz v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public static memcmp([BI[BII)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p4, :cond_1

    add-int v2, p1, v1

    .line 114
    :try_start_0
    aget-byte v2, p0, v2

    add-int v3, p3, v1

    aget-byte v3, p2, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-ne v1, p4, :cond_2

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    return v0
.end method

.method public static memcpy([BIB)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p2, v0, v1

    .line 21
    array-length p2, v0

    invoke-static {p0, p1, v0, v1, p2}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BID)V
    .locals 1

    .line 29
    invoke-static {p2, p3}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(D)[B

    move-result-object p2

    .line 30
    array-length p3, p2

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BII)V
    .locals 2

    .line 15
    invoke-static {p2}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(I)[B

    move-result-object p2

    .line 16
    array-length v0, p2

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v0}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BILjava/lang/String;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string v0, "utf-8"

    .line 37
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const/4 v0, 0x0

    .line 38
    array-length v1, p2

    invoke-static {p0, p1, p2, v0, v1}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BIS)V
    .locals 2

    .line 10
    invoke-static {p2}, Lcom/yanhua/femv2/net/message/YHConverter;->toLH(S)[B

    move-result-object p2

    .line 11
    array-length v0, p2

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v0}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BI[B)V
    .locals 2

    .line 25
    array-length v0, p2

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v0}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    return-void
.end method

.method public static memcpy([BI[BII)V
    .locals 3

    if-eqz p0, :cond_3

    if-ltz p1, :cond_3

    if-eqz p2, :cond_3

    if-ltz p3, :cond_3

    if-gtz p4, :cond_0

    goto :goto_1

    .line 48
    :cond_0
    array-length v0, p2

    add-int v1, p3, p4

    if-ge v0, v1, :cond_1

    return-void

    .line 52
    :cond_1
    array-length v0, p0

    add-int v1, p1, p4

    if-ge v0, v1, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_3

    add-int p4, v0, p1

    add-int v2, p3, v0

    .line 58
    aget-byte v2, p2, v2

    aput-byte v2, p0, p4

    add-int/lit8 v0, v0, 0x1

    move p4, v1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public static memmove([BI[BII)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    new-array v0, p4, [B

    const/4 v1, 0x0

    .line 92
    invoke-static {v0, v1, p2, p3, p4}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    .line 93
    invoke-static {p0, p1, v0, v1, p4}, Lcom/yanhua/femv2/net/message/YHMemory;->memcpy([BI[BII)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static memmove2([B[BII)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-ltz p2, :cond_1

    if-gtz p3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v1, p3, -0x1

    if-lez p3, :cond_1

    add-int p3, p2, v0

    .line 104
    aget-byte p3, p1, p3

    aput-byte p3, p0, v0

    add-int/lit8 v0, v0, 0x1

    move p3, v1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static memsearch([BIB)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    if-gez p1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    :try_start_0
    array-length v1, p0

    :cond_1
    if-ge p1, v1, :cond_2

    .line 138
    aget-byte v2, p0, p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v2, p2, :cond_1

    return p1

    :catch_0
    :cond_2
    :goto_0
    return v0
.end method

.method public static memset([BI)V
    .locals 3

    if-eqz p0, :cond_1

    if-gez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, p1, -0x1

    if-lez p1, :cond_1

    add-int/lit8 p1, v1, 0x1

    .line 70
    aput-byte v0, p0, v1

    move v1, p1

    move p1, v2

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static memset([BII)V
    .locals 2

    if-eqz p0, :cond_1

    if-gez p2, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    add-int/lit8 v0, p2, -0x1

    if-lez p2, :cond_1

    add-int/lit8 p2, p1, 0x1

    const/4 v1, 0x0

    .line 81
    aput-byte v1, p0, p1

    move p1, p2

    move p2, v0

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static zero([B)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 172
    invoke-static {p0, v0}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method
