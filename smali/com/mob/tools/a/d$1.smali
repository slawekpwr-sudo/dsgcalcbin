.class Lcom/mob/tools/a/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/d;->a(Ljava/lang/String;)Ljava/util/concurrent/CountDownLatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/util/concurrent/CountDownLatch;

.field final synthetic c:Lcom/mob/tools/a/d;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/d;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iput-object p2, p0, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v1, p0

    .line 105
    iget-object v2, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v2}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;)[B

    move-result-object v2

    monitor-enter v2

    .line 106
    :try_start_0
    sget-object v3, Lcom/mob/tools/b/a;->c:Ljava/lang/ThreadLocal;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 107
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    const/16 v3, 0xb

    const/4 v7, 0x3

    const-wide/16 v8, 0xdac

    const/16 v10, 0x10

    const/4 v11, 0x0

    .line 112
    :try_start_1
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "dhs stch: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v15, v1, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    invoke-static {v14, v15}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/lang/String;)Z

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-array v14, v11, [Ljava/lang/Object;

    invoke-virtual {v12, v13, v14}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 113
    new-instance v12, Ljava/io/File;

    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v13

    const-string v14, "003Scbcb*g"

    invoke-static {v14}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v13, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 114
    iget-object v13, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v14, v1, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    invoke-static {v13, v14}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_1

    .line 117
    invoke-static {v11}, Lcom/mob/tools/a/d;->a(Z)Z

    .line 118
    invoke-static {v12}, Lcom/mob/tools/utils/ResHelper;->deleteFileAndFolder(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 202
    :try_start_2
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v5

    invoke-static {v4, v12, v13}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;J)J

    .line 203
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs ctd: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 204
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    .line 207
    :try_start_3
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->e(Lcom/mob/tools/a/d;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v4

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v4, v0

    .line 209
    :try_start_4
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 211
    :goto_0
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs tt "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v12

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 213
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    cmp-long v6, v4, v8

    if-lez v6, :cond_0

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v4}, Lcom/mob/tools/a/d;->b()I

    move-result v4

    if-ne v4, v10, :cond_0

    .line 214
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "-t-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "-d-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    .line 215
    invoke-static {v5}, Lcom/mob/tools/a/d;->h(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "-l-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->g(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v5

    new-instance v6, Ljava/lang/Throwable;

    .line 217
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v8}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 216
    invoke-virtual {v5, v7, v3, v6, v4}, Lcom/mob/commons/f;->a(IILjava/lang/Throwable;Ljava/lang/String;)V

    .line 218
    :cond_0
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    return-void

    .line 121
    :cond_1
    :try_start_5
    iget-object v13, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v13, v11}, Lcom/mob/tools/a/d;->a(I)V

    .line 123
    iget-object v13, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v14, v1, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    invoke-static {v13, v14}, Lcom/mob/tools/a/d;->b(Lcom/mob/tools/a/d;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 125
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 126
    invoke-static {v11}, Lcom/mob/tools/a/d;->a(Z)Z

    .line 127
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v4

    const/4 v12, -0x1

    const/4 v13, 0x4

    const-string v14, ""

    const-string v15, ""

    invoke-virtual {v4, v12, v13, v14, v15}, Lcom/mob/commons/f;->a(IILjava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 202
    :try_start_6
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v5

    invoke-static {v4, v12, v13}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;J)J

    .line 203
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs ctd: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 204
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    .line 207
    :try_start_7
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->e(Lcom/mob/tools/a/d;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v4

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v4, v0

    .line 209
    :try_start_8
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 211
    :goto_1
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs tt "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v12

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 213
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    cmp-long v6, v4, v8

    if-lez v6, :cond_2

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v4}, Lcom/mob/tools/a/d;->b()I

    move-result v4

    if-ne v4, v10, :cond_2

    .line 214
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "-t-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "-d-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    .line 215
    invoke-static {v5}, Lcom/mob/tools/a/d;->h(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "-l-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->g(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v5

    new-instance v6, Ljava/lang/Throwable;

    .line 217
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v8}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 216
    invoke-virtual {v5, v7, v3, v6, v4}, Lcom/mob/commons/f;->a(IILjava/lang/Throwable;Ljava/lang/String;)V

    .line 218
    :cond_2
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    return-void

    .line 132
    :cond_3
    :try_start_9
    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->isInMainProcess()Z

    move-result v14

    if-nez v14, :cond_5

    .line 133
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 134
    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getPackageName()Ljava/lang/String;

    move-result-object v15

    .line 135
    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_4

    const-string v3, ""

    .line 136
    invoke-virtual {v14, v15, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    :cond_4
    const-string v3, ":"

    const-string v15, ""

    .line 138
    invoke-virtual {v14, v3, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 139
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "_"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 140
    :try_start_a
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dhs cld nm "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v15, v11, [Ljava/lang/Object;

    invoke-virtual {v14, v7, v15}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_2

    :catchall_2
    :cond_5
    move-object v3, v13

    .line 144
    :catchall_3
    :goto_2
    :try_start_b
    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7, v12, v3}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 145
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_6

    const/4 v7, 0x1

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    .line 146
    :goto_3
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "dhs cac: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-array v15, v11, [Ljava/lang/Object;

    invoke-virtual {v12, v14, v15}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 147
    invoke-static {v3}, Lcom/mob/tools/utils/Data;->MD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    if-eqz v7, :cond_9

    .line 149
    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    const/4 v14, 0x5

    invoke-virtual {v7, v14}, Lcom/mob/tools/a/d;->a(I)V

    .line 151
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 152
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dhs m5: "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v14, v8, v9}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    if-nez v7, :cond_7

    .line 154
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    const/4 v7, 0x6

    invoke-virtual {v4, v7}, Lcom/mob/tools/a/d;->a(I)V

    .line 156
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v8, v1, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v3, v13}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    .line 160
    :cond_7
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "dhs tbm: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v9}, Lcom/mob/tools/a/d;->b(Lcom/mob/tools/a/d;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 161
    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7}, Lcom/mob/tools/a/d;->b(Lcom/mob/tools/a/d;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v7

    .line 162
    invoke-virtual {v7, v11, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_4

    :cond_8
    const-string v12, ""

    :goto_4
    move-object v4, v12

    goto :goto_5

    .line 166
    :cond_9
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Lcom/mob/tools/a/d;->a(I)V

    .line 167
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    iget-object v8, v1, Lcom/mob/tools/a/d$1;->a:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v3, v13}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 169
    :goto_5
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "dhs cl:  tm5: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", cm5: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v9}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 172
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_c

    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 174
    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7, v3}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;Ljava/io/File;)V

    .line 175
    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7, v3, v4}, Lcom/mob/tools/a/d;->b(Lcom/mob/tools/a/d;Ljava/io/File;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 177
    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a

    .line 178
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v7

    const-string v8, "dhs l succ"

    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 179
    new-instance v7, Lcom/mob/tools/a/f;

    invoke-direct {v7, v4}, Lcom/mob/tools/a/f;-><init>(Ljava/util/HashMap;)V

    .line 181
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/utils/Data;->MD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/mob/tools/a/d;->d(Lcom/mob/tools/a/d;Ljava/lang/String;)Ljava/lang/String;

    .line 184
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/a/d;->d(Lcom/mob/tools/a/d;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v3

    invoke-virtual {v3, v7}, Lcom/mob/tools/a/c;->b(Lcom/mob/tools/a/a;)Z

    move-result v3

    invoke-static {v3}, Lcom/mob/tools/a/d;->a(Z)Z

    .line 185
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v3, v10}, Lcom/mob/tools/a/d;->a(I)V

    .line 186
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    const-string v4, "dhs fin"

    new-array v7, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v7}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_6

    .line 189
    :cond_a
    :try_start_c
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 190
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 195
    :catchall_4
    :cond_b
    :try_start_d
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    const-string v4, "dhs l fail"

    new-array v7, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v7}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 202
    :cond_c
    :goto_6
    :try_start_e
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-static {v3, v7, v8}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;J)J

    .line 203
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dhs ctd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 204
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v3}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    .line 207
    :try_start_f
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/a/d;->e(Lcom/mob/tools/a/d;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v3

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object v3, v0

    .line 209
    :try_start_10
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 211
    :goto_7
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dhs tt "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 213
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v3

    const-wide/16 v5, 0xdac

    cmp-long v7, v3, v5

    if-lez v7, :cond_d

    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v3}, Lcom/mob/tools/a/d;->b()I

    move-result v3

    if-ne v3, v10, :cond_d

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-t-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "-d-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    .line 215
    invoke-static {v4}, Lcom/mob/tools/a/d;->h(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "-l-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->g(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    .line 217
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xb

    const/4 v7, 0x3

    .line 216
    :goto_8
    invoke-virtual {v4, v7, v6, v5, v3}, Lcom/mob/commons/f;->a(IILjava/lang/Throwable;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    goto/16 :goto_a

    :catchall_6
    move-exception v0

    move-object v3, v0

    .line 199
    :try_start_11
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dhs oops: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v7, v8}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 200
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 202
    :try_start_12
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-static {v3, v7, v8}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;J)J

    .line 203
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dhs ctd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 204
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v3}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 207
    :try_start_13
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/a/d;->e(Lcom/mob/tools/a/d;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v3

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object v3, v0

    .line 209
    :try_start_14
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 211
    :goto_9
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dhs tt "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v11, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 213
    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v3}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v3

    const-wide/16 v5, 0xdac

    cmp-long v7, v3, v5

    if-lez v7, :cond_d

    iget-object v3, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v3}, Lcom/mob/tools/a/d;->b()I

    move-result v3

    if-ne v3, v10, :cond_d

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-t-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "-d-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    .line 215
    invoke-static {v4}, Lcom/mob/tools/a/d;->h(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "-l-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->g(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    .line 217
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xb

    const/4 v7, 0x3

    goto/16 :goto_8

    .line 220
    :cond_d
    :goto_a
    sget-object v3, Lcom/mob/tools/b/a;->c:Ljava/lang/ThreadLocal;

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 221
    monitor-exit v2

    return-void

    :catchall_8
    move-exception v0

    move-object v3, v0

    .line 202
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-static {v4, v7, v8}, Lcom/mob/tools/a/d;->a(Lcom/mob/tools/a/d;J)J

    .line 203
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs ctd: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 204
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 207
    :try_start_15
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->e(Lcom/mob/tools/a/d;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v4

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    goto :goto_b

    :catchall_9
    move-exception v0

    move-object v4, v0

    .line 209
    :try_start_16
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 211
    :goto_b
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dhs tt "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 213
    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v4}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v4

    const-wide/16 v6, 0xdac

    cmp-long v8, v4, v6

    if-lez v8, :cond_e

    iget-object v4, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-virtual {v4}, Lcom/mob/tools/a/d;->b()I

    move-result v4

    if-ne v4, v10, :cond_e

    .line 214
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "-t-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v6}, Lcom/mob/tools/a/d;->f(Lcom/mob/tools/a/d;)J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "-d-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    .line 215
    invoke-static {v5}, Lcom/mob/tools/a/d;->h(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "-l-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v5}, Lcom/mob/tools/a/d;->g(Lcom/mob/tools/a/d;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-static {}, Lcom/mob/commons/f;->a()Lcom/mob/commons/f;

    move-result-object v5

    new-instance v6, Ljava/lang/Throwable;

    .line 217
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/mob/tools/a/d$1;->c:Lcom/mob/tools/a/d;

    invoke-static {v7}, Lcom/mob/tools/a/d;->c(Lcom/mob/tools/a/d;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xb

    const/4 v8, 0x3

    .line 216
    invoke-virtual {v5, v8, v7, v6, v4}, Lcom/mob/commons/f;->a(IILjava/lang/Throwable;Ljava/lang/String;)V

    .line 219
    :cond_e
    throw v3

    :catchall_a
    move-exception v0

    move-object v3, v0

    .line 221
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    throw v3
.end method
