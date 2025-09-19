.class Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;
.super Lio/rong/imlib/RongIMClient$OperationCallback;
.source "CSLeaveMessageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/activity/CSLeaveMessageActivity$1;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/CSLeaveMessageActivity$1;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;->this$1:Lio/rong/imkit/activity/CSLeaveMessageActivity$1;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$OperationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess()V
    .locals 6

    .line 77
    new-instance v4, Lio/rong/message/InformationNotificationMessage;

    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;->this$1:Lio/rong/imkit/activity/CSLeaveMessageActivity$1;

    iget-object v0, v0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-virtual {v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_cs_message_submited:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lio/rong/message/InformationNotificationMessage;-><init>(Ljava/lang/String;)V

    .line 78
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;->this$1:Lio/rong/imkit/activity/CSLeaveMessageActivity$1;

    iget-object v2, v2, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-static {v2}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->access$100(Lio/rong/imkit/activity/CSLeaveMessageActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lio/rong/imkit/RongIM;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 79
    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;->this$1:Lio/rong/imkit/activity/CSLeaveMessageActivity$1;

    iget-object v0, v0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-virtual {v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->finish()V

    return-void
.end method
