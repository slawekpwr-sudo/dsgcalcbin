.class public Lcom/yanhua/femv2/acdp2tcp/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field private static final HEX_DIGIT:[C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [C

    .line 8
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/Util;->HEX_DIGIT:[C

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

.method public static HexToByte(Ljava/lang/String;)B
    .locals 1

    const/16 v0, 0x10

    .line 49
    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    int-to-byte p0, p0

    return p0
.end method

.method public static HexToByteArr(Ljava/lang/String;)[B
    .locals 6

    .line 32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 33
    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/Util;->isOdd(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 35
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    .line 36
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 38
    :cond_0
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v3, v0, :cond_1

    add-int/lit8 v5, v3, 0x2

    .line 42
    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/acdp2tcp/Util;->HexToByte(Ljava/lang/String;)B

    move-result v3

    aput-byte v3, v1, v4

    add-int/2addr v4, v2

    move v3, v5

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method public static isOdd(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static reverse([B)[B
    .locals 4

    .line 60
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 61
    aget-byte v2, p0, v1

    .line 62
    aget-byte v3, p0, v0

    aput-byte v3, p0, v1

    .line 63
    aput-byte v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public static toHexString([BII)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_3

    if-ltz p1, :cond_3

    if-lez p2, :cond_3

    .line 12
    array-length v0, p0

    sub-int/2addr v0, p1

    if-le p2, v0, :cond_0

    goto :goto_1

    .line 15
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_2

    add-int v2, v1, p1

    .line 17
    aget-byte v2, p0, v2

    if-gez v2, :cond_1

    add-int/lit16 v2, v2, 0x100

    :cond_1
    and-int/lit8 v3, v2, 0xf

    shr-int/lit8 v2, v2, 0x4

    .line 23
    sget-object v4, Lcom/yanhua/femv2/acdp2tcp/Util;->HEX_DIGIT:[C

    aget-char v2, v4, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 24
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/Util;->HEX_DIGIT:[C

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 27
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method
