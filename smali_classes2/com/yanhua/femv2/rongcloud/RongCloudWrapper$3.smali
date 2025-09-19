.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->conversation(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Conversation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 174
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)V"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$402(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;)Ljava/lang/String;

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$502(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imlib/model/Conversation$ConversationType;

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v2, 0x4

    invoke-static {v0, v2, p1, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
