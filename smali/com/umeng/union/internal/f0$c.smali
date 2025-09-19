.class public Lcom/umeng/union/internal/f0$c;
.super Lcom/umeng/union/internal/g0$d;
.source "UMAdFloatingIcon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/f0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lcom/umeng/union/internal/p;

.field public final synthetic c:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic d:Lcom/umeng/union/internal/u;

.field public final synthetic e:Lcom/umeng/union/internal/f0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/f0;Landroid/app/Activity;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/f0$c;->e:Lcom/umeng/union/internal/f0;

    iput-object p2, p0, Lcom/umeng/union/internal/f0$c;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    iput-object p4, p0, Lcom/umeng/union/internal/f0$c;->c:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p5, p0, Lcom/umeng/union/internal/f0$c;->d:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Lcom/umeng/union/internal/g0$d;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object v0

    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/g0;->b(Landroid/app/Activity;)V

    goto :goto_0

    .line 5
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/f0$c;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/g0;->b(Landroid/app/Activity;)V

    .line 7
    :goto_0
    iget-object v0, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "exposed_duration"

    :try_start_1
    iget-object v2, p0, Lcom/umeng/union/internal/f0$c;->c:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 8
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x8ac

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    .line 11
    iget-object v0, p0, Lcom/umeng/union/internal/f0$c;->d:Lcom/umeng/union/internal/u;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 12
    iget-object v1, p0, Lcom/umeng/union/internal/f0$c;->e:Lcom/umeng/union/internal/f0;

    invoke-static {v1}, Lcom/umeng/union/internal/f0;->b(Lcom/umeng/union/internal/f0;)Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public a(Landroid/view/View;)V
    .locals 4

    .line 13
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clicked"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 14
    iget-object v0, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "exposed_duration"

    :try_start_1
    iget-object v2, p0, Lcom/umeng/union/internal/f0$c;->c:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 15
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/f0$c;->b:Lcom/umeng/union/internal/p;

    new-instance v2, Lcom/umeng/union/internal/f0$c$a;

    invoke-direct {v2, p0, p1}, Lcom/umeng/union/internal/f0$c$a;-><init>(Lcom/umeng/union/internal/f0$c;Landroid/view/View;)V

    invoke-static {v0, v1, v2}, Lcom/umeng/union/internal/w0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 32
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 34
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object p1

    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/union/internal/g0;->b(Landroid/app/Activity;)V

    goto :goto_0

    .line 36
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/f0$c;->a:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/umeng/union/internal/g0;->b(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
