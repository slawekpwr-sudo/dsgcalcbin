.class Lcom/umeng/message/proguard/s$8;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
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

    .line 601
    iput-object p1, p0, Lcom/umeng/message/proguard/s$8;->d:Lcom/umeng/message/proguard/s;

    iput-object p2, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/proguard/s$8;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/umeng/message/proguard/s$8;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 606
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->getDeleteAliasInterval()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 608
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 609
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 611
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/proguard/s$8;->d:Lcom/umeng/message/proguard/s;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$8;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4, v2}, Lcom/umeng/message/proguard/s;->a(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 612
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 613
    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v2, v0, v1}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 617
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const-string v1, ""

    .line 623
    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->b:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "UTrack"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    new-array v2, v4, [Ljava/lang/Object;

    const-string v5, "removeAlias: type empty."

    aput-object v5, v2, v0

    .line 624
    invoke-static {v3, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 625
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "removeAlias: empty type"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    .line 628
    :goto_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-array v2, v4, [Ljava/lang/Object;

    const-string v5, "removeAlias: utdid empty."

    aput-object v5, v2, v0

    .line 629
    invoke-static {v3, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 630
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "UTDID is empty;"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 634
    :cond_3
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v5

    invoke-virtual {v5}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    new-array v2, v4, [Ljava/lang/Object;

    const-string v4, "removeAlias: deviceToken empty."

    aput-object v4, v2, v0

    .line 635
    invoke-static {v3, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 636
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "RegistrationId is empty;"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 642
    :cond_4
    :try_start_1
    iget-object v3, p0, Lcom/umeng/message/proguard/s$8;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v3}, Lcom/umeng/message/proguard/s;->c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v2, :cond_5

    const-string v1, "alias"

    .line 644
    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    .line 645
    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->b:Ljava/lang/String;

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "ts"

    .line 646
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_1

    :cond_5
    const-string v2, "fail"

    .line 648
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    :goto_1
    iget-object v1, p0, Lcom/umeng/message/proguard/s$8;->d:Lcom/umeng/message/proguard/s;

    invoke-static {v1}, Lcom/umeng/message/proguard/s;->d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/umeng/message/proguard/s$8;->b:Ljava/lang/String;

    iget-object v5, p0, Lcom/umeng/message/proguard/s$8;->c:Lcom/umeng/message/api/UPushAliasCallback;

    invoke-interface {v1, v2, v4, v3, v5}, Lcom/umeng/message/common/inter/IUTrack;->deleteAlias(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/umeng/message/api/UPushAliasCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    .line 652
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "alias:"

    if-eqz v2, :cond_6

    .line 653
    iget-object v2, p0, Lcom/umeng/message/proguard/s$8;->c:Lcom/umeng/message/api/UPushAliasCallback;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "remove failed:"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    goto :goto_2

    .line 655
    :cond_6
    iget-object v1, p0, Lcom/umeng/message/proguard/s$8;->c:Lcom/umeng/message/api/UPushAliasCallback;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$8;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "remove failed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/umeng/message/api/UPushAliasCallback;->onMessage(ZLjava/lang/Object;)V

    :goto_2
    return-void
.end method
