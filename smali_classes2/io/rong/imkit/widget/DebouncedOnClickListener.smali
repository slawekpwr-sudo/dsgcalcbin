.class public abstract Lio/rong/imkit/widget/DebouncedOnClickListener;
.super Ljava/lang/Object;
.source "DebouncedOnClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final DEFAULT_MIN_INTERNAL:J = 0x1f4L


# instance fields
.field private mClickMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mMinInterval:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 24
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/widget/DebouncedOnClickListener;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-wide p1, p0, Lio/rong/imkit/widget/DebouncedOnClickListener;->mMinInterval:J

    .line 20
    new-instance p1, Ljava/util/WeakHashMap;

    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/DebouncedOnClickListener;->mClickMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 29
    iget-object v0, p0, Lio/rong/imkit/widget/DebouncedOnClickListener;->mClickMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 32
    iget-object v3, p0, Lio/rong/imkit/widget/DebouncedOnClickListener;->mClickMap:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    iget-wide v3, p0, Lio/rong/imkit/widget/DebouncedOnClickListener;->mMinInterval:J

    cmp-long v0, v1, v3

    if-lez v0, :cond_1

    .line 34
    :cond_0
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/DebouncedOnClickListener;->onDebouncedClick(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public abstract onDebouncedClick(Landroid/view/View;)V
.end method
