.class public Lcom/umeng/union/internal/j$b;
.super Ljava/lang/Object;
.source "UMUnionActivityMonitor.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/internal/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/j;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->c(Lcom/umeng/union/internal/j;)Lcom/umeng/union/internal/i;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/i;->a(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/umeng/union/internal/j;->b(Lcom/umeng/union/internal/j;Z)Z

    .line 2
    iget-object p1, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {p1}, Lcom/umeng/union/internal/j;->e(Lcom/umeng/union/internal/j;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->d(Lcom/umeng/union/internal/j;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3
    iget-object p1, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {p1}, Lcom/umeng/union/internal/j;->e(Lcom/umeng/union/internal/j;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->d(Lcom/umeng/union/internal/j;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lcom/umeng/union/internal/j;->a(Lcom/umeng/union/internal/j;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/umeng/union/internal/j;->b(Lcom/umeng/union/internal/j;Z)Z

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->e(Lcom/umeng/union/internal/j;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v1}, Lcom/umeng/union/internal/j;->d(Lcom/umeng/union/internal/j;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/umeng/union/internal/j;->a(Lcom/umeng/union/internal/j;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 8
    :goto_0
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->c(Lcom/umeng/union/internal/j;)Lcom/umeng/union/internal/i;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9
    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/i;->b(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j$b;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->c(Lcom/umeng/union/internal/j;)Lcom/umeng/union/internal/i;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/i;->c(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
