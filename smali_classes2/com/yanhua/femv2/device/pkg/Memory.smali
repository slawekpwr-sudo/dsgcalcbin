.class public Lcom/yanhua/femv2/device/pkg/Memory;
.super Ljava/lang/Object;
.source "Memory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInt([BII)I
    .locals 2

    const/4 p2, 0x0

    const/4 v0, 0x4

    :try_start_0
    new-array v1, v0, [B

    .line 103
    invoke-static {v1, p2, p0, p1, v0}, Lcom/yanhua/femv2/device/pkg/Memory;->memcpy([BI[BII)V

    .line 105
    invoke-static {v1}, Lcom/yanhua/femv2/device/pkg/Memory;->toHInt([B)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p2
.end method

.method public static getShort([BI)I
    .locals 1

    if-eqz p0, :cond_1

    .line 117
    array-length v0, p0

    add-int/lit8 v0, v0, -0x2

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isZero([B)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 56
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 60
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 61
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

    if-eqz p0, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p4, :cond_2

    add-int v2, p1, v1

    .line 16
    :try_start_0
    aget-byte v2, p0, v2

    add-int v3, p3, v1

    aget-byte v3, p2, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-ne v1, p4, :cond_3

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_3
    :goto_1
    return v0
.end method

.method public static memcpy([BI[BII)V
    .locals 3

    if-eqz p0, :cond_3

    if-ltz p1, :cond_3

    if-eqz p2, :cond_3

    if-ltz p3, :cond_3

    if-gtz p4, :cond_0

    goto :goto_1

    .line 84
    :cond_0
    array-length v0, p2

    add-int v1, p3, p4

    if-ge v0, v1, :cond_1

    return-void

    .line 88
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

    .line 94
    aget-byte v2, p2, v2

    aput-byte v2, p0, p4

    add-int/lit8 v0, v0, 0x1

    move p4, v1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public static memsearch([BIB)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    if-gez p1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    :try_start_0
    array-length v1, p0

    :cond_1
    if-ge p1, v1, :cond_2

    .line 40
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

.method public static toHInt([B)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 127
    aget-byte v2, p0, v0

    if-ltz v2, :cond_0

    .line 128
    aget-byte v2, p0, v0

    goto :goto_1

    :cond_0
    add-int/lit16 v1, v1, 0x100

    .line 131
    aget-byte v2, p0, v0

    :goto_1
    add-int/2addr v1, v2

    mul-int/lit16 v1, v1, 0x100

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 135
    :cond_1
    aget-byte v0, p0, v2

    if-ltz v0, :cond_2

    .line 136
    aget-byte p0, p0, v2

    goto :goto_2

    :cond_2
    add-int/lit16 v1, v1, 0x100

    .line 139
    aget-byte p0, p0, v2

    :goto_2
    add-int/2addr v1, p0

    return v1
.end method

.method public static toLInt([B)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_1

    sub-int/2addr v3, v1

    .line 147
    aget-byte v4, p0, v3

    if-ltz v4, :cond_0

    .line 148
    aget-byte v3, p0, v3

    goto :goto_1

    :cond_0
    add-int/lit16 v2, v2, 0x100

    .line 151
    aget-byte v3, p0, v3

    :goto_1
    add-int/2addr v2, v3

    mul-int/lit16 v2, v2, 0x100

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 155
    :cond_1
    aget-byte v1, p0, v0

    if-ltz v1, :cond_2

    .line 156
    aget-byte p0, p0, v0

    goto :goto_2

    :cond_2
    add-int/lit16 v2, v2, 0x100

    .line 159
    aget-byte p0, p0, v0

    :goto_2
    add-int/2addr v2, p0

    return v2
.end method

.method public static zero([B)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 74
    invoke-static {p0, v0}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method
