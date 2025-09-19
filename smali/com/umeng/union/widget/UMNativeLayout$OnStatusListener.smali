.class public abstract Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
.super Ljava/lang/Object;
.source "UMNativeLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/widget/UMNativeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "OnStatusListener"
.end annotation


# instance fields
.field private final duration:Ljava/util/concurrent/atomic/AtomicLong;

.field private final start:Ljava/util/concurrent/atomic/AtomicLong;

.field private visible:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, -0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    .line 3
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->duration:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->visible:Z

    return-void
.end method


# virtual methods
.method public final getDuration()J
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->duration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 2
    iget-object v2, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v4, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    :cond_0
    return-wide v0
.end method

.method public abstract onAttached()V
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public abstract onDetached()V
.end method

.method public final onVisibleChanged(Z)V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->visible:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 4
    :cond_0
    iput-boolean p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->visible:Z

    const-wide/16 v0, -0x1

    if-eqz p1, :cond_1

    .line 7
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-nez p1, :cond_3

    .line 8
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    goto :goto_0

    .line 11
    :cond_1
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-eqz p1, :cond_2

    .line 12
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->duration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    add-long/2addr v2, v4

    iget-object v4, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {p1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 14
    :cond_2
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->start:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_3
    :goto_0
    return-void
.end method
