.class public Lcom/umeng/union/internal/h0;
.super Lcom/umeng/union/internal/w;
.source "UMAdInterstitial.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Interstitial"


# instance fields
.field private h:Lcom/umeng/union/internal/i0;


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

.method public static synthetic a(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/i0;)Lcom/umeng/union/internal/i0;
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    return-object p1
.end method

.method public static synthetic a(Lcom/umeng/union/internal/h0;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/w;->d:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
    .locals 4

    .line 30
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const-string v1, "Interstitial"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string p3, "activity has finished skip."

    aput-object p3, p1, v2

    .line 31
    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 32
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    const/16 p3, 0x7dd

    invoke-virtual {p1, p2, p3}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 35
    :cond_0
    invoke-static {p1}, Lcom/umeng/union/internal/x0;->a(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array p1, v3, [Ljava/lang/Object;

    const-string p3, "interstitial ad: activity window not match skipped."

    aput-object p3, p1, v2

    .line 36
    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    const/16 p3, 0x7db

    invoke-virtual {p1, p2, p3}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 40
    :cond_1
    iget-object v0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 41
    iget-object v0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/i0;->dismiss()V

    .line 43
    :cond_2
    new-instance v0, Lcom/umeng/union/internal/i0;

    invoke-direct {v0, p1}, Lcom/umeng/union/internal/i0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    .line 44
    invoke-virtual {v0, p3}, Lcom/umeng/union/internal/i0;->a(Landroid/graphics/Bitmap;)V

    .line 45
    new-instance p1, Lcom/umeng/union/internal/h0$b;

    invoke-direct {p1, p0, p2, p4}, Lcom/umeng/union/internal/h0$b;-><init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/u;)V

    .line 98
    iget-object v0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/i0;->a(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    .line 99
    iget-object v0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    new-instance v1, Lcom/umeng/union/internal/h0$c;

    invoke-direct {v1, p0, p3}, Lcom/umeng/union/internal/h0$c;-><init>(Lcom/umeng/union/internal/h0;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 111
    iget-object p3, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    new-instance v0, Lcom/umeng/union/internal/h0$d;

    invoke-direct {v0, p0, p2, p1, p4}, Lcom/umeng/union/internal/h0$d;-><init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V

    invoke-virtual {p3, v0}, Lcom/umeng/union/internal/i0;->a(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object p3, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    new-instance v0, Lcom/umeng/union/internal/h0$e;

    invoke-direct {v0, p0, p2, p1, p4}, Lcom/umeng/union/internal/h0$e;-><init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V

    invoke-virtual {p3, v0}, Lcom/umeng/union/internal/i0;->b(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object p1, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    invoke-virtual {p1}, Lcom/umeng/union/internal/i0;->show()V

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/h0;Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/umeng/union/internal/h0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V

    return-void
.end method

.method public static synthetic b(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/internal/i0;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/h0;->h:Lcom/umeng/union/internal/i0;

    return-object p0
.end method

.method public static synthetic c(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 5

    .line 14
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    .line 15
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/umeng/union/internal/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 22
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

    .line 26
    :catch_0
    new-instance v1, Lcom/umeng/union/internal/h0$a;

    invoke-direct {v1, p0, p1, v0}, Lcom/umeng/union/internal/h0$a;-><init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V

    return-object v1

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 27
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

    const-string v1, "Interstitial"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 28
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-virtual {v0, p1, v1}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 29
    new-instance p1, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v0, "material download failed."

    invoke-direct {p1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 3

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 9
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 11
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

    .line 12
    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, " request ad failed."

    aput-object v2, v0, v1

    const-string v1, "Interstitial"

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 13
    new-instance v0, Lcom/umeng/union/common/UMUnionLoadException;

    const-string v1, "request ad failed. code:2000"

    invoke-direct {v0, v1}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
