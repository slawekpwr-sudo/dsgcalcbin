.class Lcom/yanhua/femv2/fragment/RongConversationFragment$29;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onSelectCustomerServiceGroup(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$groupList:Ljava/util/List;

.field final synthetic val$singleChoiceDialog:Lio/rong/imkit/widget/SingleChoiceDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/widget/SingleChoiceDialog;Ljava/util/List;)V
    .locals 0

    .line 1320
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->val$singleChoiceDialog:Lio/rong/imkit/widget/SingleChoiceDialog;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->val$groupList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1322
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->val$singleChoiceDialog:Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-virtual {p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->getSelectItem()I

    move-result p1

    .line 1323
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;->val$groupList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/CSGroupItem;

    invoke-virtual {p1}, Lio/rong/imlib/model/CSGroupItem;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lio/rong/imlib/RongIMClient;->selectCustomServiceGroup(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
