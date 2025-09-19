.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;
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
        "Lio/rong/imlib/model/Conversation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

.field final synthetic val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field final synthetic val$targetId:Ljava/lang/String;

.field final synthetic val$what:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;I)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$targetId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iput p4, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$what:I

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation;)V
    .locals 3

    .line 159
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$targetId:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$402(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;)Ljava/lang/String;

    .line 160
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$502(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imlib/model/Conversation$ConversationType;

    .line 161
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 162
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$what:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->val$targetId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 155
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
