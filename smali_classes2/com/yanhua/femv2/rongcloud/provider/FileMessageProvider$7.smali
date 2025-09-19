.class Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;
.super Ljava/lang/Object;
.source "FileMessageProvider.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->showFriendListDialogForward(Lio/rong/message/FileMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

.field final synthetic val$content:Lio/rong/message/FileMessage;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lio/rong/message/FileMessage;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->val$content:Lio/rong/message/FileMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 529
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object p2

    const p4, 0x7f100569

    invoke-virtual {p2, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$300(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Ljava/lang/String;)V

    .line 532
    sget-boolean p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->isFriend:Z

    if-eqz p1, :cond_0

    .line 535
    sget-object p1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    const-string p2, "0"

    goto :goto_0

    .line 537
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$100(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Lcom/yanhua/femv2/adapter/GroupListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/GroupListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 538
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 539
    sget-object p1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 541
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->val$content:Lio/rong/message/FileMessage;

    invoke-static {p2, p1, p3}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 542
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;)V

    const/4 p4, 0x0

    invoke-virtual {p2, p1, p4, p4, p3}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method
