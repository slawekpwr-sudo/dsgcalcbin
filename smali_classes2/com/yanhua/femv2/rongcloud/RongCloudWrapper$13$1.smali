.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;->onReceived(Lio/rong/imlib/model/Message;I)Z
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
.field final synthetic this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;)V
    .locals 0

    .line 557
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13$1;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 1

    .line 560
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/UpdateConversationList;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 557
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
