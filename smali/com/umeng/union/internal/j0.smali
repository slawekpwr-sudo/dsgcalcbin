.class public Lcom/umeng/union/internal/j0;
.super Lcom/umeng/union/internal/w;
.source "UMAdNative.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/UMNativeAD;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Native"


# direct methods
.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/umeng/union/internal/w;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/umeng/union/internal/j0;->b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMNativeAD;

    move-result-object p1

    return-object p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 7
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v1

    if-nez v1, :cond_1

    .line 11
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v1, v2, :cond_0

    return-object v0

    .line 12
    :cond_0
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "native ad slot error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 13
    :cond_1
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->f()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "type:"

    aput-object v2, v0, v1

    .line 14
    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, " request ad failed."

    aput-object v2, v0, v1

    const-string v1, "Native"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 15
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed. code:2000"

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMNativeAD;
    .locals 4

    .line 1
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

    .line 5
    :catch_0
    new-instance v0, Lcom/umeng/union/internal/j0$a;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/j0$a;-><init>(Lcom/umeng/union/internal/j0;Lcom/umeng/union/internal/p;)V

    return-object v0
.end method
