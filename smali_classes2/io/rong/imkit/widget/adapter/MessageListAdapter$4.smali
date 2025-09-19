.class Lio/rong/imkit/widget/adapter/MessageListAdapter$4;
.super Ljava/lang/Object;
.source "MessageListAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/adapter/MessageListAdapter;->bindViewClickEvent(Landroid/view/View;Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

.field final synthetic val$data:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;I)V
    .locals 0

    .line 315
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iput-object p2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    iput p3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 5

    .line 318
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 321
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationBehaviorListener()Lio/rong/imkit/RongIM$ConversationBehaviorListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 322
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationBehaviorListener()Lio/rong/imkit/RongIM$ConversationBehaviorListener;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$300(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v3

    invoke-interface {v0, v2, p1, v3}, Lio/rong/imkit/RongIM$ConversationBehaviorListener;->onMessageLongClick(Landroid/content/Context;Landroid/view/View;Lio/rong/imlib/model/Message;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 325
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationClickListener()Lio/rong/imkit/RongIM$ConversationClickListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 326
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationClickListener()Lio/rong/imkit/RongIM$ConversationClickListener;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$300(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v3

    invoke-interface {v0, v2, p1, v3}, Lio/rong/imkit/RongIM$ConversationClickListener;->onMessageLongClick(Landroid/content/Context;Landroid/view/View;Lio/rong/imlib/model/Message;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 332
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getNeedEvaluate(Lio/rong/imkit/model/UIMessage;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 333
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEvaluateProvider()Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;

    move-result-object v0

    goto :goto_0

    .line 335
    :cond_3
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/rong/imkit/RongContext;->getMessageTemplate(Ljava/lang/Class;)Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_4

    .line 337
    iget v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$position:I

    iget-object v3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0, p1, v2, v3, v4}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    :cond_4
    return v1
.end method
