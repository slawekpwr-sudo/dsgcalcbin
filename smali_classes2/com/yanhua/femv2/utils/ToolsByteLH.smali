.class public Lcom/yanhua/femv2/utils/ToolsByteLH;
.super Ljava/lang/Object;
.source "ToolsByteLH.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byteLHToInt([B)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 25
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    const/4 v2, 0x4

    if-ge v0, v2, :cond_1

    .line 26
    aget-byte v2, p0, v0

    if-gez v2, :cond_0

    aget-byte v2, p0, v0

    add-int/lit16 v2, v2, 0x100

    goto :goto_1

    :cond_0
    aget-byte v2, p0, v0

    :goto_1
    mul-int/lit8 v3, v0, 0x8

    shl-int/2addr v2, v3

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static byteLHToInt([BI)I
    .locals 3

    const/16 v0, 0x14

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x4

    .line 15
    invoke-static {p0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 16
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsByteLH;->byteLHToInt([B)I

    move-result p0

    return p0
.end method

.method public static byteLHToLong([B)J
    .locals 17

    const/4 v0, 0x7

    .line 187
    aget-byte v1, p0, v0

    const/4 v2, 0x0

    if-gez v1, :cond_0

    aget-byte v1, p0, v2

    add-int/lit16 v1, v1, 0x100

    goto :goto_0

    :cond_0
    aget-byte v1, p0, v2

    :goto_0
    and-int/lit16 v1, v1, 0xff

    int-to-long v3, v1

    const/4 v1, 0x6

    .line 188
    aget-byte v5, p0, v1

    const/4 v6, 0x1

    if-gez v5, :cond_1

    aget-byte v5, p0, v6

    add-int/lit16 v5, v5, 0x100

    goto :goto_1

    :cond_1
    aget-byte v5, p0, v6

    :goto_1
    and-int/lit16 v5, v5, 0xff

    int-to-long v7, v5

    const/4 v5, 0x5

    .line 189
    aget-byte v9, p0, v5

    const/4 v10, 0x2

    if-gez v9, :cond_2

    aget-byte v9, p0, v10

    add-int/lit16 v9, v9, 0x100

    goto :goto_2

    :cond_2
    aget-byte v9, p0, v10

    :goto_2
    and-int/lit16 v9, v9, 0xff

    int-to-long v11, v9

    const/4 v9, 0x4

    .line 190
    aget-byte v13, p0, v9

    const/4 v14, 0x3

    if-gez v13, :cond_3

    aget-byte v13, p0, v14

    add-int/lit16 v13, v13, 0x100

    goto :goto_3

    :cond_3
    aget-byte v13, p0, v14

    :goto_3
    and-int/lit16 v13, v13, 0xff

    move-wide v15, v3

    int-to-long v2, v13

    .line 191
    aget-byte v4, p0, v14

    if-gez v4, :cond_4

    aget-byte v4, p0, v9

    add-int/lit16 v4, v4, 0x100

    goto :goto_4

    :cond_4
    aget-byte v4, p0, v14

    :goto_4
    and-int/lit16 v4, v4, 0xff

    int-to-long v13, v4

    .line 192
    aget-byte v4, p0, v10

    if-gez v4, :cond_5

    aget-byte v4, p0, v5

    add-int/lit16 v4, v4, 0x100

    goto :goto_5

    :cond_5
    aget-byte v4, p0, v5

    :goto_5
    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    .line 193
    aget-byte v6, p0, v6

    if-gez v6, :cond_6

    aget-byte v1, p0, v1

    add-int/lit16 v1, v1, 0x100

    goto :goto_6

    :cond_6
    aget-byte v1, p0, v1

    :goto_6
    and-int/lit16 v1, v1, 0xff

    int-to-long v9, v1

    const/4 v1, 0x0

    .line 194
    aget-byte v1, p0, v1

    if-gez v1, :cond_7

    aget-byte v0, p0, v0

    add-int/lit16 v0, v0, 0x100

    goto :goto_7

    :cond_7
    aget-byte v0, p0, v0

    :goto_7
    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const/16 v6, 0x8

    shl-long v6, v7, v6

    const/16 v8, 0x10

    shl-long/2addr v11, v8

    const/16 v8, 0x18

    shl-long/2addr v2, v8

    const/16 v8, 0x20

    shl-long/2addr v13, v8

    const/16 v8, 0x28

    shl-long/2addr v4, v8

    const/16 v8, 0x30

    shl-long v8, v9, v8

    const/16 v10, 0x38

    shl-long/2addr v0, v10

    or-long/2addr v6, v15

    or-long/2addr v6, v11

    or-long/2addr v2, v6

    or-long/2addr v2, v13

    or-long/2addr v2, v4

    or-long/2addr v2, v8

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public static byteLHToLong([BI)J
    .locals 3

    const/16 v0, 0x14

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v2, 0x8

    .line 173
    invoke-static {p0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 174
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsByteLH;->byteLHToLong([B)J

    move-result-wide p0

    return-wide p0
.end method

.method public static byteLHToShort([B)S
    .locals 3

    const/4 v0, 0x0

    .line 119
    aget-byte v1, p0, v0

    if-gez v1, :cond_0

    aget-byte v0, p0, v0

    add-int/lit16 v0, v0, 0x100

    goto :goto_0

    :cond_0
    aget-byte v0, p0, v0

    :goto_0
    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    const/4 v1, 0x1

    .line 120
    aget-byte v2, p0, v1

    if-gez v2, :cond_1

    aget-byte p0, p0, v1

    add-int/lit16 p0, p0, 0x100

    goto :goto_1

    :cond_1
    aget-byte p0, p0, v1

    :goto_1
    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    shl-int/lit8 p0, p0, 0x8

    int-to-short p0, p0

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method public static byteLHToShort([BI)S
    .locals 3

    const/16 v0, 0x14

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 106
    invoke-static {p0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsByteLH;->byteLHToShort([B)S

    move-result p0

    return p0
.end method

.method public static byteLHToShort_feng([BI)S
    .locals 0

    .line 128
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToolsByteLH;->byteLHToShort([BI)S

    move-result p0

    return p0
.end method

.method public static intToLH(I[BI)I
    .locals 2

    .line 37
    invoke-static {p0}, Lcom/yanhua/femv2/utils/ToolsByteLH;->intToLH(I)[B

    move-result-object p0

    .line 38
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    array-length p0, p0

    add-int/2addr p2, p0

    return p2
.end method

.method public static intToLH([BII)Z
    .locals 2

    .line 56
    array-length v0, p0

    add-int/lit8 v1, p1, 0x4

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 v0, p1, 0x0

    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    .line 58
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 59
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 60
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 61
    aput-byte p2, p0, p1

    const/4 p0, 0x1

    return p0
.end method

.method public static intToLH(I)[B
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

.method public static longToLH(J[BI)I
    .locals 1

    .line 141
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToolsByteLH;->longToLH(J)[B

    move-result-object p0

    .line 142
    array-length p1, p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p2, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 143
    array-length p0, p0

    add-int/2addr p3, p0

    return p3
.end method

.method public static longToLH(J)[B
    .locals 7

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x7

    const/4 v3, 0x0

    .line 157
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    if-ltz v2, :cond_0

    .line 158
    new-instance v4, Ljava/lang/Long;

    const-wide/16 v5, 0xff

    and-long/2addr v5, p0

    invoke-direct {v4, v5, v6}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v4}, Ljava/lang/Long;->byteValue()B

    move-result v4

    aput-byte v4, v1, v3

    shr-long/2addr p0, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static shortToLH(S[BI)I
    .locals 2

    .line 85
    invoke-static {p0}, Lcom/yanhua/femv2/utils/ToolsByteLH;->shortToLH(S)[B

    move-result-object p0

    .line 86
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 87
    array-length p0, p0

    add-int/2addr p2, p0

    return p2
.end method

.method public static shortToLH([BIS)Z
    .locals 2

    .line 74
    array-length v0, p0

    add-int/lit8 v1, p1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 v0, p1, 0x0

    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    .line 77
    aput-byte v1, p0, v0

    const/4 v0, 0x1

    add-int/2addr p1, v0

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 78
    aput-byte p2, p0, p1

    return v0
.end method

.method public static shortToLH(S)[B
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
