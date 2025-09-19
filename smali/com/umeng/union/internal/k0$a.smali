.class public final Lcom/umeng/union/internal/k0$a;
.super Lcom/umeng/union/internal/u;
.source "UMAdNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/k0;->a(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field private a:Z

.field public final synthetic b:Lcom/umeng/union/internal/w;

.field public final synthetic c:Lcom/umeng/union/internal/p;

.field public final synthetic d:Landroid/content/Context;

.field public final synthetic e:Lcom/umeng/union/UMAdStyle;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Ljava/lang/String;

.field public final synthetic h:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;Landroid/content/Context;Lcom/umeng/union/UMAdStyle;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/k0$a;->b:Lcom/umeng/union/internal/w;

    iput-object p2, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/k0$a;->d:Landroid/content/Context;

    iput-object p4, p0, Lcom/umeng/union/internal/k0$a;->e:Lcom/umeng/union/UMAdStyle;

    iput-object p5, p0, Lcom/umeng/union/internal/k0$a;->f:Ljava/lang/String;

    iput-object p6, p0, Lcom/umeng/union/internal/k0$a;->g:Ljava/lang/String;

    iput-object p7, p0, Lcom/umeng/union/internal/k0$a;->h:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/umeng/union/internal/u;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lcom/umeng/union/internal/k0$a;->a:Z

    return-void
.end method


# virtual methods
.method public getPrice()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->m()I

    move-result v0

    return v0
.end method

.method public setAdCloseListener(Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 1

    .line 1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string/jumbo v0, "unsupported!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/api/UMUnionApi$AdEventListener;",
            ">(TT;)V"
        }
    .end annotation

    .line 1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string/jumbo v0, "unsupported! pls call UMUnionSDK.setAdCallback(..)"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public show(Landroid/app/Activity;)V
    .locals 7

    .line 1
    iget-boolean p1, p0, Lcom/umeng/union/internal/k0$a;->a:Z

    const-string v0, "Notification"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    new-array p1, v2, [Ljava/lang/Object;

    const-string v2, "already called show."

    aput-object v2, p1, v1

    .line 3
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4
    iget-object p1, p0, Lcom/umeng/union/internal/k0$a;->b:Lcom/umeng/union/internal/w;

    invoke-virtual {p1, v2}, Lcom/umeng/union/internal/w;->a(Ljava/lang/String;)V

    return-void

    .line 8
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p1

    const-string v3, "load_ts"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 10
    iget-object p1, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->h()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v3, p1

    cmp-long p1, v5, v3

    if-lez p1, :cond_1

    .line 12
    :try_start_1
    iget-object p1, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p1

    const-string v3, "exposed_timeout"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    :catch_0
    :try_start_2
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v3, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    const/16 v4, 0x7d8

    invoke-virtual {p1, v3, v4}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 16
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expose timeout, current:"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " config:"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v3}, Lcom/umeng/union/internal/p;->h()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, v1

    .line 17
    invoke-static {v0, v3}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 18
    iget-object v0, p0, Lcom/umeng/union/internal/k0$a;->b:Lcom/umeng/union/internal/w;

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/w;->a(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 31
    iput-boolean v2, p0, Lcom/umeng/union/internal/k0$a;->a:Z

    return-void

    .line 32
    :cond_1
    :try_start_3
    iget-object p1, p0, Lcom/umeng/union/internal/k0$a;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/umeng/union/internal/k0$a;->e:Lcom/umeng/union/UMAdStyle;

    iget-object v4, p0, Lcom/umeng/union/internal/k0$a;->f:Ljava/lang/String;

    iget-object v5, p0, Lcom/umeng/union/internal/k0$a;->g:Ljava/lang/String;

    iget-object v6, p0, Lcom/umeng/union/internal/k0$a;->h:Landroid/graphics/Bitmap;

    invoke-static {p1, v3, v4, v5, v6}, Lcom/umeng/union/internal/m0;->a(Landroid/content/Context;Lcom/umeng/union/UMAdStyle;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/app/Notification;

    move-result-object p1

    .line 33
    iget-object v3, p0, Lcom/umeng/union/internal/k0$a;->d:Landroid/content/Context;

    iget-object v4, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    invoke-static {v3, v4, p1}, Lcom/umeng/union/internal/l0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Landroid/app/Notification;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 34
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    goto :goto_0

    .line 36
    :cond_2
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v3, p0, Lcom/umeng/union/internal/k0$a;->c:Lcom/umeng/union/internal/p;

    const/16 v4, 0x7d2

    invoke-virtual {p1, v3, v4}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    new-array p1, v2, [Ljava/lang/Object;

    const-string v3, "notification show failed, pls check notification switch."

    aput-object v3, p1, v1

    .line 37
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 40
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 42
    :goto_0
    iput-boolean v2, p0, Lcom/umeng/union/internal/k0$a;->a:Z

    return-void

    :catchall_1
    move-exception p1

    iput-boolean v2, p0, Lcom/umeng/union/internal/k0$a;->a:Z

    .line 43
    throw p1
.end method
