.class Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;
.super Ljava/lang/Object;
.source "RongConversationListAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIConversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

.field final synthetic val$data:Lio/rong/imkit/model/UIConversation;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;->this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;->this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-static {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->access$000(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;->this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-static {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->access$000(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-interface {v0, p1, v1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;->onPortraitItemLongClick(Landroid/view/View;Lio/rong/imkit/model/UIConversation;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
