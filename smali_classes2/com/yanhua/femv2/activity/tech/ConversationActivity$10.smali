.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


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

.field final synthetic val$isOwner:Z

.field final synthetic val$onResult:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;ZLcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    iput-boolean p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->val$isOwner:Z

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->val$onResult:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 486
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onAttached"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 500
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onError"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->finish()V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 491
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onSuccess"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->val$isOwner:Z

    if-nez p1, :cond_0

    .line 493
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->val$onResult:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->quitGroup(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto :goto_0

    .line 495
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;->val$onResult:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->dismissGroup(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    :goto_0
    return-void
.end method
