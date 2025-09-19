.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;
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

.field final synthetic val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field final synthetic val$targetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$targetId:Ljava/lang/String;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 252
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 6

    .line 241
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_0

    .line 242
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 245
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$targetId:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, -0x1

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->queryMessages(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;II)V

    .line 247
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->val$targetId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 236
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
