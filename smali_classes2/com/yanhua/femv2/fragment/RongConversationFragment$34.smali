.class Lcom/yanhua/femv2/fragment/RongConversationFragment$34;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->showQuitLocationSharingDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/app/Activity;)V
    .locals 0

    .line 1508
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$34;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$34;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPositiveButtonClicked()V
    .locals 1

    .line 1510
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$34;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method
