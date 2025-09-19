.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->removeGroup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 3

    .line 448
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imlib/RongIMClient;->clearMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 449
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imlib/RongIMClient;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method
