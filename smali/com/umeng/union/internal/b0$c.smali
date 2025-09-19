.class public final Lcom/umeng/union/internal/b0$c;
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
.field public final synthetic a:Lcom/umeng/union/internal/d0;

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic c:Lcom/umeng/union/internal/u;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/d0;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$c;->a:Lcom/umeng/union/internal/d0;

    iput-object p2, p0, Lcom/umeng/union/internal/b0$c;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p3, p0, Lcom/umeng/union/internal/b0$c;->c:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Banner"

    const/4 v1, 0x1

    :try_start_0
    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "banner clicked."

    aput-object v4, v2, v3

    .line 1
    invoke-static {v0, v2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 6
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Lcom/umeng/union/internal/b0;->d()Lcom/umeng/union/internal/b0$f;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7
    invoke-static {}, Lcom/umeng/union/internal/b0;->a()Lcom/umeng/union/internal/c0;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;)V

    .line 9
    iget-object v0, p0, Lcom/umeng/union/internal/b0$c;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "clicked"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 10
    iget-object v0, p0, Lcom/umeng/union/internal/b0$c;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "exposed_duration"

    :try_start_1
    iget-object v2, p0, Lcom/umeng/union/internal/b0$c;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 11
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/b0$c;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v1

    new-instance v2, Lcom/umeng/union/internal/b0$c$a;

    invoke-direct {v2, p0, p1}, Lcom/umeng/union/internal/b0$c$a;-><init>(Lcom/umeng/union/internal/b0$c;Landroid/view/View;)V

    invoke-static {v0, v1, v2}, Lcom/umeng/union/internal/w0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 29
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
