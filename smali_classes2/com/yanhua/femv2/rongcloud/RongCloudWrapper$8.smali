.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

.field final synthetic val$what:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;I)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iput p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->val$what:I

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 285
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 3

    .line 276
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 277
    iget v1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->val$what:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 280
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 273
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
