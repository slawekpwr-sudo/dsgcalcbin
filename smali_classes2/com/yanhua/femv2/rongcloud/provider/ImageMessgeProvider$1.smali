.class Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;
.super Ljava/lang/Object;
.source "ImageMessgeProvider.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/ImageMessage;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;

.field final synthetic val$delStr:Ljava/lang/String;

.field final synthetic val$itemArray:Landroid/util/SparseArray;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$recallStr:Ljava/lang/String;

.field final synthetic val$reply:Ljava/lang/String;

.field final synthetic val$save:Ljava/lang/String;

.field final synthetic val$transStr:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;Landroid/util/SparseArray;Ljava/lang/String;Lio/rong/imkit/model/UIMessage;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$itemArray:Landroid/util/SparseArray;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$delStr:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$transStr:Ljava/lang/String;

    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    iput-object p7, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$recallStr:Ljava/lang/String;

    iput-object p8, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$reply:Ljava/lang/String;

    iput-object p9, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$save:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 4

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$itemArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 118
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$delStr:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 119
    invoke-static {}, Lio/rong/imkit/manager/SendImageManager;->getInstance()Lio/rong/imkit/manager/SendImageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    .line 120
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v3

    .line 119
    invoke-virtual {p1, v0, v2, v3}, Lio/rong/imkit/manager/SendImageManager;->cancelSendingImage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V

    .line 121
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-array v0, v1, [I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x0

    check-cast v1, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    goto/16 :goto_0

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$transStr:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 125
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "activity_type_key"

    .line 126
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    if-eqz v0, :cond_1

    .line 128
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->setMsgContent(Lio/rong/imlib/model/MessageContent;)V

    .line 130
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/16 v1, 0x20

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 132
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 134
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$recallStr:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 135
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    .line 136
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;->getPushContent(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;

    move-result-object v1

    .line 135
    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->recallMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;)V

    goto :goto_0

    .line 137
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$reply:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 138
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    .line 139
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v2

    .line 138
    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/mention/RongMentionManager;->mentionMember(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getInputView()Landroid/view/View;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;->access$100(Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    .line 142
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider$1;->val$save:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
