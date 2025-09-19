.class final Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;
.super Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Traverser;
.source "ConcurrentHashMapV8.java"

# interfaces
.implements Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$ConcurrentHashMapSpliterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EntrySpliterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Traverser<",
        "TK;TV;>;",
        "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$ConcurrentHashMapSpliterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field est:J

.field final map:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8<",
            "TK;TV;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>([Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;IIIJLio/netty/util/internal/chmv8/ConcurrentHashMapV8;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node<",
            "TK;TV;>;IIIJ",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 3387
    invoke-direct {p0, p1, p2, p3, p4}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Traverser;-><init>([Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;III)V

    .line 3388
    iput-object p7, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->map:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;

    .line 3389
    iput-wide p5, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->est:J

    return-void
.end method


# virtual methods
.method public estimateSize()J
    .locals 2

    .line 3414
    iget-wide v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->est:J

    return-wide v0
.end method

.method public forEachRemaining(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action<",
            "-",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 3401
    :goto_0
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->advance()Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3402
    new-instance v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$MapEntry;

    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->key:Ljava/lang/Object;

    iget-object v0, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->val:Ljava/lang/Object;

    iget-object v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->map:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;

    invoke-direct {v1, v2, v0, v3}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$MapEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;)V

    invoke-interface {p1, v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action;->apply(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void

    .line 3400
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
.end method

.method public tryAdvance(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action<",
            "-",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;)Z"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 3408
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->advance()Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 3410
    :cond_0
    new-instance v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$MapEntry;

    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->key:Ljava/lang/Object;

    iget-object v0, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->val:Ljava/lang/Object;

    iget-object v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->map:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;

    invoke-direct {v1, v2, v0, v3}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$MapEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;)V

    invoke-interface {p1, v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Action;->apply(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    .line 3406
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
.end method

.method public trySplit()Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$ConcurrentHashMapSpliterator;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$ConcurrentHashMapSpliterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 3394
    iget v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->baseIndex:I

    iget v5, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->baseLimit:I

    add-int v1, v0, v5

    const/4 v2, 0x1

    ushr-int/lit8 v4, v1, 0x1

    if-gt v4, v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;

    iget-object v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->tab:[Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    iget v6, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->baseSize:I

    iput v4, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->baseLimit:I

    iget-wide v7, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->est:J

    ushr-long/2addr v7, v2

    iput-wide v7, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->est:J

    iget-object v9, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;->map:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;

    move-object v1, v0

    move-object v2, v3

    move v3, v6

    move-wide v6, v7

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$EntrySpliterator;-><init>([Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;IIIJLio/netty/util/internal/chmv8/ConcurrentHashMapV8;)V

    :goto_0
    return-object v0
.end method
