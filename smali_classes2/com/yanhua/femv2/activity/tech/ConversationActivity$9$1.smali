.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->success(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;)V
    .locals 0

    .line 450
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 462
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 463
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 464
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->finish()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 2

    .line 453
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 454
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 455
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    .line 456
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 457
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->finish()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 450
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
