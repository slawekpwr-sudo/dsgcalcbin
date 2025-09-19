.class Lcom/yanhua/femv2/fragment/RongConversationFragment$13;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 634
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$13;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageItemLongClick(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Z
    .locals 0

    .line 636
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$13;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->setMoreActionState(Lio/rong/imkit/model/UIMessage;)V

    const/4 p1, 0x1

    return p1
.end method
