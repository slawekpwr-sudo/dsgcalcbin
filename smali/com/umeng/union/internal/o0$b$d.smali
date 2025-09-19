.class public Lcom/umeng/union/internal/o0$b$d;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic b:Landroid/view/ViewGroup;

.field public final synthetic c:Lcom/umeng/union/widget/UMNativeLayout;

.field public final synthetic d:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b$d;->a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b$d;->b:Landroid/view/ViewGroup;

    iput-object p4, p0, Lcom/umeng/union/internal/o0$b$d;->c:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v1}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v2, v2, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v2}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4
    :cond_0
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 5
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "clicked"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 6
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "exposed_duration"

    :try_start_1
    iget-object v3, p0, Lcom/umeng/union/internal/o0$b$d;->a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v3}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 7
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v2, v2, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    new-instance v3, Lcom/umeng/union/internal/o0$b$d$a;

    invoke-direct {v3, p0, p1}, Lcom/umeng/union/internal/o0$b$d$a;-><init>(Lcom/umeng/union/internal/o0$b$d;Landroid/view/View;)V

    invoke-static {v1, v2, v3}, Lcom/umeng/union/internal/w0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "click error:"

    aput-object v3, v1, v2

    .line 40
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "Splash"

    invoke-static {p1, v1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
