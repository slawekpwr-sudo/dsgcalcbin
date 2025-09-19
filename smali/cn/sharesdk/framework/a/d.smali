.class public Lcn/sharesdk/framework/a/d;
.super Lcn/sharesdk/framework/utils/f;
.source "StatisticsLogger.java"


# static fields
.field private static b:Lcn/sharesdk/framework/a/d;


# instance fields
.field private c:Lcn/sharesdk/framework/a/a;

.field private d:Landroid/os/Handler;

.field private e:Z

.field private f:J

.field private g:Ljava/io/File;

.field private h:Lcom/mob/tools/utils/FileLocker;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 55
    invoke-direct {p0}, Lcn/sharesdk/framework/utils/f;-><init>()V

    .line 56
    invoke-static {}, Lcn/sharesdk/framework/a/a;->a()Lcn/sharesdk/framework/a/a;

    move-result-object v0

    iput-object v0, p0, Lcn/sharesdk/framework/a/d;->c:Lcn/sharesdk/framework/a/a;

    .line 57
    new-instance v0, Lcom/mob/tools/utils/FileLocker;

    invoke-direct {v0}, Lcom/mob/tools/utils/FileLocker;-><init>()V

    iput-object v0, p0, Lcn/sharesdk/framework/a/d;->h:Lcom/mob/tools/utils/FileLocker;

    .line 58
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, ".statistics"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcn/sharesdk/framework/a/d;->g:Ljava/io/File;

    .line 59
    iget-object v0, p0, Lcn/sharesdk/framework/a/d;->g:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    :try_start_0
    iget-object v0, p0, Lcn/sharesdk/framework/a/d;->g:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 63
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic a(Lcn/sharesdk/framework/a/d;)Lcn/sharesdk/framework/a/a;
    .locals 0

    .line 31
    iget-object p0, p0, Lcn/sharesdk/framework/a/d;->c:Lcn/sharesdk/framework/a/a;

    return-object p0
.end method

.method public static declared-synchronized a()Lcn/sharesdk/framework/a/d;
    .locals 2

    const-class v0, Lcn/sharesdk/framework/a/d;

    monitor-enter v0

    .line 49
    :try_start_0
    sget-object v1, Lcn/sharesdk/framework/a/d;->b:Lcn/sharesdk/framework/a/d;

    if-nez v1, :cond_0

    .line 50
    new-instance v1, Lcn/sharesdk/framework/a/d;

    invoke-direct {v1}, Lcn/sharesdk/framework/a/d;-><init>()V

    sput-object v1, Lcn/sharesdk/framework/a/d;->b:Lcn/sharesdk/framework/a/d;

    .line 52
    :cond_0
    sget-object v1, Lcn/sharesdk/framework/a/d;->b:Lcn/sharesdk/framework/a/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private a(Lcn/sharesdk/framework/a/b/c;Lcn/sharesdk/framework/ShareSDKCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/sharesdk/framework/a/b/c;",
            "Lcn/sharesdk/framework/ShareSDKCallback<",
            "Lcn/sharesdk/framework/a/b/c;",
            ">;)V"
        }
    .end annotation

    .line 181
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getDeviceData()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getDetailNetworkTypeForStatic()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcn/sharesdk/framework/a/d$5;

    invoke-direct {v1, p0, p1, p2}, Lcn/sharesdk/framework/a/d$5;-><init>(Lcn/sharesdk/framework/a/d;Lcn/sharesdk/framework/a/b/c;Lcn/sharesdk/framework/ShareSDKCallback;)V

    .line 184
    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method

.method static synthetic b(Lcn/sharesdk/framework/a/d;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic c(Lcn/sharesdk/framework/a/d;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    return-object p0
.end method

.method private c(Lcn/sharesdk/framework/a/b/c;)V
    .locals 2

    .line 272
    :try_start_0
    iget-object v0, p0, Lcn/sharesdk/framework/a/d;->c:Lcn/sharesdk/framework/a/a;

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/a/a;->a(Lcn/sharesdk/framework/a/b/c;)V

    .line 273
    invoke-virtual {p1}, Lcn/sharesdk/framework/a/b/c;->h()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 275
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    .line 276
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v0

    invoke-virtual {p1}, Lcn/sharesdk/framework/a/b/c;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Object;[Ljava/lang/Object;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Landroid/os/Handler;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcn/sharesdk/framework/a/d;->d:Landroid/os/Handler;

    return-void
.end method

.method protected a(Landroid/os/Message;)V
    .locals 1

    .line 77
    iget-boolean p1, p0, Lcn/sharesdk/framework/a/d;->e:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 78
    iput-boolean p1, p0, Lcn/sharesdk/framework/a/d;->e:Z

    .line 80
    :try_start_0
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->h:Lcom/mob/tools/utils/FileLocker;

    iget-object v0, p0, Lcn/sharesdk/framework/a/d;->g:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/FileLocker;->setLockFile(Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->h:Lcom/mob/tools/utils/FileLocker;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/FileLocker;->lock(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 83
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/sharesdk/framework/a/d$1;

    invoke-direct {v0, p0}, Lcn/sharesdk/framework/a/d$1;-><init>(Lcn/sharesdk/framework/a/d;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 94
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 97
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->c:Lcn/sharesdk/framework/a/a;

    new-instance v0, Lcn/sharesdk/framework/a/d$2;

    invoke-direct {v0, p0}, Lcn/sharesdk/framework/a/d$2;-><init>(Lcn/sharesdk/framework/a/d;)V

    invoke-virtual {p1, v0}, Lcn/sharesdk/framework/a/a;->a(Lcn/sharesdk/framework/ShareSDKCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 111
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public a(Lcn/sharesdk/framework/a/b/c;)V
    .locals 2

    .line 137
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 138
    new-instance v0, Lcn/sharesdk/framework/a/d$3;

    invoke-direct {v0, p0, p1}, Lcn/sharesdk/framework/a/d$3;-><init>(Lcn/sharesdk/framework/a/d;Lcn/sharesdk/framework/a/b/c;)V

    .line 143
    invoke-virtual {v0}, Lcn/sharesdk/framework/a/d$3;->start()V

    goto :goto_0

    .line 145
    :cond_0
    invoke-virtual {p0, p1}, Lcn/sharesdk/framework/a/d;->b(Lcn/sharesdk/framework/a/b/c;)V

    :goto_0
    return-void
.end method

.method protected b(Landroid/os/Message;)V
    .locals 8

    .line 213
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    const/4 p1, 0x4

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 249
    :cond_0
    invoke-static {}, Lcn/sharesdk/framework/a/a/e;->a()Lcn/sharesdk/framework/a/a/e;

    move-result-object p1

    invoke-virtual {p1}, Lcn/sharesdk/framework/a/a/e;->h()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 250
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 252
    invoke-virtual {p1, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 253
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 254
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x5

    .line 255
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 257
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 258
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 259
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 260
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v0, v1, :cond_1

    if-ne v3, v2, :cond_1

    if-eq v5, p1, :cond_4

    .line 263
    :cond_1
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->c:Lcn/sharesdk/framework/a/a;

    iget-object v0, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Lcn/sharesdk/framework/a/a;->a(Landroid/os/Handler;)V

    goto :goto_0

    .line 215
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_4

    .line 216
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcn/sharesdk/framework/a/b/c;

    .line 217
    invoke-direct {p0, p1}, Lcn/sharesdk/framework/a/d;->c(Lcn/sharesdk/framework/a/b/c;)V

    .line 218
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 219
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 232
    :cond_3
    :try_start_0
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$RequestBuilder;->getNetworkType()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object p1

    new-instance v0, Lcn/sharesdk/framework/a/d$6;

    invoke-direct {v0, p0}, Lcn/sharesdk/framework/a/d$6;-><init>(Lcn/sharesdk/framework/a/d;)V

    .line 234
    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 245
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    :cond_4
    :goto_0
    return-void
.end method

.method public b(Lcn/sharesdk/framework/a/b/c;)V
    .locals 3

    .line 152
    :try_start_0
    invoke-static {}, Lcom/mob/MobSDK;->isMob()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 155
    :cond_0
    iget-boolean v0, p0, Lcn/sharesdk/framework/a/d;->e:Z

    if-eqz v0, :cond_1

    .line 156
    new-instance v0, Lcn/sharesdk/framework/a/d$4;

    invoke-direct {v0, p0}, Lcn/sharesdk/framework/a/d$4;-><init>(Lcn/sharesdk/framework/a/d;)V

    invoke-direct {p0, p1, v0}, Lcn/sharesdk/framework/a/d;->a(Lcn/sharesdk/framework/a/b/c;Lcn/sharesdk/framework/ShareSDKCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 175
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "logStart "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Object;[Ljava/lang/Object;)I

    :cond_1
    :goto_0
    return-void
.end method

.method protected c(Landroid/os/Message;)V
    .locals 4

    .line 117
    iget-boolean p1, p0, Lcn/sharesdk/framework/a/d;->e:Z

    if-eqz p1, :cond_0

    .line 118
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/sharesdk/framework/a/d;->f:J

    sub-long/2addr v0, v2

    .line 119
    new-instance p1, Lcn/sharesdk/framework/a/b/e;

    invoke-direct {p1}, Lcn/sharesdk/framework/a/b/e;-><init>()V

    .line 120
    iput-wide v0, p1, Lcn/sharesdk/framework/a/b/e;->a:J

    .line 121
    invoke-virtual {p0, p1}, Lcn/sharesdk/framework/a/d;->a(Lcn/sharesdk/framework/a/b/c;)V

    const/4 p1, 0x0

    .line 123
    iput-boolean p1, p0, Lcn/sharesdk/framework/a/d;->e:Z

    .line 125
    :try_start_0
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->d:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 127
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    :goto_0
    const/4 p1, 0x0

    .line 130
    sput-object p1, Lcn/sharesdk/framework/a/d;->b:Lcn/sharesdk/framework/a/d;

    .line 131
    iget-object p1, p0, Lcn/sharesdk/framework/a/d;->a:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    :cond_0
    return-void
.end method
