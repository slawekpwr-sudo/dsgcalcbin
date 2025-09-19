.class Lcom/umeng/message/proguard/z;
.super Ljava/lang/Object;
.source "UPushNotifyModel.java"


# static fields
.field private static final a:Ljava/lang/String; = "Notify"

.field private static final b:I = 0x5

.field private static final c:Ljava/lang/String; = "data"

.field private static final d:Ljava/lang/String; = "pkg"


# instance fields
.field private e:Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;

.field private final f:Lcom/umeng/message/proguard/aa;

.field private g:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lcom/umeng/message/proguard/aa;

    invoke-direct {v0}, Lcom/umeng/message/proguard/aa;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/proguard/z;)Lcom/umeng/message/proguard/aa;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    return-object p0
.end method

.method private a(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/aa;->b(J)V

    const-string v0, "data"

    .line 133
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pkg"

    .line 134
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 135
    invoke-virtual {p2, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 137
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const-wide/16 v4, 0x0

    if-nez p2, :cond_4

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string p2, ""

    .line 141
    invoke-static {v3, p2}, Lcom/umeng/message/proguard/h;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-static {v1, p2}, Lcom/umeng/message/proguard/h;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    .line 147
    :cond_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "activity"

    .line 148
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    iget-object p3, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/umeng/message/proguard/aa;->a(Ljava/lang/String;)V

    const/16 p3, 0x47

    const-string v1, "action_type"

    .line 153
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 154
    invoke-static {p1}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p3

    invoke-virtual {p3}, Lcom/umeng/message/PushAgent;->getRegistrationId()Ljava/lang/String;

    move-result-object p3

    const-string v1, "device_token"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "msg_id"

    .line 155
    invoke-virtual {v0, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "pa"

    .line 156
    invoke-virtual {v0, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    const-string v1, "ts"

    invoke-virtual {v0, v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 160
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 162
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 163
    invoke-static {p1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getImeiAes(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "din"

    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "p_sdk_v"

    const-string v2, "6.5.0"

    .line 164
    invoke-virtual {p3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 165
    invoke-static {p1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isNotificationEnabled(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "push_switch"

    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "header"

    .line 166
    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 168
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 169
    invoke-virtual {p3, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 171
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "push"

    .line 172
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "content"

    .line 174
    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/16 p3, 0x4001

    .line 176
    invoke-static {}, Lcom/umeng/message/proguard/q;->a()Lcom/umeng/commonsdk/framework/UMLogDataProtocol;

    move-result-object v0

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, v0, p2}, Lcom/umeng/commonsdk/framework/UMWorkDispatch;->sendEvent(Landroid/content/Context;ILcom/umeng/commonsdk/framework/UMLogDataProtocol;Ljava/lang/Object;)V

    .line 180
    :try_start_0
    iget-object p1, p0, Lcom/umeng/message/proguard/z;->e:Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;

    if-eqz p1, :cond_2

    .line 182
    invoke-interface {p1}, Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;->onNotified()V

    const/4 p1, 0x0

    .line 183
    iput-boolean p1, p0, Lcom/umeng/message/proguard/z;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void

    .line 144
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {p1, v4, v5}, Lcom/umeng/message/proguard/aa;->b(J)V

    return-void

    .line 138
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {p1, v4, v5}, Lcom/umeng/message/proguard/aa;->b(J)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 462
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 464
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 465
    invoke-static {p1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getImeiAes(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "din"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "p_sdk_v"

    const-string v3, "6.5.0"

    .line 466
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    invoke-static {p1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isNotificationEnabled(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "push_switch"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "header"

    .line 468
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 470
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, ""

    const-string v3, "pa"

    .line 471
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "action_type"

    const/16 v4, 0x46

    .line 472
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 473
    invoke-static {p1}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/umeng/message/PushAgent;->getRegistrationId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "device_token"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "msg_id"

    .line 474
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "activity"

    .line 475
    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "putar"

    .line 476
    invoke-virtual {v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "trace_id"

    .line 477
    invoke-virtual {v1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 478
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    const-string p4, "ts"

    invoke-virtual {v1, p4, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 480
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 481
    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 482
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "push"

    .line 483
    invoke-virtual {p3, p4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "content"

    .line 484
    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    invoke-static {}, Lcom/umeng/message/proguard/q;->a()Lcom/umeng/commonsdk/framework/UMLogDataProtocol;

    move-result-object p2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const/16 p4, 0x4001

    invoke-static {p1, p4, p2, p3}, Lcom/umeng/commonsdk/framework/UMWorkDispatch;->sendEvent(Landroid/content/Context;ILcom/umeng/commonsdk/framework/UMLogDataProtocol;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/proguard/z;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/umeng/message/proguard/z;->a(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/proguard/z;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/umeng/message/proguard/z;->b(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    const-string v0, ""

    const-string v1, "pkg"

    const/4 v2, 0x1

    .line 495
    :try_start_0
    invoke-static {p1}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/umeng/message/PushAgent;->getMessageAppkey()Ljava/lang/String;

    move-result-object v3

    .line 496
    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, p4, p5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "trace_id"

    .line 498
    invoke-virtual {p5, v5, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 499
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 500
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "appkey"

    .line 501
    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 502
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "activity"

    .line 503
    invoke-virtual {v5, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "ok"

    .line 504
    invoke-virtual {v5, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 505
    invoke-virtual {p3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string p2, "pusor"

    .line 506
    invoke-virtual {p5, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 508
    invoke-virtual {p5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    .line 509
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0}, Lcom/umeng/message/proguard/h;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 510
    invoke-static {p2, v0}, Lcom/umeng/message/proguard/h;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 512
    new-instance p5, Landroid/content/Intent;

    invoke-direct {p5}, Landroid/content/Intent;-><init>()V

    const-string v0, "data"

    .line 513
    invoke-virtual {p5, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    invoke-virtual {p5, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 516
    invoke-virtual {p5, p4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    invoke-virtual {p5, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const p2, 0x10008000

    .line 518
    invoke-virtual {p5, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 519
    invoke-virtual {p1, p5}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method static synthetic a(Lcom/umeng/message/proguard/z;Z)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/umeng/message/proguard/z;->b(Z)Z

    move-result p0

    return p0
.end method

.method private b(Ljava/lang/String;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v7, p0

    .line 278
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v8

    .line 280
    invoke-static {v8}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 281
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "Notify"

    const/4 v3, 0x1

    const/4 v9, 0x0

    if-eqz v1, :cond_0

    new-array v0, v3, [Ljava/lang/Object;

    const-string/jumbo v1, "zid skip."

    aput-object v1, v0, v9

    .line 282
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 285
    :cond_0
    invoke-static {v8}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/PushAgent;->getRegistrationId()Ljava/lang/String;

    move-result-object v1

    .line 286
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "deviceToken skip."

    aput-object v1, v0, v9

    .line 287
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 290
    :cond_1
    invoke-static {v8}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/umeng/message/PushAgent;->getMessageAppkey()Ljava/lang/String;

    move-result-object v4

    .line 291
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "appkey skip."

    aput-object v1, v0, v9

    .line 292
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 295
    :cond_2
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 296
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "pkgName skip."

    aput-object v1, v0, v9

    .line 297
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 301
    :cond_3
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v6, "zid"

    .line 302
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "appkey"

    .line 303
    invoke-virtual {v5, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "package_name"

    .line 304
    invoke-virtual {v5, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v6, "device_brand"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v6, "device_model"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "devicetoken"

    .line 307
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v1, "os_version"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "sdk_version"

    const-string v1, "6.5.0"

    .line 309
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 310
    invoke-static {v8}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "app_version"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 311
    invoke-static {v8}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getAppVersionCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "version_code"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v6, "ts"

    invoke-virtual {v5, v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 316
    :try_start_0
    sget-object v0, Lcom/umeng/message/MsgConstant;->NOTIFY_REQUEST_ENDPOINT:Ljava/lang/String;

    invoke-static {v5, v0, v4}, Lcom/umeng/message/common/impl/JUTrack;->sendRequestBase64(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "request error:"

    aput-object v5, v4, v9

    .line 318
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v3

    invoke-static {v2, v4}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    if-nez v1, :cond_4

    return-void

    :cond_4
    const-string v0, "code"

    .line 325
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/16 v2, 0x32f3

    if-ne v0, v2, :cond_5

    return-void

    :cond_5
    const-string v0, "data"

    .line 330
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_6

    .line 332
    iget-object v0, v7, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0, v9}, Lcom/umeng/message/proguard/aa;->b(Z)V

    return-void

    :cond_6
    const-string v1, "config"

    .line 336
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_15

    const-string v2, "ipad"

    .line 338
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v4, "aps"

    .line 339
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v3, :cond_7

    goto :goto_1

    :cond_7
    const/4 v3, 0x0

    .line 340
    :goto_1
    iget-object v1, v7, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5}, Lcom/umeng/message/proguard/aa;->c(J)V

    .line 341
    iget-object v1, v7, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v1, v3}, Lcom/umeng/message/proguard/aa;->b(Z)V

    const-string v1, "trace_id"

    .line 350
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v1, "action"

    .line 352
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_8

    return-void

    .line 386
    :cond_8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const/4 v2, 0x5

    const-string v13, "ok"

    if-le v1, v2, :cond_b

    const/4 v3, 0x5

    :goto_2
    if-ge v3, v1, :cond_b

    .line 393
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_a

    goto :goto_3

    .line 397
    :cond_a
    invoke-virtual {v4, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 400
    :cond_b
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_4
    if-ge v15, v14, :cond_13

    .line 405
    invoke-virtual {v0, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_c

    goto/16 :goto_5

    :cond_c
    const-string v1, "pkg"

    .line 409
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "activity"

    .line 410
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 411
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 412
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 413
    invoke-virtual {v6, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_5

    .line 416
    :cond_d
    invoke-static {v5, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 417
    invoke-virtual {v6, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_5

    .line 420
    :cond_e
    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 421
    invoke-virtual {v6, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_5

    .line 424
    :cond_f
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 425
    invoke-virtual {v6, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_5

    :cond_10
    move-object/from16 v1, p0

    move-object v2, v8

    move-object/from16 v3, p1

    move-object v4, v12

    move-object/from16 v18, v5

    move-object v9, v6

    move-object/from16 v6, v17

    .line 429
    invoke-direct/range {v1 .. v6}, Lcom/umeng/message/proguard/z;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 431
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cur:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " start failed:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "msg"

    invoke-virtual {v9, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_11
    or-int v2, v16, v1

    .line 434
    invoke-virtual {v9, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    add-int/lit8 v1, v14, -0x1

    if-ge v15, v1, :cond_12

    const-wide/16 v3, 0x1f4

    .line 437
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_12
    move/from16 v16, v2

    :goto_5
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x0

    goto/16 :goto_4

    :cond_13
    move-object/from16 v1, p1

    .line 444
    invoke-direct {v7, v8, v1, v0, v12}, Lcom/umeng/message/proguard/z;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)V

    if-eqz v16, :cond_14

    .line 450
    :try_start_2
    iget-object v0, v7, Lcom/umeng/message/proguard/z;->e:Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;

    if-eqz v0, :cond_14

    .line 452
    invoke-interface {v0}, Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;->onNotifying()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_14
    return-void

    .line 346
    :cond_15
    iget-object v0, v7, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/umeng/message/proguard/aa;->b(Z)V

    return-void
.end method

.method private b(Z)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 239
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    .line 241
    invoke-static {v0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 242
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "Notify"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    new-array p1, v4, [Ljava/lang/Object;

    const-string/jumbo v0, "zid skip."

    aput-object v0, p1, v5

    .line 243
    invoke-static {v3, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    .line 246
    :cond_0
    invoke-static {v0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getMessageAppkey()Ljava/lang/String;

    move-result-object v0

    .line 247
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-array p1, v4, [Ljava/lang/Object;

    const-string v0, "appkey skip."

    aput-object v0, p1, v5

    .line 248
    invoke-static {v3, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    .line 252
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v6, "zid"

    .line 253
    invoke-virtual {v2, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v1, "ts"

    invoke-virtual {v2, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "appkey"

    .line 255
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "dps"

    .line 256
    invoke-virtual {v2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 p1, 0x0

    .line 260
    :try_start_0
    sget-object v1, Lcom/umeng/message/MsgConstant;->NOTIFY_SWITCH_ENDPOINT:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Lcom/umeng/message/common/impl/JUTrack;->sendRequestBase64(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string/jumbo v2, "uploadEnableState error:"

    aput-object v2, v1, v5

    .line 262
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v4

    invoke-static {v3, v1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    return v4
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->g()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance v0, Lcom/umeng/message/proguard/z$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/z$1;-><init>(Lcom/umeng/message/proguard/z;)V

    .line 73
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 2

    const/4 v0, 0x1

    .line 112
    iput-boolean v0, p0, Lcom/umeng/message/proguard/z;->g:Z

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 117
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    .line 118
    new-instance v1, Lcom/umeng/message/proguard/z$3;

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/umeng/message/proguard/z$3;-><init>(Lcom/umeng/message/proguard/z;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V

    .line 128
    invoke-static {v1}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;)V
    .locals 1

    .line 225
    iput-object p1, p0, Lcom/umeng/message/proguard/z;->e:Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;

    if-eqz p1, :cond_0

    .line 226
    iget-boolean v0, p0, Lcom/umeng/message/proguard/z;->g:Z

    if-eqz v0, :cond_0

    .line 228
    :try_start_0
    invoke-interface {p1}, Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;->onNotified()V

    const/4 p1, 0x0

    .line 229
    iput-boolean p1, p0, Lcom/umeng/message/proguard/z;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->b()Z

    move-result v0

    if-nez v0, :cond_1

    .line 84
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->d()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 88
    :cond_1
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->c()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 91
    :cond_2
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/aa;->a(J)V

    .line 92
    new-instance v0, Lcom/umeng/message/proguard/z$2;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/proguard/z$2;-><init>(Lcom/umeng/message/proguard/z;Ljava/lang/String;)V

    .line 104
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "trace_id"

    const-string v1, "pusor"

    const-string v2, "activity"

    .line 528
    :try_start_0
    iget-object v3, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v3}, Lcom/umeng/message/proguard/aa;->e()Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 531
    :cond_0
    iget-object v3, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v3}, Lcom/umeng/message/proguard/aa;->f()Ljava/lang/String;

    move-result-object v3

    .line 532
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-void

    .line 535
    :cond_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 536
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 537
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 538
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "handle msg arrived error:"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "Notify"

    .line 540
    invoke-static {p1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public a(Z)V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->a()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 197
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/aa;->a(Z)V

    .line 198
    new-instance v0, Lcom/umeng/message/proguard/z$4;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/proguard/z$4;-><init>(Lcom/umeng/message/proguard/z;Z)V

    .line 214
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Z
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/umeng/message/proguard/z;->f:Lcom/umeng/message/proguard/aa;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->a()Z

    move-result v0

    return v0
.end method
