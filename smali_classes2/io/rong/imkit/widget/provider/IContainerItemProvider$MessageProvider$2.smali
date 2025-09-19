.class Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;
.super Ljava/lang/Object;
.source "IContainerItemProvider.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$messageItemLongClickActions:Ljava/util/List;

.field final synthetic val$position:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;Ljava/util/List;Landroid/view/View;Lio/rong/imkit/model/UIMessage;I)V
    .locals 0

    .line 136
    iput-object p1, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->this$0:Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$messageItemLongClickActions:Ljava/util/List;

    iput-object p3, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$view:Landroid/view/View;

    iput-object p4, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    iput p5, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 3

    .line 139
    iget-object v0, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    iget-object p1, p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

    iget-object v0, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-interface {p1, v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;->onMessageItemLongClick(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 140
    iget-object p1, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->this$0:Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    iget-object v0, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$view:Landroid/view/View;

    iget v1, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$position:I

    iget-object v2, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->onItemLongClickAction(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V

    :cond_0
    return-void
.end method
