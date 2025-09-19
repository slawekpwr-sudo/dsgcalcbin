.class public Lcom/umeng/union/internal/f0;
.super Lcom/umeng/union/internal/w;
.source "UMAdFloatingIcon.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "FloatingIcon"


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

.method public static synthetic a(Lcom/umeng/union/internal/f0;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/w;->d:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
    .locals 10

    .line 28
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const-string v1, "FloatingIcon"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string p3, "activity has finished skip."

    aput-object p3, p1, v2

    .line 29
    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    const/16 p3, 0x7e5

    invoke-virtual {p1, p2, p3}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 33
    :cond_0
    invoke-static {p1}, Lcom/umeng/union/internal/x0;->a(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array p1, v3, [Ljava/lang/Object;

    const-string p3, "float icon: activity window not match skipped."

    aput-object p3, p1, v2

    .line 34
    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    const/16 p3, 0x7e8

    invoke-virtual {p1, p2, p3}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 39
    :cond_1
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/umeng/union/internal/r0;->a(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 40
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p3

    const/16 p4, 0x7e6

    invoke-virtual {p3, p2, p4}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string p3, "current activity not allow show ad:"

    aput-object p3, p2, v2

    .line 41
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v3

    invoke-static {v1, p2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 45
    :cond_2
    new-instance v8, Lcom/umeng/union/internal/f0$b;

    invoke-direct {v8, p0, p2, p4}, Lcom/umeng/union/internal/f0$b;-><init>(Lcom/umeng/union/internal/f0;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/u;)V

    .line 87
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object v0

    invoke-virtual {v0, p1, p3, p2}, Lcom/umeng/union/internal/g0;->a(Landroid/app/Activity;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/p;)V

    .line 88
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object p3

    invoke-virtual {p3}, Lcom/umeng/union/internal/g0;->c()Lcom/umeng/union/internal/z0;

    move-result-object p3

    invoke-virtual {p3, v8}, Lcom/umeng/union/widget/UMNativeLayout;->setOnStatusListener(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    .line 89
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object p3

    new-instance v0, Lcom/umeng/union/internal/f0$c;

    move-object v4, v0

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v9, p4

    invoke-direct/range {v4 .. v9}, Lcom/umeng/union/internal/f0$c;-><init>(Lcom/umeng/union/internal/f0;Landroid/app/Activity;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V

    invoke-virtual {p3, v0}, Lcom/umeng/union/internal/g0;->a(Lcom/umeng/union/internal/g0$d;)V

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/f0;Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/umeng/union/internal/f0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V

    return-void
.end method

.method public static synthetic b(Lcom/umeng/union/internal/f0;)Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 5

    .line 13
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    .line 14
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/umeng/union/internal/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 21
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

    .line 24
    :catch_0
    new-instance v1, Lcom/umeng/union/internal/f0$a;

    invoke-direct {v1, p0, p1, v0}, Lcom/umeng/union/internal/f0$a;-><init>(Lcom/umeng/union/internal/f0;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V

    return-object v1

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 25
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "material download failed. sid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "FloatingIcon"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 26
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-virtual {v0, p1, v1}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 27
    new-instance p1, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v0, "material download failed."

    invoke-direct {p1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 3

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 10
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

    .line 11
    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, " request ad failed."

    aput-object v2, v0, v1

    const-string v1, "FloatingIcon"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 12
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed. code:2000"

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
