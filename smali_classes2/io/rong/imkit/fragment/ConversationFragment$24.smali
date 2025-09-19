.class Lio/rong/imkit/fragment/ConversationFragment$24;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$evaluate:Z

.field final synthetic val$robotType:Z


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;Landroid/app/AlertDialog;ZZ)V
    .locals 0

    .line 1414
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$alertDialog:Landroid/app/AlertDialog;

    iput-boolean p3, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$evaluate:Z

    iput-boolean p4, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$robotType:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1417
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1418
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1419
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1420
    iget-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$evaluate:Z

    if-eqz p1, :cond_0

    .line 1421
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-boolean v2, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->val$robotType:Z

    const-string v3, ""

    invoke-virtual {v0, v1, v3, v2, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z

    goto :goto_0

    .line 1423
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {p1}, Lio/rong/imkit/fragment/ConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1424
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 1425
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_0

    .line 1427
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$24;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {p1}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_0
    return-void
.end method
