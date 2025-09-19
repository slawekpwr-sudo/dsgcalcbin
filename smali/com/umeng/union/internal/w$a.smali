.class public Lcom/umeng/union/internal/w$a;
.super Ljava/lang/Object;
.source "UMAdLoadModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/w;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/w;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/w;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "Load"

    const-string v1, " consume:"

    const-string v2, "type:"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x4

    .line 1
    :try_start_0
    iget-object v8, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    invoke-virtual {v8}, Lcom/umeng/union/internal/w;->a()Lcom/umeng/union/internal/p;

    move-result-object v8
    :try_end_0
    .catch Lcom/umeng/union/common/UMUnionLoadException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v8, :cond_0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 13
    iget-object v2, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v2, v2, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v2, v7, v5

    aput-object v1, v7, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-wide v4, v4, Lcom/umeng/union/internal/w;->f:J

    sub-long/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    invoke-static {v0, v7}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 14
    :cond_0
    :try_start_1
    iget-object v9, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    invoke-virtual {v9, v8}, Lcom/umeng/union/internal/w;->a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;

    move-result-object v9
    :try_end_1
    .catch Lcom/umeng/union/common/UMUnionLoadException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v9, :cond_1

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 22
    iget-object v2, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v2, v2, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v2, v7, v5

    aput-object v1, v7, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-wide v4, v4, Lcom/umeng/union/internal/w;->f:J

    sub-long/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    invoke-static {v0, v7}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 23
    :cond_1
    :try_start_2
    iget-object v10, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    invoke-static {v10}, Lcom/umeng/union/internal/w;->a(Lcom/umeng/union/internal/w;)Lcom/umeng/union/api/UMUnionApi$AdLoadListener;

    move-result-object v10

    invoke-virtual {v8}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v8

    invoke-interface {v10, v8, v9}, Lcom/umeng/union/api/UMUnionApi$AdLoadListener;->onSuccess(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdDisplay;)V
    :try_end_2
    .catch Lcom/umeng/union/common/UMUnionLoadException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 27
    iget-object v2, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v2, v2, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v2, v7, v5

    aput-object v1, v7, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-wide v4, v4, Lcom/umeng/union/internal/w;->f:J

    sub-long/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    invoke-static {v0, v7}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception v8

    goto :goto_1

    :catch_0
    move-exception v8

    .line 28
    :try_start_3
    iget-object v9, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    invoke-static {v9}, Lcom/umeng/union/internal/w;->a(Lcom/umeng/union/internal/w;)Lcom/umeng/union/api/UMUnionApi$AdLoadListener;

    move-result-object v9

    iget-object v10, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v10, v10, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v8}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v10, v8}, Lcom/umeng/union/api/UMUnionApi$AdLoadListener;->onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 30
    iget-object v2, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v2, v2, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v2, v7, v5

    aput-object v1, v7, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-wide v4, v4, Lcom/umeng/union/internal/w;->f:J

    sub-long/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    invoke-static {v0, v7}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void

    :goto_1
    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    iget-object v2, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-object v2, v2, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v2, v7, v5

    aput-object v1, v7, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v4, p0, Lcom/umeng/union/internal/w$a;->a:Lcom/umeng/union/internal/w;

    iget-wide v4, v4, Lcom/umeng/union/internal/w;->f:J

    sub-long/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    invoke-static {v0, v7}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 31
    throw v8
.end method
