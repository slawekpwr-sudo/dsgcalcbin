.class public Lorg/apache/tools/tar/TarUtils;
.super Ljava/lang/Object;
.source "TarUtils.java"


# static fields
.field private static final BYTE_MASK:I = 0xff


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeCheckSum([B)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 200
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 201
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static getCheckSumOctalBytes(J[BII)I
    .locals 0

    .line 183
    invoke-static {p0, p1, p2, p3, p4}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    add-int/2addr p3, p4

    add-int/lit8 p0, p3, -0x1

    const/16 p1, 0x20

    .line 185
    aput-byte p1, p2, p0

    add-int/lit8 p0, p3, -0x2

    const/4 p1, 0x0

    .line 186
    aput-byte p1, p2, p0

    return p3
.end method

.method public static getLongOctalBytes(J[BII)I
    .locals 3

    add-int/lit8 v0, p4, 0x1

    .line 165
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 167
    invoke-static {p0, p1, v1, v2, v0}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    .line 168
    invoke-static {v1, v2, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p3, p4

    return p3
.end method

.method public static getNameBytes(Ljava/lang/StringBuffer;[BII)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_0

    .line 108
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    add-int v2, p2, v1

    .line 109
    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v1, p3, :cond_1

    add-int p0, p2, v1

    .line 113
    aput-byte v0, p1, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr p2, p3

    return p2
.end method

.method public static getOctalBytes(J[BII)I
    .locals 8

    add-int/lit8 v0, p4, -0x1

    add-int v1, p3, v0

    const/4 v2, 0x0

    .line 131
    aput-byte v2, p2, v1

    add-int/lit8 v0, v0, -0x1

    add-int v1, p3, v0

    const/16 v2, 0x20

    .line 133
    aput-byte v2, p2, v1

    add-int/lit8 v0, v0, -0x1

    const/16 v1, 0x30

    const-wide/16 v3, 0x0

    cmp-long v5, p0, v3

    if-nez v5, :cond_0

    add-int p0, p3, v0

    .line 137
    aput-byte v1, p2, p0

    :goto_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_0
    :goto_1
    if-ltz v0, :cond_1

    cmp-long v5, p0, v3

    if-lez v5, :cond_1

    add-int v5, p3, v0

    const-wide/16 v6, 0x7

    and-long/2addr v6, p0

    long-to-int v7, v6

    int-to-byte v6, v7

    add-int/2addr v6, v1

    int-to-byte v6, v6

    .line 142
    aput-byte v6, p2, v5

    const/4 v5, 0x3

    shr-long/2addr p0, v5

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-ltz v0, :cond_2

    add-int p0, p3, v0

    .line 149
    aput-byte v2, p2, p0

    goto :goto_0

    :cond_2
    add-int/2addr p3, p4

    return p3
.end method

.method public static parseName([BII)Ljava/lang/StringBuffer;
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p2}, Ljava/lang/StringBuffer;-><init>(I)V

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 86
    aget-byte v1, p0, p1

    if-nez v1, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    aget-byte v1, p0, p1

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method public static parseOctal([BII)J
    .locals 6

    add-int/2addr p2, p1

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    :goto_0
    if-ge p1, p2, :cond_4

    .line 50
    aget-byte v3, p0, p1

    if-nez v3, :cond_0

    goto :goto_2

    .line 54
    :cond_0
    aget-byte v3, p0, p1

    const/16 v4, 0x30

    const/16 v5, 0x20

    if-eq v3, v5, :cond_1

    aget-byte v3, p0, p1

    if-ne v3, v4, :cond_3

    :cond_1
    if-eqz v0, :cond_2

    goto :goto_1

    .line 59
    :cond_2
    aget-byte v0, p0, p1

    if-ne v0, v5, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    const/4 v3, 0x3

    shl-long/2addr v1, v3

    .line 66
    aget-byte v3, p0, p1

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v1, v3

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-wide v1
.end method
