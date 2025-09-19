.class public abstract Lcom/umeng/message/proguard/j;
.super Ljava/lang/Object;
.source "BaseNCodec.java"


# static fields
.field private static final a:I = 0x2

.field public static final b:I = 0x4c

.field public static final c:I = 0x40

.field protected static final d:I = 0xff

.field protected static final e:B = 0x3dt

.field private static final m:I = 0x2000


# instance fields
.field protected final f:B

.field protected final g:I

.field protected h:[B

.field protected i:I

.field protected j:Z

.field protected k:I

.field protected l:I

.field private final n:I

.field private final o:I

.field private final p:I

.field private q:I


# direct methods
.method protected constructor <init>(IIII)V
    .locals 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3d

    .line 70
    iput-byte v0, p0, Lcom/umeng/message/proguard/j;->f:B

    .line 132
    iput p1, p0, Lcom/umeng/message/proguard/j;->n:I

    .line 133
    iput p2, p0, Lcom/umeng/message/proguard/j;->o:I

    if-lez p3, :cond_0

    if-lez p4, :cond_0

    .line 134
    div-int/2addr p3, p2

    mul-int p3, p3, p2

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    iput p3, p0, Lcom/umeng/message/proguard/j;->g:I

    .line 135
    iput p4, p0, Lcom/umeng/message/proguard/j;->p:I

    return-void
.end method

.method private a()V
    .locals 4

    .line 167
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/umeng/message/proguard/j;->d()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    .line 169
    iput v1, p0, Lcom/umeng/message/proguard/j;->i:I

    .line 170
    iput v1, p0, Lcom/umeng/message/proguard/j;->q:I

    goto :goto_0

    .line 172
    :cond_0
    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [B

    .line 173
    array-length v3, v0

    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 174
    iput-object v2, p0, Lcom/umeng/message/proguard/j;->h:[B

    :goto_0
    return-void
.end method

.method protected static c(B)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private e()V
    .locals 1

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    const/4 v0, 0x0

    .line 238
    iput v0, p0, Lcom/umeng/message/proguard/j;->i:I

    .line 239
    iput v0, p0, Lcom/umeng/message/proguard/j;->q:I

    .line 240
    iput v0, p0, Lcom/umeng/message/proguard/j;->k:I

    .line 241
    iput v0, p0, Lcom/umeng/message/proguard/j;->l:I

    .line 242
    iput-boolean v0, p0, Lcom/umeng/message/proguard/j;->j:Z

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 256
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    .line 259
    check-cast p1, [B

    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/j;->k([B)[B

    move-result-object p1

    return-object p1

    .line 257
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Parameter supplied to Base-N encode is not a byte[]"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected a(I)V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    if-eqz v0, :cond_0

    array-length v0, v0

    iget v1, p0, Lcom/umeng/message/proguard/j;->i:I

    add-int/2addr v1, p1

    if-ge v0, v1, :cond_1

    .line 185
    :cond_0
    invoke-direct {p0}, Lcom/umeng/message/proguard/j;->a()V

    :cond_1
    return-void
.end method

.method abstract a([BII)V
.end method

.method public b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 284
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    .line 285
    check-cast p1, [B

    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/j;->j([B)[B

    move-result-object p1

    return-object p1

    .line 286
    :cond_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 287
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/j;->b(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    .line 289
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Parameter supplied to Base-N decode is not a byte[] or a String"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method abstract b([BII)V
.end method

.method b()Z
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract b(B)Z
.end method

.method public b([BZ)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 378
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 379
    aget-byte v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/umeng/message/proguard/j;->b(B)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz p2, :cond_0

    aget-byte v2, p1, v1

    const/16 v3, 0x3d

    if-eq v2, v3, :cond_1

    aget-byte v2, p1, v1

    .line 380
    invoke-static {v2}, Lcom/umeng/message/proguard/j;->c(B)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public b(Ljava/lang/String;)[B
    .locals 0

    .line 301
    invoke-static {p1}, Lcom/umeng/message/proguard/g;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/j;->j([B)[B

    move-result-object p1

    return-object p1
.end method

.method c()I
    .locals 2

    .line 153
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/umeng/message/proguard/j;->i:I

    iget v1, p0, Lcom/umeng/message/proguard/j;->q:I

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method c([BII)I
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    if-eqz v0, :cond_1

    .line 203
    invoke-virtual {p0}, Lcom/umeng/message/proguard/j;->c()I

    move-result v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 204
    iget-object v0, p0, Lcom/umeng/message/proguard/j;->h:[B

    iget v1, p0, Lcom/umeng/message/proguard/j;->q:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 205
    iget p1, p0, Lcom/umeng/message/proguard/j;->q:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/umeng/message/proguard/j;->q:I

    .line 206
    iget p1, p0, Lcom/umeng/message/proguard/j;->q:I

    iget p2, p0, Lcom/umeng/message/proguard/j;->i:I

    if-lt p1, p2, :cond_0

    const/4 p1, 0x0

    .line 207
    iput-object p1, p0, Lcom/umeng/message/proguard/j;->h:[B

    :cond_0
    return p3

    .line 211
    :cond_1
    iget-boolean p1, p0, Lcom/umeng/message/proguard/j;->j:Z

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public c(Ljava/lang/String;)Z
    .locals 1

    .line 397
    invoke-static {p1}, Lcom/umeng/message/proguard/g;->a(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/umeng/message/proguard/j;->b([BZ)Z

    move-result p1

    return p1
.end method

.method protected d()I
    .locals 1

    const/16 v0, 0x2000

    return v0
.end method

.method public j([B)[B
    .locals 2

    .line 312
    invoke-direct {p0}, Lcom/umeng/message/proguard/j;->e()V

    if-eqz p1, :cond_1

    .line 313
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->b([BII)V

    const/4 v0, -0x1

    .line 317
    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->b([BII)V

    .line 318
    iget p1, p0, Lcom/umeng/message/proguard/j;->i:I

    new-array p1, p1, [B

    .line 319
    array-length v0, p1

    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->c([BII)I

    :cond_1
    :goto_0
    return-object p1
.end method

.method public k([B)[B
    .locals 2

    .line 331
    invoke-direct {p0}, Lcom/umeng/message/proguard/j;->e()V

    if-eqz p1, :cond_1

    .line 332
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 335
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->a([BII)V

    const/4 v0, -0x1

    .line 336
    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->a([BII)V

    .line 337
    iget p1, p0, Lcom/umeng/message/proguard/j;->i:I

    iget v0, p0, Lcom/umeng/message/proguard/j;->q:I

    sub-int/2addr p1, v0

    new-array p1, p1, [B

    .line 338
    array-length v0, p1

    invoke-virtual {p0, p1, v1, v0}, Lcom/umeng/message/proguard/j;->c([BII)I

    :cond_1
    :goto_0
    return-object p1
.end method

.method protected l([B)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 413
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    const/16 v2, 0x3d

    .line 414
    aget-byte v3, p1, v1

    if-eq v2, v3, :cond_2

    aget-byte v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/umeng/message/proguard/j;->b(B)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 p1, 0x1

    return p1

    :cond_3
    return v0
.end method

.method public m([B)J
    .locals 6

    .line 432
    array-length p1, p1

    iget v0, p0, Lcom/umeng/message/proguard/j;->n:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    div-int/2addr p1, v0

    int-to-long v0, p1

    iget p1, p0, Lcom/umeng/message/proguard/j;->o:I

    int-to-long v2, p1

    mul-long v0, v0, v2

    .line 433
    iget p1, p0, Lcom/umeng/message/proguard/j;->g:I

    if-lez p1, :cond_0

    int-to-long v2, p1

    add-long/2addr v2, v0

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    int-to-long v4, p1

    .line 435
    div-long/2addr v2, v4

    iget p1, p0, Lcom/umeng/message/proguard/j;->p:I

    int-to-long v4, p1

    mul-long v2, v2, v4

    add-long/2addr v0, v2

    :cond_0
    return-wide v0
.end method
