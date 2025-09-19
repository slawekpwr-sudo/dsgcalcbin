.class final Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;
.super Ljava/lang/Object;
.source "IntObjectHashMap.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Lio/netty/util/collection/IntObjectMap$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/util/collection/IntObjectHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IteratorImpl"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lio/netty/util/collection/IntObjectMap$Entry<",
        "TV;>;>;",
        "Lio/netty/util/collection/IntObjectMap$Entry<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private entryIndex:I

.field private nextIndex:I

.field private prevIndex:I

.field final synthetic this$0:Lio/netty/util/collection/IntObjectHashMap;


# direct methods
.method private constructor <init>(Lio/netty/util/collection/IntObjectHashMap;)V
    .locals 0

    .line 467
    iput-object p1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 468
    iput p1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->prevIndex:I

    .line 469
    iput p1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    .line 470
    iput p1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->entryIndex:I

    return-void
.end method

.method synthetic constructor <init>(Lio/netty/util/collection/IntObjectHashMap;Lio/netty/util/collection/IntObjectHashMap$1;)V
    .locals 0

    .line 467
    invoke-direct {p0, p1}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;-><init>(Lio/netty/util/collection/IntObjectHashMap;)V

    return-void
.end method

.method private scanNext()V
    .locals 2

    .line 474
    :cond_0
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v1}, Lio/netty/util/collection/IntObjectHashMap;->access$200(Lio/netty/util/collection/IntObjectHashMap;)[Ljava/lang/Object;

    move-result-object v1

    array-length v1, v1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->access$200(Lio/netty/util/collection/IntObjectHashMap;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    :cond_1
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 482
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 483
    invoke-direct {p0}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->scanNext()V

    .line 485
    :cond_0
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v1}, Lio/netty/util/collection/IntObjectHashMap;->access$300(Lio/netty/util/collection/IntObjectHashMap;)[I

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public key()I
    .locals 2

    .line 516
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->access$300(Lio/netty/util/collection/IntObjectHashMap;)[I

    move-result-object v0

    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->entryIndex:I

    aget v0, v0, v1

    return v0
.end method

.method public next()Lio/netty/util/collection/IntObjectMap$Entry;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/netty/util/collection/IntObjectMap$Entry<",
            "TV;>;"
        }
    .end annotation

    .line 490
    invoke-virtual {p0}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 494
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->nextIndex:I

    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->prevIndex:I

    .line 495
    invoke-direct {p0}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->scanNext()V

    .line 498
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->prevIndex:I

    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->entryIndex:I

    return-object p0

    .line 491
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 467
    invoke-virtual {p0}, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->next()Lio/netty/util/collection/IntObjectMap$Entry;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 2

    .line 504
    iget v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->prevIndex:I

    if-ltz v0, :cond_0

    .line 507
    iget-object v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v1, v0}, Lio/netty/util/collection/IntObjectHashMap;->access$400(Lio/netty/util/collection/IntObjectHashMap;I)V

    const/4 v0, -0x1

    .line 508
    iput v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->prevIndex:I

    return-void

    .line 505
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "next must be called before each remove."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setValue(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 526
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->access$200(Lio/netty/util/collection/IntObjectHashMap;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->entryIndex:I

    invoke-static {p1}, Lio/netty/util/collection/IntObjectHashMap;->access$600(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, v0, v1

    return-void
.end method

.method public value()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 521
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->access$200(Lio/netty/util/collection/IntObjectHashMap;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lio/netty/util/collection/IntObjectHashMap$IteratorImpl;->entryIndex:I

    aget-object v0, v0, v1

    invoke-static {v0}, Lio/netty/util/collection/IntObjectHashMap;->access$500(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
