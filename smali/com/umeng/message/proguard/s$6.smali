.class Lcom/umeng/message/proguard/s$6;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/umeng/message/api/UPushAliasCallback;

.field final synthetic d:Lcom/umeng/message/proguard/s;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 0

    .line 402
    iput-object p1, p0, Lcom/umeng/message/proguard/s$6;->d:Lcom/umeng/message/proguard/s;

    iput-object p2, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/umeng/message/proguard/s$6;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v0, 0x0

    .line 406
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->getAddAliasInterval()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 408
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 409
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 411
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/proguard/s$6;->d:Lcom/umeng/message/proguard/s;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4, v2}, Lcom/umeng/message/proguard/s;->a(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 412
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 413
    iget-object v2, p0, Lcom/umeng/message/proguard/s$6;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v2, v0, v1}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 417
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 423
    :cond_1
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 424
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v2

    invoke-virtual {v2}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v2

    .line 429
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "utdid:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ",deviceToken:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ";"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 431
    iget-object v5, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v6, "UTrack"

    const/4 v7, 0x1

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    :goto_0
    new-array v5, v7, [Ljava/lang/Object;

    const-string v8, "addAlias: type or alias empty."

    aput-object v8, v5, v0

    .line 432
    invoke-static {v6, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 433
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "addAlias: empty type or alias;"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 437
    :goto_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-array v1, v7, [Ljava/lang/Object;

    const-string/jumbo v5, "utdid is empty."

    aput-object v5, v1, v0

    .line 438
    invoke-static {v6, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 439
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "UTDID is empty;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 442
    :cond_4
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    new-array v1, v7, [Ljava/lang/Object;

    const-string v2, "deviceToken is empty."

    aput-object v2, v1, v0

    .line 443
    invoke-static {v6, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "RegistrationId is empty;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 448
    :cond_5
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iget-object v8, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v8}, Lcom/umeng/message/MessageSharedPrefs;->isAliasSet(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-array v1, v7, [Ljava/lang/Object;

    .line 449
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v5, 0x2

    new-array v8, v5, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    aput-object v9, v8, v0

    iget-object v9, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    aput-object v9, v8, v7

    const-string v9, "addAlias: <%s, %s> has been synced to the server before. Ignore this request"

    invoke-static {v2, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {v6, v1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 450
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v2, v5, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    aput-object v4, v2, v0

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    aput-object v4, v2, v7

    const-string v4, "addAlias: <%s, %s> has been synced to the server before. Ignore this request;"

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    goto :goto_2

    :cond_6
    const/4 v7, 0x0

    .line 459
    :goto_2
    :try_start_1
    iget-object v1, p0, Lcom/umeng/message/proguard/s$6;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v1}, Lcom/umeng/message/proguard/s;->c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v5, :cond_7

    const-string v2, "alias"

    .line 461
    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "type"

    .line 462
    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "last_alias"

    .line 463
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v3

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Lcom/umeng/message/MessageSharedPrefs;->getLastAlias(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "ts"

    .line 464
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_3

    :cond_7
    if-eqz v7, :cond_8

    const-string v2, "success"

    .line 466
    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_8
    const-string v2, "fail"

    .line 468
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 470
    :goto_3
    iget-object v2, p0, Lcom/umeng/message/proguard/s$6;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v2}, Lcom/umeng/message/proguard/s;->d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    iget-object v5, p0, Lcom/umeng/message/proguard/s$6;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v2, v3, v4, v1, v5}, Lcom/umeng/message/common/inter/IUTrack;->addAlias(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/umeng/message/api/UPushAliasCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v1

    .line 472
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "alias:"

    if-eqz v2, :cond_9

    .line 473
    iget-object v2, p0, Lcom/umeng/message/proguard/s$6;->c:Lcom/umeng/message/api/UPushAliasCallback;

    if-eqz v2, :cond_a

    .line 474
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " add failed:"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    .line 475
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {v2 .. v7}, Lcom/umeng/message/MessageSharedPrefs;->addAlias(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    goto :goto_4

    .line 478
    :cond_9
    iget-object v1, p0, Lcom/umeng/message/proguard/s$6;->c:Lcom/umeng/message/api/UPushAliasCallback;

    if-eqz v1, :cond_a

    .line 479
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " add failed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    .line 480
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/s$6;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$6;->b:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string/jumbo v6, "\u6dfb\u52a0\u5931\u8d25"

    invoke-virtual/range {v1 .. v6}, Lcom/umeng/message/MessageSharedPrefs;->addAlias(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    :cond_a
    :goto_4
    return-void
.end method
