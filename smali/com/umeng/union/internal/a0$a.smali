.class public final Lcom/umeng/union/internal/a0$a;
.super Lcom/umeng/union/internal/u;
.source "UMAdBanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/a0;->a(ZLcom/umeng/union/internal/p;Ljava/lang/ref/WeakReference;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field private a:Z

.field public final synthetic b:Z

.field public final synthetic c:Lcom/umeng/union/internal/p;

.field public final synthetic d:Landroid/graphics/Bitmap;

.field public final synthetic e:J

.field public final synthetic f:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(ZLcom/umeng/union/internal/p;Landroid/graphics/Bitmap;JLjava/lang/ref/WeakReference;)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/umeng/union/internal/a0$a;->b:Z

    iput-object p2, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/a0$a;->d:Landroid/graphics/Bitmap;

    iput-wide p4, p0, Lcom/umeng/union/internal/a0$a;->e:J

    iput-object p6, p0, Lcom/umeng/union/internal/a0$a;->f:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/umeng/union/internal/u;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void
.end method


# virtual methods
.method public getPrice()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->m()I

    move-result v0

    return v0
.end method

.method public show(Landroid/app/Activity;)V
    .locals 9

    .line 1
    iget-boolean v0, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    const/16 v1, 0x7da

    const-string v2, "Banner"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    const-string p1, "already called show."

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v3

    .line 3
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5
    invoke-virtual {p0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void

    .line 11
    :cond_1
    :try_start_0
    iget-boolean v0, p0, Lcom/umeng/union/internal/a0$a;->b:Z

    if-eqz v0, :cond_2

    .line 12
    new-instance p1, Lcom/umeng/union/internal/d0;

    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    iget-object v1, p0, Lcom/umeng/union/internal/a0$a;->d:Landroid/graphics/Bitmap;

    invoke-direct {p1, v0, v1}, Lcom/umeng/union/internal/d0;-><init>(Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V

    iget-wide v0, p0, Lcom/umeng/union/internal/a0$a;->e:J

    invoke-static {p1, v0, v1, p0}, Lcom/umeng/union/internal/b0;->a(Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    .line 60
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v5, "load_ts"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    .line 62
    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->h()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v5, v0

    cmp-long v0, v7, v5

    if-lez v0, :cond_4

    .line 64
    :try_start_2
    iget-object p1, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "exposed_timeout"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    :catch_0
    :try_start_3
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    const/16 v5, 0x7d9

    invoke-virtual {p1, v0, v5}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "expose timeout, current:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " config:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->h()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v3

    .line 69
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    invoke-virtual {p0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 72
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 104
    :cond_3
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    .line 105
    :cond_4
    :try_start_4
    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->f:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_5

    .line 106
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x7d5

    const-string v5, "activity has finished skip."

    if-eqz p1, :cond_8

    .line 111
    :try_start_5
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-eqz v6, :cond_6

    new-array p1, v4, [Ljava/lang/Object;

    aput-object v5, p1, v3

    .line 112
    invoke-static {v2, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1, v0, v1}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 131
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    :cond_6
    if-eq p1, v0, :cond_7

    :try_start_6
    new-array v0, v4, [Ljava/lang/Object;

    const-string v1, "current activity not match request activity."

    aput-object v1, v0, v3

    .line 132
    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    :cond_7
    new-instance v0, Lcom/umeng/union/internal/d0;

    iget-object v1, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    iget-object v5, p0, Lcom/umeng/union/internal/a0$a;->d:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v5}, Lcom/umeng/union/internal/d0;-><init>(Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V

    iget-wide v5, p0, Lcom/umeng/union/internal/a0$a;->e:J

    invoke-static {p1, v0, v5, v6, p0}, Lcom/umeng/union/internal/b0;->c(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 146
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    :cond_8
    if-eqz v0, :cond_a

    .line 147
    :try_start_7
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_1

    .line 152
    :cond_9
    new-instance p1, Lcom/umeng/union/internal/d0;

    iget-object v1, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    iget-object v5, p0, Lcom/umeng/union/internal/a0$a;->d:Landroid/graphics/Bitmap;

    invoke-direct {p1, v1, v5}, Lcom/umeng/union/internal/d0;-><init>(Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V

    iget-wide v5, p0, Lcom/umeng/union/internal/a0$a;->e:J

    invoke-static {v0, p1, v5, v6, p0}, Lcom/umeng/union/internal/b0;->c(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V

    goto :goto_2

    :cond_a
    :goto_1
    new-array p1, v4, [Ljava/lang/Object;

    aput-object v5, p1, v3

    .line 153
    invoke-static {v2, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 154
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/a0$a;->c:Lcom/umeng/union/internal/p;

    invoke-virtual {p1, v0, v1}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 161
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    :catchall_0
    move-exception p1

    const/4 v0, 0x2

    :try_start_8
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ad show error:"

    aput-object v1, v0, v3

    .line 162
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v4

    invoke-static {v2, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 164
    :goto_2
    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    return-void

    :catchall_1
    move-exception p1

    iput-boolean v4, p0, Lcom/umeng/union/internal/a0$a;->a:Z

    .line 165
    throw p1
.end method
