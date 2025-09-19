.class Lio/rong/imkit/widget/adapter/MessageListAdapter$9;
.super Ljava/lang/Object;
.source "MessageListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/adapter/MessageListAdapter;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

.field final synthetic val$data:Lio/rong/imkit/model/UIMessage;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 621
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iput-object p2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 624
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$400(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 625
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$400(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;->onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method
