.class final Lio/netty/util/Recycler$Stack;
.super Ljava/lang/Object;
.source "Recycler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/util/Recycler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stack"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private cursor:Lio/netty/util/Recycler$WeakOrderQueue;

.field private elements:[Lio/netty/util/Recycler$DefaultHandle;

.field private volatile head:Lio/netty/util/Recycler$WeakOrderQueue;

.field private final maxCapacity:I

.field final parent:Lio/netty/util/Recycler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/Recycler<",
            "TT;>;"
        }
    .end annotation
.end field

.field private prev:Lio/netty/util/Recycler$WeakOrderQueue;

.field private size:I

.field final thread:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Lio/netty/util/Recycler;Ljava/lang/Thread;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/Recycler<",
            "TT;>;",
            "Ljava/lang/Thread;",
            "I)V"
        }
    .end annotation

    .line 290
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 291
    iput-object p1, p0, Lio/netty/util/Recycler$Stack;->parent:Lio/netty/util/Recycler;

    .line 292
    iput-object p2, p0, Lio/netty/util/Recycler$Stack;->thread:Ljava/lang/Thread;

    .line 293
    iput p3, p0, Lio/netty/util/Recycler$Stack;->maxCapacity:I

    .line 294
    invoke-static {}, Lio/netty/util/Recycler;->access$1400()I

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array p1, p1, [Lio/netty/util/Recycler$DefaultHandle;

    iput-object p1, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    return-void
.end method

.method static synthetic access$300(Lio/netty/util/Recycler$Stack;)[Lio/netty/util/Recycler$DefaultHandle;
    .locals 0

    .line 275
    iget-object p0, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    return-object p0
.end method

.method static synthetic access$400(Lio/netty/util/Recycler$Stack;)I
    .locals 0

    .line 275
    iget p0, p0, Lio/netty/util/Recycler$Stack;->size:I

    return p0
.end method

.method static synthetic access$402(Lio/netty/util/Recycler$Stack;I)I
    .locals 0

    .line 275
    iput p1, p0, Lio/netty/util/Recycler$Stack;->size:I

    return p1
.end method

.method static synthetic access$800(Lio/netty/util/Recycler$Stack;)Lio/netty/util/Recycler$WeakOrderQueue;
    .locals 0

    .line 275
    iget-object p0, p0, Lio/netty/util/Recycler$Stack;->head:Lio/netty/util/Recycler$WeakOrderQueue;

    return-object p0
.end method

.method static synthetic access$802(Lio/netty/util/Recycler$Stack;Lio/netty/util/Recycler$WeakOrderQueue;)Lio/netty/util/Recycler$WeakOrderQueue;
    .locals 0

    .line 275
    iput-object p1, p0, Lio/netty/util/Recycler$Stack;->head:Lio/netty/util/Recycler$WeakOrderQueue;

    return-object p1
.end method


# virtual methods
.method increaseCapacity(I)I
    .locals 2

    .line 298
    iget-object v0, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    array-length v0, v0

    .line 299
    iget v1, p0, Lio/netty/util/Recycler$Stack;->maxCapacity:I

    :cond_0
    shl-int/lit8 v0, v0, 0x1

    if-ge v0, p1, :cond_1

    if-lt v0, v1, :cond_0

    .line 304
    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 305
    iget-object v0, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    array-length v1, v0

    if-eq p1, v1, :cond_2

    .line 306
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/util/Recycler$DefaultHandle;

    iput-object v0, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    :cond_2
    return p1
.end method

.method newHandle()Lio/netty/util/Recycler$DefaultHandle;
    .locals 1

    .line 410
    new-instance v0, Lio/netty/util/Recycler$DefaultHandle;

    invoke-direct {v0, p0}, Lio/netty/util/Recycler$DefaultHandle;-><init>(Lio/netty/util/Recycler$Stack;)V

    return-object v0
.end method

.method pop()Lio/netty/util/Recycler$DefaultHandle;
    .locals 4

    .line 313
    iget v0, p0, Lio/netty/util/Recycler$Stack;->size:I

    if-nez v0, :cond_1

    .line 315
    invoke-virtual {p0}, Lio/netty/util/Recycler$Stack;->scavenge()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 318
    :cond_0
    iget v0, p0, Lio/netty/util/Recycler$Stack;->size:I

    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 321
    iget-object v1, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    aget-object v1, v1, v0

    .line 322
    invoke-static {v1}, Lio/netty/util/Recycler$DefaultHandle;->access$900(Lio/netty/util/Recycler$DefaultHandle;)I

    move-result v2

    invoke-static {v1}, Lio/netty/util/Recycler$DefaultHandle;->access$1300(Lio/netty/util/Recycler$DefaultHandle;)I

    move-result v3

    if-ne v2, v3, :cond_2

    const/4 v2, 0x0

    .line 325
    invoke-static {v1, v2}, Lio/netty/util/Recycler$DefaultHandle;->access$1302(Lio/netty/util/Recycler$DefaultHandle;I)I

    .line 326
    invoke-static {v1, v2}, Lio/netty/util/Recycler$DefaultHandle;->access$902(Lio/netty/util/Recycler$DefaultHandle;I)I

    .line 327
    iput v0, p0, Lio/netty/util/Recycler$Stack;->size:I

    return-object v1

    .line 323
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "recycled multiple times"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method push(Lio/netty/util/Recycler$DefaultHandle;)V
    .locals 4

    .line 391
    invoke-static {p1}, Lio/netty/util/Recycler$DefaultHandle;->access$1300(Lio/netty/util/Recycler$DefaultHandle;)I

    move-result v0

    invoke-static {p1}, Lio/netty/util/Recycler$DefaultHandle;->access$900(Lio/netty/util/Recycler$DefaultHandle;)I

    move-result v1

    or-int/2addr v0, v1

    if-nez v0, :cond_2

    .line 394
    invoke-static {}, Lio/netty/util/Recycler;->access$1700()I

    move-result v0

    invoke-static {p1, v0}, Lio/netty/util/Recycler$DefaultHandle;->access$902(Lio/netty/util/Recycler$DefaultHandle;I)I

    move-result v0

    invoke-static {p1, v0}, Lio/netty/util/Recycler$DefaultHandle;->access$1302(Lio/netty/util/Recycler$DefaultHandle;I)I

    .line 396
    iget v0, p0, Lio/netty/util/Recycler$Stack;->size:I

    .line 397
    iget v1, p0, Lio/netty/util/Recycler$Stack;->maxCapacity:I

    if-lt v0, v1, :cond_0

    return-void

    .line 401
    :cond_0
    iget-object v2, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    array-length v3, v2

    if-ne v0, v3, :cond_1

    shl-int/lit8 v3, v0, 0x1

    .line 402
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lio/netty/util/Recycler$DefaultHandle;

    iput-object v1, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    .line 405
    :cond_1
    iget-object v1, p0, Lio/netty/util/Recycler$Stack;->elements:[Lio/netty/util/Recycler$DefaultHandle;

    aput-object p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 406
    iput v0, p0, Lio/netty/util/Recycler$Stack;->size:I

    return-void

    .line 392
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "recycled already"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method scavenge()Z
    .locals 1

    .line 333
    invoke-virtual {p0}, Lio/netty/util/Recycler$Stack;->scavengeSome()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 338
    iput-object v0, p0, Lio/netty/util/Recycler$Stack;->prev:Lio/netty/util/Recycler$WeakOrderQueue;

    .line 339
    iget-object v0, p0, Lio/netty/util/Recycler$Stack;->head:Lio/netty/util/Recycler$WeakOrderQueue;

    iput-object v0, p0, Lio/netty/util/Recycler$Stack;->cursor:Lio/netty/util/Recycler$WeakOrderQueue;

    const/4 v0, 0x0

    return v0
.end method

.method scavengeSome()Z
    .locals 6

    .line 344
    iget-object v0, p0, Lio/netty/util/Recycler$Stack;->cursor:Lio/netty/util/Recycler$WeakOrderQueue;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 346
    iget-object v0, p0, Lio/netty/util/Recycler$Stack;->head:Lio/netty/util/Recycler$WeakOrderQueue;

    if-nez v0, :cond_0

    return v1

    .line 353
    :cond_0
    iget-object v2, p0, Lio/netty/util/Recycler$Stack;->prev:Lio/netty/util/Recycler$WeakOrderQueue;

    .line 355
    :goto_0
    invoke-virtual {v0, p0}, Lio/netty/util/Recycler$WeakOrderQueue;->transfer(Lio/netty/util/Recycler$Stack;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    goto :goto_4

    .line 360
    :cond_1
    invoke-static {v0}, Lio/netty/util/Recycler$WeakOrderQueue;->access$1500(Lio/netty/util/Recycler$WeakOrderQueue;)Lio/netty/util/Recycler$WeakOrderQueue;

    move-result-object v3

    .line 361
    invoke-static {v0}, Lio/netty/util/Recycler$WeakOrderQueue;->access$1600(Lio/netty/util/Recycler$WeakOrderQueue;)Ljava/lang/ref/WeakReference;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_3

    .line 365
    invoke-virtual {v0}, Lio/netty/util/Recycler$WeakOrderQueue;->hasFinalData()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 367
    :goto_1
    invoke-virtual {v0, p0}, Lio/netty/util/Recycler$WeakOrderQueue;->transfer(Lio/netty/util/Recycler$Stack;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_4

    .line 375
    invoke-static {v2, v3}, Lio/netty/util/Recycler$WeakOrderQueue;->access$1502(Lio/netty/util/Recycler$WeakOrderQueue;Lio/netty/util/Recycler$WeakOrderQueue;)Lio/netty/util/Recycler$WeakOrderQueue;

    goto :goto_2

    :cond_3
    move-object v2, v0

    :cond_4
    :goto_2
    if-eqz v3, :cond_6

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, v3

    goto :goto_0

    :cond_6
    :goto_3
    move-object v0, v3

    .line 385
    :goto_4
    iput-object v2, p0, Lio/netty/util/Recycler$Stack;->prev:Lio/netty/util/Recycler$WeakOrderQueue;

    .line 386
    iput-object v0, p0, Lio/netty/util/Recycler$Stack;->cursor:Lio/netty/util/Recycler$WeakOrderQueue;

    return v1
.end method
