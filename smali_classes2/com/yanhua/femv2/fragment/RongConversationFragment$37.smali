.class Lcom/yanhua/femv2/fragment/RongConversationFragment$37;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z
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

    .line 1643
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$37;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1645
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$37;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/CSEvaluateDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1646
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$37;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1302(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog;

    :cond_0
    return-void
.end method
