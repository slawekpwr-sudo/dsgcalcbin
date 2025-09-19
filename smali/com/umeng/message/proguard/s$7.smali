.class Lcom/umeng/message/proguard/s$7;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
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

    .line 520
    iput-object p1, p0, Lcom/umeng/message/proguard/s$7;->d:Lcom/umeng/message/proguard/s;

    iput-object p2, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/umeng/message/proguard/s$7;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    .line 524
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->getSetAliasInterval()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 526
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 527
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 529
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/proguard/s$7;->d:Lcom/umeng/message/proguard/s;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4, v2}, Lcom/umeng/message/proguard/s;->a(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 530
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 531
    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v2, v0, v1}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 535
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 544
    :cond_1
    iget-object v1, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    const-string v3, "UTrack"

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    new-array v1, v4, [Ljava/lang/Object;

    const-string v5, "addExclusiveAlias: type empty."

    aput-object v5, v1, v0

    .line 545
    invoke-static {v3, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 546
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "addExclusiveAlias: empty type"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    goto :goto_0

    :cond_2
    move-object v1, v2

    const/4 v5, 0x1

    .line 549
    :goto_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    new-array v5, v4, [Ljava/lang/Object;

    const-string v6, "addExclusiveAlias: utdid empty."

    aput-object v6, v5, v0

    .line 550
    invoke-static {v3, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 551
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "UTDID is empty;"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    .line 555
    :cond_3
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v6

    invoke-virtual {v6}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    new-array v5, v4, [Ljava/lang/Object;

    const-string v6, "addExclusiveAlias: deviceToken empty."

    aput-object v6, v5, v0

    .line 556
    invoke-static {v3, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 557
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "RegistrationId is empty;"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    .line 561
    :cond_4
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v6

    iget-object v7, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iget-object v8, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    invoke-virtual {v6, v4, v7, v8}, Lcom/umeng/message/MessageSharedPrefs;->isAliasSet(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    .line 562
    iget-object v8, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    aput-object v8, v7, v0

    iget-object v8, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    aput-object v8, v7, v4

    const-string v8, "addExclusiveAlias: <%s, %s> \u5df2\u7ecf\u540c\u6b65\u81f3\u670d\u52a1\u5668\uff0c\u5ffd\u7565\u8be5\u8bf7\u6c42"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v0

    invoke-static {v3, v5}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 563
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v2, v6, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    aput-object v5, v2, v0

    iget-object v5, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    aput-object v5, v2, v4

    const-string v5, "addExclusiveAlias: <%s, %s> has been synced to the server before. Ignore this request."

    invoke-static {v5, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto :goto_1

    :cond_5
    move-object v3, v2

    const/4 v2, 0x0

    .line 572
    :goto_1
    :try_start_1
    iget-object v6, p0, Lcom/umeng/message/proguard/s$7;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v6}, Lcom/umeng/message/proguard/s;->c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v5, :cond_6

    const-string v1, "alias"

    .line 574
    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    .line 575
    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "last_alias"

    .line 577
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Lcom/umeng/message/MessageSharedPrefs;->getLastAlias(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 576
    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "ts"

    .line 578
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v6, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_2

    :cond_6
    if-eqz v2, :cond_7

    const-string v1, "success"

    .line 580
    invoke-virtual {v6, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_7
    const-string v2, "fail"

    .line 582
    invoke-virtual {v6, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 584
    :goto_2
    iget-object v1, p0, Lcom/umeng/message/proguard/s$7;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v1}, Lcom/umeng/message/proguard/s;->d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$7;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v1, v2, v3, v6, v4}, Lcom/umeng/message/common/inter/IUTrack;->setAlias(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/umeng/message/api/UPushAliasCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    .line 586
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "alias:"

    if-eqz v2, :cond_8

    .line 587
    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->c:Lcom/umeng/message/api/UPushAliasCallback;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "add failed:"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    .line 588
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {v2 .. v7}, Lcom/umeng/message/MessageSharedPrefs;->addAlias(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    goto :goto_3

    .line 590
    :cond_8
    iget-object v1, p0, Lcom/umeng/message/proguard/s$7;->c:Lcom/umeng/message/api/UPushAliasCallback;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "add failed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    .line 591
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/s$7;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$7;->b:Ljava/lang/String;

    const/4 v4, 0x1

    const/4 v5, 0x1

    const-string/jumbo v6, "\u6dfb\u52a0\u5931\u8d25"

    invoke-virtual/range {v1 .. v6}, Lcom/umeng/message/MessageSharedPrefs;->addAlias(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    :goto_3
    return-void
.end method
