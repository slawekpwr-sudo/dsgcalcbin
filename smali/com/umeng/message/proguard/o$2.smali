.class Lcom/umeng/message/proguard/o$2;
.super Ljava/lang/Object;
.source "UPushActivityMonitor.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/proguard/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/o;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/o;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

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

    .line 105
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->c(Lcom/umeng/message/proguard/o;)Lcom/umeng/message/proguard/n;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/n;->c(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    .line 87
    :try_start_0
    iget-object p1, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/umeng/message/proguard/o;->b(Lcom/umeng/message/proguard/o;Z)Z

    .line 88
    iget-object p1, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {p1}, Lcom/umeng/message/proguard/o;->e(Lcom/umeng/message/proguard/o;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->d(Lcom/umeng/message/proguard/o;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    iget-object p1, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {p1}, Lcom/umeng/message/proguard/o;->e(Lcom/umeng/message/proguard/o;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->d(Lcom/umeng/message/proguard/o;)Ljava/lang/Runnable;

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

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lcom/umeng/message/proguard/o;->a(Lcom/umeng/message/proguard/o;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 73
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/umeng/message/proguard/o;->b(Lcom/umeng/message/proguard/o;Z)Z

    .line 74
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->e(Lcom/umeng/message/proguard/o;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v1}, Lcom/umeng/message/proguard/o;->d(Lcom/umeng/message/proguard/o;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 75
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/umeng/message/proguard/o;->a(Lcom/umeng/message/proguard/o;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 79
    :goto_0
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->c(Lcom/umeng/message/proguard/o;)Lcom/umeng/message/proguard/n;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/n;->b(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/umeng/message/proguard/o$2;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->c(Lcom/umeng/message/proguard/o;)Lcom/umeng/message/proguard/n;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/n;->a(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
