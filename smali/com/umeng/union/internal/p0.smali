.class public Lcom/umeng/union/internal/p0;
.super Lcom/umeng/union/internal/w;
.source "UMAdUndefine.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/union/internal/w<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Ljava/lang/String; = "Auto"

.field private static h:Ljava/lang/Runnable;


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

.method private static b(Landroid/app/Activity;)V
    .locals 3

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/r0;->j()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/internal/p0;->h:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 5
    invoke-static {v0}, Lcom/umeng/union/internal/h;->c(Ljava/lang/Runnable;)V

    .line 7
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 8
    new-instance v0, Lcom/umeng/union/internal/p0$b;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/p0$b;-><init>(Ljava/lang/Class;)V

    .line 40
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object p0

    invoke-virtual {p0}, Lcom/umeng/union/internal/r0;->c()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/umeng/union/internal/h;->a(Ljava/lang/Runnable;J)Ljava/lang/Runnable;

    move-result-object p0

    sput-object p0, Lcom/umeng/union/internal/p0;->h:Ljava/lang/Runnable;

    return-void
.end method

.method public static c(Landroid/app/Activity;)V
    .locals 0

    .line 1
    :try_start_0
    invoke-static {p0}, Lcom/umeng/union/internal/p0;->b(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .locals 3

    .line 8
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 9
    invoke-static {p0, p1}, Lcom/umeng/union/internal/k0;->a(Lcom/umeng/union/internal/w;Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;

    move-result-object v2

    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 11
    invoke-static {v0, p1, v2}, Lcom/umeng/union/internal/a0;->a(ZLcom/umeng/union/internal/p;Ljava/lang/ref/WeakReference;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 13
    new-instance p1, Lcom/umeng/union/internal/p0$a;

    invoke-direct {p1, p0}, Lcom/umeng/union/internal/p0$a;-><init>(Lcom/umeng/union/internal/p0;)V

    invoke-virtual {v2, p1}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V

    :cond_1
    :goto_0
    return-object v2
.end method

.method public a()Lcom/umeng/union/internal/p;
    .locals 3

    .line 1
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/n;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lcom/umeng/union/internal/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/m;->a()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "auto request ad failed."

    aput-object v2, v0, v1

    const-string v1, "Auto"

    .line 3
    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0

    .line 6
    :cond_0
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->b()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 7
    :cond_1
    new-instance v1, Lcom/umeng/union/common/UMUnionLoadException;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->f()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/union/common/UMUnionLoadException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
