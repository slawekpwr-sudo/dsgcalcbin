.class public Lcom/umeng/union/internal/k0;
.super Lcom/umeng/union/internal/w;
.source "UMAdNotification.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Notification"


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

.method public static a(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/internal/w<",
            "*>;",
            "Lcom/umeng/union/internal/p;",
            ")",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;"
        }
    .end annotation

    .line 12
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->p()I

    move-result v0

    .line 13
    invoke-static {v0}, Lcom/umeng/union/UMAdStyle;->a(I)Lcom/umeng/union/UMAdStyle;

    move-result-object v5

    const/4 v1, 0x0

    const-string v2, "Notification"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v5, :cond_0

    new-array p0, v4, [Ljava/lang/Object;

    .line 15
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notification style:"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, v3

    invoke-static {v2, p0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    .line 18
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    .line 19
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->r()Ljava/lang/String;

    move-result-object v6

    .line 20
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->c()Ljava/lang/String;

    move-result-object v7

    .line 22
    invoke-virtual {v5}, Lcom/umeng/union/UMAdStyle;->a()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 23
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/umeng/union/internal/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_1

    goto :goto_0

    :cond_1
    new-array p0, v4, [Ljava/lang/Object;

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "material download failed. sid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v3

    invoke-static {v2, p0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 26
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p0

    const/16 v0, 0x7d1

    invoke-virtual {p0, p1, v0}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 27
    new-instance p0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string p1, "material download failed."

    invoke-direct {p0, p1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    move-object v8, v1

    .line 33
    :goto_0
    sget-object v9, Lcom/umeng/union/UMAdStyle;->b:Lcom/umeng/union/UMAdStyle;

    if-eq v5, v9, :cond_4

    sget-object v9, Lcom/umeng/union/UMAdStyle;->d:Lcom/umeng/union/UMAdStyle;

    if-ne v5, v9, :cond_3

    goto :goto_1

    .line 38
    :cond_3
    sget-object v9, Lcom/umeng/union/UMAdStyle;->c:Lcom/umeng/union/UMAdStyle;

    if-ne v5, v9, :cond_5

    .line 39
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5

    new-array p0, v4, [Ljava/lang/Object;

    const-string p1, "notification title not match."

    aput-object p1, p0, v3

    .line 40
    invoke-static {v2, p0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    .line 41
    :cond_4
    :goto_1
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_2

    .line 52
    :cond_5
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "load_ts"

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 55
    :catch_0
    new-instance v9, Lcom/umeng/union/internal/k0$a;

    move-object v1, v9

    move-object v2, p0

    move-object v3, p1

    move-object v4, v0

    invoke-direct/range {v1 .. v8}, Lcom/umeng/union/internal/k0$a;-><init>(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;Landroid/content/Context;Lcom/umeng/union/UMAdStyle;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-object v9

    :cond_6
    :goto_2
    new-array p0, v4, [Ljava/lang/Object;

    const-string p1, "notification title or content not match."

    aput-object p1, p0, v3

    .line 56
    invoke-static {v2, p0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 2

    .line 10
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v0, v1, :cond_0

    .line 11
    invoke-static {p0, p1}, Lcom/umeng/union/internal/k0;->a(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 4

    .line 1
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 6
    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->b()I

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    .line 7
    :cond_0
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->f()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "type:"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const/4 v0, 0x2

    const-string v2, " request ad failed."

    aput-object v2, v1, v0

    const-string v0, "Notification"

    .line 8
    invoke-static {v0, v1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 9
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed."

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
