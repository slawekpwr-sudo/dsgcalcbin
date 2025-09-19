.class Lcom/yanhua/femv2/fragment/RongConversationFragment$36;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$evaluate:Z

.field final synthetic val$robotType:Z


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/app/AlertDialog;ZZ)V
    .locals 0

    .line 1592
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$alertDialog:Landroid/app/AlertDialog;

    iput-boolean p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$evaluate:Z

    iput-boolean p4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$robotType:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1594
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1595
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1596
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1597
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$evaluate:Z

    if-eqz p1, :cond_0

    .line 1598
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-boolean v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->val$robotType:Z

    const-string v3, ""

    invoke-virtual {v0, v1, v3, v2, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z

    goto :goto_0

    .line 1600
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1601
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 1602
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_0

    .line 1604
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_0
    return-void
.end method
