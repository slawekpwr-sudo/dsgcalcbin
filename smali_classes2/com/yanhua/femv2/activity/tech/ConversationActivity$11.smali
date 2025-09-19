.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getIntentData(Landroid/content/Intent;)V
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

    .line 544
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 547
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1100(Lcom/yanhua/femv2/activity/tech/ConversationActivity;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 548
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 549
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
