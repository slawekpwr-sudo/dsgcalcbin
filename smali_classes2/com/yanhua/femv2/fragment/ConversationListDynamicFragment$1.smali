.class Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;
.super Ljava/lang/Object;
.source "ConversationListDynamicFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 58
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/ListPushMsgActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
