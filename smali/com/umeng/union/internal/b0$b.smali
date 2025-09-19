.class public final Lcom/umeng/union/internal/b0$b;
.super Ljava/lang/Object;
.source "UMAdBannerDisplay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0;->b(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/u;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$b;->a:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const-string v0, "Banner"

    const/4 v1, 0x1

    :try_start_0
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "banner ad closed!"

    aput-object v3, v1, v2

    .line 1
    invoke-static {v0, v1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    if-nez p1, :cond_0

    return-void

    .line 6
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/umeng/union/internal/b0;->d()Lcom/umeng/union/internal/b0$f;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/16 v0, 0x802

    .line 8
    invoke-static {v0}, Lcom/umeng/union/internal/b0;->a(I)V

    .line 9
    invoke-static {}, Lcom/umeng/union/internal/b0;->a()Lcom/umeng/union/internal/c0;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;)V

    .line 10
    iget-object p1, p0, Lcom/umeng/union/internal/b0$b;->a:Lcom/umeng/union/internal/u;

    invoke-virtual {p1}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 12
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {p1, v0}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 15
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
