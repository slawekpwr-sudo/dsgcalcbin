.class final Lio/rong/imkit/RongIM$3;
.super Ljava/lang/Object;
.source "RongIM.java"

# interfaces
.implements Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongIM;->initListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceived(Lio/rong/imlib/model/Message;I)Z
    .locals 6

    .line 333
    sget-object v0, Lio/rong/imkit/RongIM;->sMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 334
    sget-object v0, Lio/rong/imkit/RongIM;->sMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    invoke-interface {v0, p1, p2}, Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;->onReceived(Lio/rong/imlib/model/Message;I)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 336
    :goto_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lio/rong/imlib/MessageTag;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/MessageTag;

    if-eqz v2, :cond_6

    .line 338
    invoke-interface {v2}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-eq v3, v4, :cond_1

    invoke-interface {v2}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v2

    if-ne v2, v5, :cond_6

    .line 339
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongIM;->access$300()Lio/rong/imkit/RongIM$MessageInterceptor;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 340
    invoke-static {}, Lio/rong/imkit/RongIM;->access$300()Lio/rong/imkit/RongIM$MessageInterceptor;

    move-result-object v2

    invoke-interface {v2, p1}, Lio/rong/imkit/RongIM$MessageInterceptor;->intercept(Lio/rong/imlib/model/Message;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v5

    .line 345
    :cond_2
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v2

    new-instance v3, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;

    invoke-direct {v3, p1, p2}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;-><init>(Lio/rong/imlib/model/Message;I)V

    invoke-virtual {v2, v3}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 348
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 349
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    :cond_3
    if-nez v0, :cond_5

    .line 353
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 357
    :cond_4
    invoke-static {}, Lio/rong/imkit/notification/MessageNotificationManager;->getInstance()Lio/rong/imkit/notification/MessageNotificationManager;

    move-result-object v0

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v2

    invoke-virtual {v0, v2, p1, p2}, Lio/rong/imkit/notification/MessageNotificationManager;->notifyIfNeed(Landroid/content/Context;Lio/rong/imlib/model/Message;I)V

    if-nez p2, :cond_8

    .line 359
    invoke-static {}, Lio/rong/imkit/RongIM;->access$100()Z

    move-result p2

    if-nez p2, :cond_8

    .line 360
    invoke-static {}, Lio/rong/imkit/RongIM;->access$200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "OnReceiveMessageListener not get notificationQuietHours get again"

    invoke-static {p2, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    sget-object p2, Lio/rong/imkit/RongIM$SingletonHolder;->sRongIM:Lio/rong/imkit/RongIM;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lio/rong/imkit/RongIM;->getNotificationQuietHours(Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;)V

    goto :goto_2

    :cond_5
    :goto_1
    return v5

    :cond_6
    if-nez v0, :cond_8

    .line 366
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    if-lez v0, :cond_7

    .line 367
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;

    invoke-direct {v2, p1, p2}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;-><init>(Lio/rong/imlib/model/Message;I)V

    invoke-virtual {v0, v2}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_2

    .line 369
    :cond_7
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lio/rong/imkit/model/Event$MessageLeftEvent;

    invoke-direct {v2, p2}, Lio/rong/imkit/model/Event$MessageLeftEvent;-><init>(I)V

    invoke-virtual {v0, v2}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 373
    :cond_8
    :goto_2
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/rong/imkit/RongExtensionManager;->onReceivedMessage(Lio/rong/imlib/model/Message;)V

    return v1
.end method
