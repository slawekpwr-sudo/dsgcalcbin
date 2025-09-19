.class final Lio/rong/imkit/RongIM$6;
.super Ljava/lang/Object;
.source "RongIM.java"

# interfaces
.implements Lio/rong/imlib/RongIMClient$OnRecallMessageListener;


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

    .line 424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageRecalled(Lio/rong/imlib/model/Message;Lio/rong/message/RecallNotificationMessage;)Z
    .locals 8

    .line 427
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v7, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    .line 428
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v6

    const/4 v5, 0x1

    move-object v1, v7

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;-><init>(ILio/rong/imlib/model/Conversation$ConversationType;Lio/rong/message/RecallNotificationMessage;ZLjava/lang/String;)V

    .line 427
    invoke-virtual {v0, v7}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 430
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-class v0, Lio/rong/imlib/MessageTag;

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p2

    check-cast p2, Lio/rong/imlib/MessageTag;

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 431
    invoke-interface {p2}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    invoke-interface {p2}, Lio/rong/imlib/MessageTag;->flag()I

    move-result p2

    if-ne p2, v0, :cond_1

    .line 432
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->access$100()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 433
    invoke-static {}, Lio/rong/imkit/notification/MessageNotificationManager;->getInstance()Lio/rong/imkit/notification/MessageNotificationManager;

    move-result-object p2

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p2, v1, p1, v2}, Lio/rong/imkit/notification/MessageNotificationManager;->notifyIfNeed(Landroid/content/Context;Lio/rong/imlib/model/Message;I)V

    :cond_1
    return v0
.end method
