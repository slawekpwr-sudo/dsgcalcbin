.class public Lcom/yanhua/femv2/device/pkg/Spliter;
.super Ljava/lang/Object;
.source "Spliter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/pkg/Spliter$SRet;
    }
.end annotation


# static fields
.field public static final HEAD:[B

.field public static final SIZEOF_HEAD:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 12
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/device/pkg/Spliter;->HEAD:[B

    .line 13
    sget-object v0, Lcom/yanhua/femv2/device/pkg/Spliter;->HEAD:[B

    array-length v0, v0

    sput v0, Lcom/yanhua/femv2/device/pkg/Spliter;->SIZEOF_HEAD:I

    return-void

    :array_0
    .array-data 1
        -0x5bt
        0x5at
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static _split([BIILcom/yanhua/femv2/device/pkg/Spliter$SRet;)I
    .locals 5

    add-int/lit8 v0, p2, 0x7

    const/4 v1, -0x1

    if-lt p1, v0, :cond_3

    move v0, p2

    :goto_0
    if-ge v0, p1, :cond_1

    .line 58
    sget-object v2, Lcom/yanhua/femv2/device/pkg/Spliter;->HEAD:[B

    const/4 v3, 0x0

    sget v4, Lcom/yanhua/femv2/device/pkg/Spliter;->SIZEOF_HEAD:I

    invoke-static {p0, v0, v2, v3, v4}, Lcom/yanhua/femv2/device/pkg/Memory;->memcmp([BI[BII)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    if-ltz v0, :cond_2

    add-int/lit8 p2, v0, 0x7

    if-le p1, p2, :cond_3

    add-int/lit8 v2, v0, 0x5

    .line 66
    invoke-static {p0, v2}, Lcom/yanhua/femv2/device/pkg/Memory;->getShort([BI)I

    move-result p0

    add-int/2addr p2, p0

    add-int/lit8 p2, p2, 0x1

    if-lt p1, p2, :cond_3

    .line 68
    iput v0, p3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->pos:I

    add-int/lit8 p0, p0, 0x7

    add-int/lit8 p0, p0, 0x1

    .line 69
    iput p0, p3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    .line 71
    iget p0, p3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    add-int/2addr v0, p0

    return v0

    .line 75
    :cond_2
    iput p2, p3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->pos:I

    .line 76
    iput v1, p3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    const p0, 0x7fffffff

    return p0

    :cond_3
    return v1
.end method

.method public static split(Lbuffer/IoBuffer;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbuffer/IoBuffer;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/pkg/Spliter$SRet;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 31
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 32
    invoke-virtual {p0}, Lbuffer/IoBuffer;->limit()I

    move-result v1

    .line 33
    invoke-virtual {p0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p0

    const/4 v2, 0x0

    .line 37
    :goto_0
    new-instance v3, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;

    invoke-direct {v3}, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;-><init>()V

    .line 38
    invoke-static {p0, v1, v2, v3}, Lcom/yanhua/femv2/device/pkg/Spliter;->_split([BIILcom/yanhua/femv2/device/pkg/Spliter$SRet;)I

    move-result v2

    if-lez v2, :cond_2

    const v4, 0x7fffffff

    if-ne v2, v4, :cond_1

    .line 41
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 44
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method
