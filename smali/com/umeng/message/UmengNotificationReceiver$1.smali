.class Lcom/umeng/message/UmengNotificationReceiver$1;
.super Ljava/lang/Object;
.source "UmengNotificationReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/UmengNotificationReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/umeng/message/UmengNotificationReceiver;


# direct methods
.method constructor <init>(Lcom/umeng/message/UmengNotificationReceiver;Landroid/content/Intent;Landroid/content/Context;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->c:Lcom/umeng/message/UmengNotificationReceiver;

    iput-object p2, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    iput-object p3, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "NotificationProxy"

    .line 40
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    if-nez v1, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    const-string v2, "MSG"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 44
    iget-object v2, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    const-string v3, "ACTION"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    new-array v5, v3, [Ljava/lang/Object;

    .line 45
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    const-string v7, "onReceive[msg=%s, action=%d]"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v1, v8, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v3

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-static {v0, v5}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v5, 0xc

    if-ne v2, v5, :cond_1

    .line 47
    iget-object v0, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->c:Lcom/umeng/message/UmengNotificationReceiver;

    iget-object v1, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/umeng/message/UmengNotificationReceiver;->a(Lcom/umeng/message/UmengNotificationReceiver;Landroid/content/Context;)V

    return-void

    .line 51
    :cond_1
    new-instance v5, Lcom/umeng/message/entity/UMessage;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Lcom/umeng/message/entity/UMessage;-><init>(Lorg/json/JSONObject;)V

    .line 52
    iget-object v1, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    const-string v6, "NOTIFICATION_ID"

    invoke-virtual {v1, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 54
    iget-object v4, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    const-string v6, "MESSAGE_ID"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    .line 55
    iget-object v4, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->a:Landroid/content/Intent;

    const-string v6, "TASK_ID"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/umeng/message/entity/UMessage;->task_id:Ljava/lang/String;

    const/16 v4, 0xa

    if-eq v2, v4, :cond_4

    const/16 v4, 0xb

    if-eq v2, v4, :cond_2

    goto :goto_0

    :cond_2
    new-array v2, v3, [Ljava/lang/Object;

    const-string v4, "notification ignored"

    aput-object v4, v2, v9

    .line 59
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    iget-object v0, v5, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 61
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/umeng/message/UTrack;->trackMsgDismissed(Lcom/umeng/message/entity/UMessage;)V

    .line 63
    :cond_3
    iput-boolean v3, v5, Lcom/umeng/message/entity/UMessage;->dismiss:Z

    .line 64
    iget-object v0, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getNotificationClickHandler()Lcom/umeng/message/api/UPushMessageHandler;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 66
    iget-object v2, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-interface {v0, v2, v5}, Lcom/umeng/message/api/UPushMessageHandler;->handleMessage(Landroid/content/Context;Lcom/umeng/message/entity/UMessage;)V

    goto :goto_0

    :cond_4
    new-array v2, v3, [Ljava/lang/Object;

    const-string v4, "notification clicked"

    aput-object v4, v2, v9

    .line 70
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    iget-object v0, v5, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 72
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/umeng/message/UTrack;->trackMsgClick(Lcom/umeng/message/entity/UMessage;)V

    .line 74
    :cond_5
    iput-boolean v3, v5, Lcom/umeng/message/entity/UMessage;->clicked:Z

    .line 75
    iget-object v0, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getNotificationClickHandler()Lcom/umeng/message/api/UPushMessageHandler;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 77
    iget-object v2, p0, Lcom/umeng/message/UmengNotificationReceiver$1;->b:Landroid/content/Context;

    invoke-interface {v0, v2, v5}, Lcom/umeng/message/api/UPushMessageHandler;->handleMessage(Landroid/content/Context;Lcom/umeng/message/entity/UMessage;)V

    .line 83
    :cond_6
    :goto_0
    invoke-static {}, Lcom/umeng/message/MessageNotificationQueue;->getInstance()Lcom/umeng/message/MessageNotificationQueue;

    move-result-object v0

    new-instance v2, Lcom/umeng/message/entity/UNotificationItem;

    invoke-direct {v2, v1, v5}, Lcom/umeng/message/entity/UNotificationItem;-><init>(ILcom/umeng/message/entity/UMessage;)V

    invoke-virtual {v0, v2}, Lcom/umeng/message/MessageNotificationQueue;->remove(Lcom/umeng/message/entity/UNotificationItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 85
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method
