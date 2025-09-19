.class public Lcom/umeng/union/internal/j0$a$a;
.super Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
.source "UMAdNative.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/j0$a;->bindView(Landroid/content/Context;Lcom/umeng/union/widget/UMNativeLayout;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private a:Z

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout;

.field public final synthetic c:Lcom/umeng/union/internal/j0$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j0$a;Lcom/umeng/union/widget/UMNativeLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iput-object p2, p0, Lcom/umeng/union/internal/j0$a$a;->b:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-direct {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "load_ts"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const/4 v0, 0x1

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lcom/umeng/union/internal/j0$a$a;->a:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->h()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    .line 6
    :try_start_1
    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "exposed_timeout"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 9
    :catch_0
    :try_start_2
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    iget-object v4, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v4, v4, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    const/16 v5, 0x834

    invoke-virtual {v1, v4, v5}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "expose timeout, current:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " config:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v2, v2, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v2}, Lcom/umeng/union/internal/p;->h()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v2, "Native"

    :try_start_3
    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    .line 11
    invoke-static {v2, v3}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 13
    iget-object v2, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    invoke-virtual {v2}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v2

    if-eqz v2, :cond_0

    const/16 v3, 0x7da

    .line 14
    invoke-virtual {v2, v3, v1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 19
    :cond_0
    iput-boolean v0, p0, Lcom/umeng/union/internal/j0$a$a;->a:Z

    return-void

    :cond_1
    iput-boolean v0, p0, Lcom/umeng/union/internal/j0$a$a;->a:Z

    .line 21
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->b:Lcom/umeng/union/widget/UMNativeLayout;

    new-instance v1, Lcom/umeng/union/internal/j0$a$a$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/j0$a$a$a;-><init>(Lcom/umeng/union/internal/j0$a$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v1

    .line 22
    iput-boolean v0, p0, Lcom/umeng/union/internal/j0$a$a;->a:Z

    .line 23
    throw v1
.end method

.method public onDetached()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exposed_timeout"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "exposed_duration"

    if-eqz v0, :cond_0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 4
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x898

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "clicked"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 11
    :cond_1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 12
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$a;->c:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x899

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
