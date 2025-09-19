.class public Lcom/mob/commons/r;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "006ciiLckNeMcj"

    .line 95
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mob/MobSDK;->getAppkey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "006ciiiJckdd"

    .line 96
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "006ciiFcc7eJci"

    .line 97
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getAppVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "004ifch"

    .line 98
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getPlatformCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "011deh2eedccick:hBcjCie"

    .line 99
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-static {}, Lcom/mob/commons/e;->b()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "004<cbcfchcb"

    .line 102
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static a()V
    .locals 2

    const/4 v0, 0x0

    .line 19
    :try_start_0
    invoke-static {v0}, Lcom/mob/commons/u;->a(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 21
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static b()V
    .locals 1

    const/4 v0, 0x1

    .line 27
    invoke-static {v0}, Lcom/mob/commons/u;->a(Z)V

    return-void
.end method

.method public static c()I
    .locals 3

    .line 36
    invoke-static {}, Lcom/mob/commons/u;->e()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, -0x1

    return v0

    .line 44
    :cond_1
    sget-boolean v0, Lcom/mob/commons/o;->g:Z

    .line 45
    invoke-static {}, Lcom/mob/commons/y;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 46
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v0

    sget-object v1, Lcom/mob/commons/y;->h:Ljava/lang/String;

    sget-boolean v2, Lcom/mob/commons/o;->g:Z

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/y;->a(Ljava/lang/String;Z)Z

    move-result v0

    :cond_2
    if-eqz v0, :cond_3

    const/4 v0, 0x0

    return v0

    :cond_3
    const/4 v0, 0x2

    return v0
.end method

.method public static d()Z
    .locals 2

    .line 65
    invoke-static {}, Lcom/mob/commons/r;->c()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    .line 68
    :cond_1
    :goto_0
    invoke-static {}, Lcom/mob/commons/b;->b()Z

    move-result v0

    return v0
.end method

.method public static e()Z
    .locals 3

    .line 81
    invoke-static {}, Lcom/mob/commons/r;->c()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    if-ne v0, v1, :cond_1

    .line 84
    :cond_0
    invoke-static {}, Lcom/mob/commons/u;->h()Ljava/util/concurrent/CountDownLatch;

    .line 86
    invoke-static {}, Lcom/mob/commons/b;->a()Z

    move-result v0

    xor-int/2addr v1, v0

    :cond_1
    return v1
.end method

.method public static f()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 111
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v1

    .line 112
    invoke-virtual {v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->getIMEI()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSerialno()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCarrier()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    .line 113
    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getNetworkType()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getMIUIVersion()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSignMD5()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getIMSI()Lcom/mob/tools/utils/DH$RequestBuilder;

    .line 114
    new-instance v2, Lcom/mob/commons/r$1;

    invoke-direct {v2, v0}, Lcom/mob/commons/r$1;-><init>(Ljava/util/HashMap;)V

    invoke-virtual {v1, v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-object v0
.end method
