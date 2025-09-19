.class public Lio/netty/util/collection/IntObjectHashMap;
.super Ljava/lang/Object;
.source "IntObjectHashMap.java"

# interfaces
.implements Lio/netty/util/collection/IntObjectMap;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/netty/util/collection/IntObjectMap<",
        "TV;>;",
        "Ljava/lang/Iterable<",
        "Lio/netty/util/collection/IntObjectMap$Entry<",
        "TV;>;>;"
    }
.end annotation


# static fields
.field private static final DEFAULT_CAPACITY:I = 0xb

.field private static final DEFAULT_LOAD_FACTOR:F = 0.5f

.field private static final NULL_VALUE:Ljava/lang/Object;


# instance fields
.field private keys:[I

.field private final loadFactor:F

.field private maxSize:I

.field private size:I

.field private valueCollection:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end field

.field private values:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TV;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lio/netty/util/collection/IntObjectHashMap;->NULL_VALUE:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xb

    const/high16 v1, 0x3f000000    # 0.5f

    .line 59
    invoke-direct {p0, v0, v1}, Lio/netty/util/collection/IntObjectHashMap;-><init>(IF)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/high16 v0, 0x3f000000    # 0.5f

    .line 63
    invoke-direct {p0, p1, v0}, Lio/netty/util/collection/IntObjectHashMap;-><init>(IF)V

    return-void
.end method

.method public constructor <init>(IF)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-lez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_0

    .line 76
    iput p2, p0, Lio/netty/util/collection/IntObjectHashMap;->loadFactor:F

    .line 79
    invoke-static {p1}, Lio/netty/util/collection/IntObjectHashMap;->adjustCapacity(I)I

    move-result p1

    .line 82
    new-array p2, p1, [I

    iput-object p2, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    .line 84
    new-array p2, p1, [Ljava/lang/Object;

    check-cast p2, [Ljava/lang/Object;

    .line 85
    iput-object p2, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    .line 88
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->calcMaxSize(I)I

    move-result p1

    iput p1, p0, Lio/netty/util/collection/IntObjectHashMap;->maxSize:I

    return-void

    .line 73
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "loadFactor must be > 0 and <= 1"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "initialCapacity must be >= 1"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$100(Lio/netty/util/collection/IntObjectHashMap;)I
    .locals 0

    .line 33
    iget p0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    return p0
.end method

.method static synthetic access$200(Lio/netty/util/collection/IntObjectHashMap;)[Ljava/lang/Object;
    .locals 0

    .line 33
    iget-object p0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lio/netty/util/collection/IntObjectHashMap;)[I
    .locals 0

    .line 33
    iget-object p0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    return-object p0
.end method

.method static synthetic access$400(Lio/netty/util/collection/IntObjectHashMap;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->removeAt(I)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 33
    invoke-static {p0}, Lio/netty/util/collection/IntObjectHashMap;->toExternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 33
    invoke-static {p0}, Lio/netty/util/collection/IntObjectHashMap;->toInternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static adjustCapacity(I)I
    .locals 0

    or-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private calcMaxSize(I)I
    .locals 2

    add-int/lit8 v0, p1, -0x1

    int-to-float p1, p1

    .line 422
    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap;->loadFactor:F

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private growSize()V
    .locals 4

    .line 362
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    .line 364
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap;->maxSize:I

    if-le v0, v1, :cond_0

    .line 367
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    array-length v0, v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v2

    const-wide v2, 0x41dffffffdc00000L    # 2.147483639E9

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->adjustCapacity(I)I

    move-result v0

    invoke-direct {p0, v0}, Lio/netty/util/collection/IntObjectHashMap;->rehash(I)V

    goto :goto_0

    .line 368
    :cond_0
    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    array-length v2, v1

    if-ne v0, v2, :cond_1

    .line 371
    array-length v0, v1

    invoke-direct {p0, v0}, Lio/netty/util/collection/IntObjectHashMap;->rehash(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private hashIndex(I)I
    .locals 2

    .line 355
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    array-length v1, v0

    rem-int/2addr p1, v1

    array-length v1, v0

    add-int/2addr p1, v1

    array-length v0, v0

    rem-int/2addr p1, v0

    return p1
.end method

.method private indexOf(I)I
    .locals 4

    .line 331
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->hashIndex(I)I

    move-result v0

    move v1, v0

    .line 335
    :cond_0
    iget-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    const/4 v3, -0x1

    if-nez v2, :cond_1

    return v3

    .line 339
    :cond_1
    iget-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v2, v2, v1

    if-ne p1, v2, :cond_2

    return v1

    .line 344
    :cond_2
    invoke-direct {p0, v1}, Lio/netty/util/collection/IntObjectHashMap;->probeNext(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    return v3
.end method

.method private probeNext(I)I
    .locals 1

    .line 135
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    :goto_0
    return p1
.end method

.method private rehash(I)V
    .locals 7

    .line 431
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    .line 432
    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    .line 434
    new-array v2, p1, [I

    iput-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    .line 436
    new-array v2, p1, [Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Object;

    .line 437
    iput-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    .line 439
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->calcMaxSize(I)I

    move-result p1

    iput p1, p0, Lio/netty/util/collection/IntObjectHashMap;->maxSize:I

    const/4 p1, 0x0

    .line 442
    :goto_0
    array-length v2, v1

    if-ge p1, v2, :cond_2

    .line 443
    aget-object v2, v1, p1

    if-eqz v2, :cond_1

    .line 447
    aget v3, v0, p1

    .line 448
    invoke-direct {p0, v3}, Lio/netty/util/collection/IntObjectHashMap;->hashIndex(I)I

    move-result v4

    .line 451
    :goto_1
    iget-object v5, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v6, v5, v4

    if-nez v6, :cond_0

    .line 452
    iget-object v6, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aput v3, v6, v4

    .line 453
    invoke-static {v2}, Lio/netty/util/collection/IntObjectHashMap;->toInternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v5, v4

    goto :goto_2

    .line 458
    :cond_0
    invoke-direct {p0, v4}, Lio/netty/util/collection/IntObjectHashMap;->probeNext(I)I

    move-result v4

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private removeAt(I)V
    .locals 6

    .line 389
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    .line 392
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    const/4 v1, 0x0

    aput v1, v0, p1

    .line 393
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v2, v0, p1

    .line 401
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->probeNext(I)I

    move-result v0

    :goto_0
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v3, v3, v0

    if-eqz v3, :cond_3

    .line 402
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v3, v3, v0

    invoke-direct {p0, v3}, Lio/netty/util/collection/IntObjectHashMap;->hashIndex(I)I

    move-result v3

    if-ge v0, v3, :cond_0

    if-le v3, p1, :cond_1

    if-le p1, v0, :cond_1

    :cond_0
    if-gt v3, p1, :cond_2

    if-gt p1, v0, :cond_2

    .line 406
    :cond_1
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v4, v3, v0

    aput v4, v3, p1

    .line 407
    iget-object v4, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v5, v4, v0

    aput-object v5, v4, p1

    .line 409
    aput v1, v3, v0

    .line 410
    aput-object v2, v4, v0

    move p1, v0

    .line 401
    :cond_2
    invoke-direct {p0, v0}, Lio/netty/util/collection/IntObjectHashMap;->probeNext(I)I

    move-result v0

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static toExternal(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 92
    sget-object v0, Lio/netty/util/collection/IntObjectHashMap;->NULL_VALUE:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method private static toInternal(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 97
    sget-object p0, Lio/netty/util/collection/IntObjectHashMap;->NULL_VALUE:Ljava/lang/Object;

    :cond_0
    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 182
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 183
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 184
    iput v1, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    return-void
.end method

.method public containsKey(I)Z
    .locals 0

    .line 189
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    .line 194
    invoke-static {p1}, Lio/netty/util/collection/IntObjectHashMap;->toInternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 195
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    if-eqz v4, :cond_0

    .line 197
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public entries()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lio/netty/util/collection/IntObjectMap$Entry<",
            "TV;>;>;"
        }
    .end annotation

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 299
    :cond_0
    instance-of v1, p1, Lio/netty/util/collection/IntObjectMap;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 303
    :cond_1
    check-cast p1, Lio/netty/util/collection/IntObjectMap;

    .line 304
    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    invoke-interface {p1}, Lio/netty/util/collection/IntObjectMap;->size()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    const/4 v1, 0x0

    .line 307
    :goto_0
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v4, v3

    if-ge v1, v4, :cond_5

    .line 308
    aget-object v3, v3, v1

    if-eqz v3, :cond_4

    .line 310
    iget-object v4, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v4, v4, v1

    .line 311
    invoke-interface {p1, v4}, Lio/netty/util/collection/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 312
    sget-object v5, Lio/netty/util/collection/IntObjectHashMap;->NULL_VALUE:Ljava/lang/Object;

    if-ne v3, v5, :cond_3

    if-eqz v4, :cond_4

    return v2

    .line 316
    :cond_3
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    .line 102
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-static {p1}, Lio/netty/util/collection/IntObjectHashMap;->toExternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public hashCode()I
    .locals 5

    .line 280
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    .line 281
    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    xor-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 177
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lio/netty/util/collection/IntObjectMap$Entry<",
            "TV;>;>;"
        }
    .end annotation

    .line 211
    new-instance v0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;-><init>(Lio/netty/util/collection/IntObjectHashMap;Lio/netty/util/collection/IntObjectHashMap$1;)V

    return-object v0
.end method

.method protected keyToString(I)Ljava/lang/String;
    .locals 0

    .line 550
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public keys()[I
    .locals 5

    .line 216
    invoke-virtual {p0}, Lio/netty/util/collection/IntObjectHashMap;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 218
    :goto_0
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v4, v3

    if-ge v1, v4, :cond_1

    .line 219
    aget-object v3, v3, v1

    if-eqz v3, :cond_0

    add-int/lit8 v3, v2, 0x1

    .line 220
    iget-object v4, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v4, v4, v1

    aput v4, v0, v2

    move v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public put(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITV;)TV;"
        }
    .end annotation

    .line 108
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->hashIndex(I)I

    move-result v0

    move v1, v0

    .line 112
    :goto_0
    iget-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v3, v2, v1

    if-nez v3, :cond_0

    .line 114
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aput p1, v0, v1

    .line 115
    invoke-static {p2}, Lio/netty/util/collection/IntObjectHashMap;->toInternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, v2, v1

    .line 116
    invoke-direct {p0}, Lio/netty/util/collection/IntObjectHashMap;->growSize()V

    const/4 p1, 0x0

    return-object p1

    .line 119
    :cond_0
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v3, v3, v1

    if-ne v3, p1, :cond_1

    .line 121
    aget-object p1, v2, v1

    .line 122
    invoke-static {p2}, Lio/netty/util/collection/IntObjectHashMap;->toInternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    aput-object p2, v2, v1

    .line 123
    invoke-static {p1}, Lio/netty/util/collection/IntObjectHashMap;->toExternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 127
    :cond_1
    invoke-direct {p0, v1}, Lio/netty/util/collection/IntObjectHashMap;->probeNext(I)I

    move-result v1

    if-eq v1, v0, :cond_2

    goto :goto_0

    .line 129
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unable to insert"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putAll(Lio/netty/util/collection/IntObjectMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/collection/IntObjectMap<",
            "TV;>;)V"
        }
    .end annotation

    .line 140
    instance-of v0, p1, Lio/netty/util/collection/IntObjectHashMap;

    if-eqz v0, :cond_2

    .line 142
    check-cast p1, Lio/netty/util/collection/IntObjectHashMap;

    const/4 v0, 0x0

    .line 143
    :goto_0
    iget-object v1, p1, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 144
    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    .line 146
    iget-object v2, p1, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v2, v2, v0

    invoke-virtual {p0, v2, v1}, Lio/netty/util/collection/IntObjectHashMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    .line 153
    :cond_2
    invoke-interface {p1}, Lio/netty/util/collection/IntObjectMap;->entries()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/netty/util/collection/IntObjectMap$Entry;

    .line 154
    invoke-interface {v0}, Lio/netty/util/collection/IntObjectMap$Entry;->key()I

    move-result v1

    invoke-interface {v0}, Lio/netty/util/collection/IntObjectMap$Entry;->value()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lio/netty/util/collection/IntObjectHashMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    return-void
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    .line 160
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 165
    :cond_0
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    aget-object v0, v0, p1

    .line 166
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap;->removeAt(I)V

    .line 167
    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->toExternal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 172
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 532
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap;->size:I

    if-nez v0, :cond_0

    const-string v0, "{}"

    return-object v0

    .line 535
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    mul-int/lit8 v0, v0, 0x4

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    .line 536
    :goto_0
    iget-object v2, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v3, v2

    if-ge v0, v3, :cond_4

    .line 537
    aget-object v2, v2, v0

    if-eqz v2, :cond_3

    .line 539
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "{"

    goto :goto_1

    :cond_1
    const-string v3, ", "

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    iget-object v3, p0, Lio/netty/util/collection/IntObjectHashMap;->keys:[I

    aget v3, v3, v0

    invoke-virtual {p0, v3}, Lio/netty/util/collection/IntObjectHashMap;->keyToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-ne v2, p0, :cond_2

    const-string v2, "(this Map)"

    :cond_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    const/16 v0, 0x7d

    .line 543
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->valueCollection:Ljava/util/Collection;

    if-nez v0, :cond_0

    .line 243
    new-instance v0, Lio/netty/util/collection/IntObjectHashMap$1;

    invoke-direct {v0, p0}, Lio/netty/util/collection/IntObjectHashMap$1;-><init>(Lio/netty/util/collection/IntObjectHashMap;)V

    iput-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->valueCollection:Ljava/util/Collection;

    :cond_0
    return-object v0
.end method

.method public values(Ljava/lang/Class;)[Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TV;>;)[TV;"
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Lio/netty/util/collection/IntObjectHashMap;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    .line 231
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap;->values:[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    if-eqz v4, :cond_0

    add-int/lit8 v5, v3, 0x1

    .line 233
    aput-object v4, p1, v3

    move v3, v5

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method
