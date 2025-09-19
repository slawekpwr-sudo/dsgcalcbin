.class public Lcom/umeng/union/internal/o0;
.super Lcom/umeng/union/internal/w;
.source "UMAdSplash.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/UMSplashAD;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Splash"


# instance fields
.field private h:Ljava/lang/Runnable;

.field private i:Ljava/lang/Runnable;

.field private volatile j:Z


# direct methods
.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMSplashAD;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/umeng/union/internal/w;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/umeng/union/internal/o0;->h:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static synthetic a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/umeng/union/internal/o0;->h:Ljava/lang/Runnable;

    return-object p1
.end method

.method public static synthetic a(Lcom/umeng/union/internal/o0;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/umeng/union/internal/o0;->j:Z

    return p1
.end method

.method private d()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0;->i:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0;->i:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/umeng/union/internal/o0;->i:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 0

    .line 4
    invoke-virtual {p0, p1}, Lcom/umeng/union/internal/o0;->b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMSplashAD;

    move-result-object p1

    return-object p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 4

    .line 5
    iget-object v0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 7
    invoke-direct {p0}, Lcom/umeng/union/internal/o0;->d()V

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "type:"

    aput-object v3, v0, v2

    .line 8
    iget-object v2, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v2, 0x2

    const-string v3, " request ad failed."

    aput-object v3, v0, v2

    const-string v2, "Splash"

    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 9
    iget-boolean v0, p0, Lcom/umeng/union/internal/o0;->j:Z

    if-eqz v0, :cond_0

    return-object v1

    .line 12
    :cond_0
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed. code:2000"

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_1
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v2

    if-eqz v2, :cond_3

    .line 16
    invoke-direct {p0}, Lcom/umeng/union/internal/o0;->d()V

    .line 17
    iget-boolean v2, p0, Lcom/umeng/union/internal/o0;->j:Z

    if-eqz v2, :cond_2

    return-object v1

    .line 20
    :cond_2
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->f()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 22
    :cond_3
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-eq v2, v3, :cond_5

    .line 23
    invoke-direct {p0}, Lcom/umeng/union/internal/o0;->d()V

    .line 24
    iget-boolean v2, p0, Lcom/umeng/union/internal/o0;->j:Z

    if-eqz v2, :cond_4

    return-object v1

    .line 27
    :cond_4
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "splash ad slot error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    return-object v0
.end method

.method public b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMSplashAD;
    .locals 10

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v3

    .line 2
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/umeng/union/internal/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    const/4 v0, 0x0

    const-string v1, "Splash"

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-nez v4, :cond_1

    new-array v3, v5, [Ljava/lang/Object;

    .line 4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "material download failed. sid:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {v1, v3}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    const/16 v2, 0x7d1

    invoke-virtual {v1, p1, v2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 6
    invoke-direct {p0}, Lcom/umeng/union/internal/o0;->d()V

    .line 7
    iget-boolean p1, p0, Lcom/umeng/union/internal/o0;->j:Z

    if-eqz p1, :cond_0

    return-object v0

    .line 10
    :cond_0
    new-instance p1, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v0, "material download failed."

    invoke-direct {p1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 12
    :cond_1
    invoke-direct {p0}, Lcom/umeng/union/internal/o0;->d()V

    .line 13
    iget-boolean v6, p0, Lcom/umeng/union/internal/o0;->j:Z

    if-eqz v6, :cond_2

    new-array v3, v5, [Ljava/lang/Object;

    .line 14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "splash load timeout. sid:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-static {v1, v3}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 15
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    const/16 v2, 0x7e9

    invoke-virtual {v1, p1, v2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 16
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    return-object v0

    .line 19
    :cond_2
    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->v()Z

    move-result v0

    invoke-direct {v6, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 20
    new-instance v7, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v7, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 22
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "load_ts"

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    invoke-virtual {v0, v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 26
    :catch_0
    new-instance v8, Lcom/umeng/union/internal/o0$b;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v5, v6

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/umeng/union/internal/o0$b;-><init>(Lcom/umeng/union/internal/o0;Lcom/umeng/union/internal/p;Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-object v8
.end method

.method public c()V
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/umeng/union/internal/w;->c()V

    .line 2
    new-instance v0, Lcom/umeng/union/internal/o0$a;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/o0$a;-><init>(Lcom/umeng/union/internal/o0;)V

    iput-object v0, p0, Lcom/umeng/union/internal/o0;->i:Ljava/lang/Runnable;

    .line 13
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0;->i:Ljava/lang/Runnable;

    iget v2, p0, Lcom/umeng/union/internal/w;->e:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
