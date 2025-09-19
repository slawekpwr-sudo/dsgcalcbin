.class public Lcom/umeng/union/internal/a0;
.super Lcom/umeng/union/internal/w;
.source "UMAdBanner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Banner"


# direct methods
.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/umeng/union/internal/w;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public static a(ZLcom/umeng/union/internal/p;Ljava/lang/ref/WeakReference;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/umeng/union/internal/p;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;)",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;"
        }
    .end annotation

    .line 12
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    .line 13
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->p()I

    move-result v1

    .line 14
    invoke-static {v1}, Lcom/umeng/union/UMAdStyle;->a(I)Lcom/umeng/union/UMAdStyle;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "Banner"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_0

    new-array v0, v6, [Ljava/lang/Object;

    .line 16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "type:"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " style:"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-static {v4, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    .line 20
    :cond_0
    invoke-virtual {v2}, Lcom/umeng/union/UMAdStyle;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 21
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/umeng/union/internal/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_2

    :cond_1
    move-object v5, v3

    goto :goto_0

    :cond_2
    new-array v0, v6, [Ljava/lang/Object;

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "material download failed. sid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-static {v4, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 24
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-virtual {v0, p1, v1}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 25
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "material download failed."

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 29
    :cond_3
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->r()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 36
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "load_ts"

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 40
    :catch_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->i()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 41
    new-instance v9, Lcom/umeng/union/internal/a0$a;

    move-object v2, v9

    move v3, p0

    move-object v4, p1

    move-wide v6, v0

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/umeng/union/internal/a0$a;-><init>(ZLcom/umeng/union/internal/p;Landroid/graphics/Bitmap;JLjava/lang/ref/WeakReference;)V

    return-object v9

    :cond_4
    :goto_1
    new-array v0, v6, [Ljava/lang/Object;

    const-string v1, "banner title or content not match."

    aput-object v1, v0, v5

    .line 42
    invoke-static {v4, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 2

    .line 10
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v0, v1, :cond_0

    .line 11
    iget-object v0, p0, Lcom/umeng/union/internal/w;->d:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lcom/umeng/union/internal/a0;->a(ZLcom/umeng/union/internal/p;Ljava/lang/ref/WeakReference;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 6
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 7
    :cond_0
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->f()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "type:"

    aput-object v2, v0, v1

    .line 8
    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, " request ad failed."

    aput-object v2, v0, v1

    const-string v1, "Banner"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 9
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed."

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
