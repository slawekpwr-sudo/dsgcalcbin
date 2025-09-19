.class Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;
.super Ljava/lang/Object;
.source "AppContext.java"

# interfaces
.implements Lio/rong/imkit/RongIM$OnSendMessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/common/AppContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MySendMessageListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/common/AppContext;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/common/AppContext;)V
    .locals 0

    .line 567
    iput-object p1, p0, Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;->this$0:Lcom/yanhua/femv2/common/AppContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/common/AppContext;Lcom/yanhua/femv2/common/AppContext$1;)V
    .locals 0

    .line 567
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;-><init>(Lcom/yanhua/femv2/common/AppContext;)V

    return-void
.end method


# virtual methods
.method public onSend(Lio/rong/imlib/model/Message;)Lio/rong/imlib/model/Message;
    .locals 3

    .line 581
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 583
    const-class v1, Lio/rong/message/InformationNotificationMessage;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 584
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 587
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    .line 589
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const v2, 0x5f5e100

    if-le v1, v2, :cond_1

    return-object p1

    .line 592
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 p1, 0x0

    :cond_2
    :goto_0
    return-object p1
.end method

.method public onSent(Lio/rong/imlib/model/Message;Lio/rong/imkit/RongIM$SentMessageErrorCode;)Z
    .locals 2

    .line 636
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v0, v1, :cond_3

    .line 637
    sget-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_CHATROOM:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 639
    :cond_0
    sget-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_DISCUSSION:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 641
    :cond_1
    sget-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    if-ne p2, v0, :cond_2

    goto :goto_0

    .line 643
    :cond_2
    sget-object p2, Lio/rong/imkit/RongIM$SentMessageErrorCode;->REJECTED_BY_BLACKLIST:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 648
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    .line 650
    instance-of p2, p1, Lio/rong/message/TextMessage;

    if-eqz p2, :cond_4

    .line 651
    check-cast p1, Lio/rong/message/TextMessage;

    .line 652
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->access$200()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSent-TextMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 653
    :cond_4
    instance-of p2, p1, Lio/rong/message/ImageMessage;

    if-eqz p2, :cond_5

    .line 654
    check-cast p1, Lio/rong/message/ImageMessage;

    .line 655
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->access$200()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSent-ImageMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/message/ImageMessage;->getRemoteUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 656
    :cond_5
    instance-of p2, p1, Lio/rong/message/VoiceMessage;

    if-eqz p2, :cond_6

    .line 657
    check-cast p1, Lio/rong/message/VoiceMessage;

    .line 658
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->access$200()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSent-voiceMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/message/VoiceMessage;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 659
    :cond_6
    instance-of p2, p1, Lio/rong/message/RichContentMessage;

    if-eqz p2, :cond_7

    .line 660
    check-cast p1, Lio/rong/message/RichContentMessage;

    .line 661
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->access$200()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSent-RichContentMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/message/RichContentMessage;->getContent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 663
    :cond_7
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->access$200()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onSent-\u5176\u4ed6\u6d88\u606f\uff0c\u81ea\u5df1\u6765\u5224\u65ad\u5904\u7406"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    const/4 p1, 0x0

    return p1
.end method
