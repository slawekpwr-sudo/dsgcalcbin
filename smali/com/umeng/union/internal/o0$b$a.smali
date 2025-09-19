.class public Lcom/umeng/union/internal/o0$b$a;
.super Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
.source "UMAdSplash.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/ViewGroup;

.field public final synthetic c:I

.field public final synthetic d:Lcom/umeng/union/internal/n0;

.field public final synthetic e:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;ILandroid/view/ViewGroup;ILcom/umeng/union/internal/n0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iput p2, p0, Lcom/umeng/union/internal/o0$b$a;->a:I

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b$a;->b:Landroid/view/ViewGroup;

    iput p4, p0, Lcom/umeng/union/internal/o0$b$a;->c:I

    iput-object p5, p0, Lcom/umeng/union/internal/o0$b$a;->d:Lcom/umeng/union/internal/n0;

    invoke-direct {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached()V
    .locals 2

    .line 1
    new-instance v0, Lcom/umeng/union/internal/o0$b$a$a;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/o0$b$a$a;-><init>(Lcom/umeng/union/internal/o0$b$a;)V

    .line 47
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->b:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDetached()V
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->d:Lcom/umeng/union/internal/n0;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2
    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/n0;->a(Lcom/umeng/union/internal/n0$a;)V

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->d:Lcom/umeng/union/internal/n0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/n0;->b()V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clicked"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    .line 21
    :try_start_1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    invoke-virtual {v0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 22
    invoke-virtual {v0}, Lcom/umeng/union/api/UMUnionApi$SplashAdListener;->onDismissed()V

    .line 24
    :cond_1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 25
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_2
    return-void

    .line 26
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v1, "exposed_duration"

    :try_start_3
    invoke-virtual {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 27
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exposed_skip"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 29
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x8b7

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    goto :goto_0

    .line 30
    :cond_4
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exposed_countdown"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 32
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x8b8

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    goto :goto_0

    .line 35
    :cond_5
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x8b9

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 39
    :goto_0
    :try_start_4
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    invoke-virtual {v0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 40
    invoke-virtual {v0}, Lcom/umeng/union/api/UMUnionApi$SplashAdListener;->onDismissed()V

    .line 42
    :cond_6
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 43
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 44
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    invoke-virtual {v1}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 45
    invoke-virtual {v1}, Lcom/umeng/union/api/UMUnionApi$SplashAdListener;->onDismissed()V

    .line 47
    :cond_7
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_8

    .line 48
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 50
    :cond_8
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_9
    :goto_1
    return-void
.end method
