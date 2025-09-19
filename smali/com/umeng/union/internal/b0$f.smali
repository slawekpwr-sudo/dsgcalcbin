.class public Lcom/umeng/union/internal/b0$f;
.super Ljava/lang/Object;
.source "UMAdBannerDisplay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/internal/b0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/umeng/union/internal/b0$a;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Lcom/umeng/union/internal/b0$f;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "exposed_retry_times"

    const-string v1, "banner ad timeout!"

    const-string v2, "Banner"

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/b0;->a()Lcom/umeng/union/internal/c0;

    move-result-object v5

    invoke-virtual {v5}, Lcom/umeng/union/internal/c0;->a()Lcom/umeng/union/internal/e0;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 3
    invoke-virtual {v5}, Lcom/umeng/union/internal/e0;->d()Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    move-result-object v6

    .line 4
    invoke-virtual {v5}, Lcom/umeng/union/internal/e0;->f()Lcom/umeng/union/internal/p;

    move-result-object v5

    if-eqz v6, :cond_0

    if-eqz v5, :cond_0

    .line 6
    invoke-virtual {v6}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v6

    .line 7
    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->i()J

    move-result-wide v8

    sub-long/2addr v8, v6

    const-wide/16 v6, 0x1f4

    cmp-long v10, v8, v6

    if-lez v10, :cond_0

    .line 11
    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    add-int/lit8 v7, v6, 0x1

    const/16 v10, 0x64

    if-ge v6, v10, :cond_0

    .line 13
    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 15
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const/16 v0, 0x803

    .line 22
    invoke-static {v0}, Lcom/umeng/union/internal/b0;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 24
    :try_start_1
    invoke-static {}, Lcom/umeng/union/internal/b0;->b()Ljava/lang/ref/WeakReference;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_2

    :try_start_2
    new-array v0, v3, [Ljava/lang/Object;

    aput-object v1, v0, v4

    .line 35
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    invoke-static {}, Lcom/umeng/union/internal/b0;->c()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 38
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/u;

    if-eqz v0, :cond_1

    .line 40
    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 42
    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_1
    return-void

    .line 43
    :cond_2
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_4

    .line 44
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    .line 48
    :cond_3
    invoke-static {}, Lcom/umeng/union/internal/b0;->a()Lcom/umeng/union/internal/c0;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    new-array v0, v3, [Ljava/lang/Object;

    aput-object v1, v0, v4

    .line 50
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    invoke-static {}, Lcom/umeng/union/internal/b0;->c()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 53
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/u;

    if-eqz v0, :cond_7

    .line 55
    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 57
    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    goto :goto_1

    :cond_4
    :goto_0
    new-array v0, v3, [Ljava/lang/Object;

    aput-object v1, v0, v4

    .line 58
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    invoke-static {}, Lcom/umeng/union/internal/b0;->c()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 61
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/u;

    if-eqz v0, :cond_5

    .line 63
    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 65
    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    :cond_5
    return-void

    :catchall_0
    move-exception v0

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v1, v5, v4

    .line 66
    invoke-static {v2, v5}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 68
    invoke-static {}, Lcom/umeng/union/internal/b0;->c()Ljava/lang/ref/WeakReference;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 69
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/umeng/union/internal/u;

    if-eqz v1, :cond_6

    .line 71
    invoke-virtual {v1}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 73
    sget-object v5, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {v1, v5}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    .line 77
    :cond_6
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v5, "floating banner timeout error:"

    aput-object v5, v1, v4

    .line 79
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-static {v2, v1}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7
    :goto_1
    return-void
.end method
