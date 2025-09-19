.class Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$4;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 449
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 451
    check-cast p1, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->getInputStr()Ljava/lang/String;

    move-result-object p1

    .line 452
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "transString:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "RCFragment"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$4;

    iget-object p2, p2, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onSendToggleClick(Landroid/view/View;Ljava/lang/String;)V

    .line 454
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$4;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
