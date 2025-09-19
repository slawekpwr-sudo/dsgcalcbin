.class Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;
.super Lio/rong/imlib/RongIMClient$OperationCallback;
.source "MessageListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/adapter/MessageListAdapter$8;)V
    .locals 0

    .line 599
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$OperationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 2

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendReadReceiptRequest failed, errorCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MessageListAdapter"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess()V
    .locals 5

    .line 602
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 604
    new-instance v0, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v0}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    .line 605
    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v1, v1, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, v0}, Lio/rong/imkit/model/UIMessage;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    :cond_0
    const/4 v1, 0x1

    .line 607
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 608
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v2, v2, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$string;->rc_read_receipt_status:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v3

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 609
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 610
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8$1;->this$1:Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;->val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
