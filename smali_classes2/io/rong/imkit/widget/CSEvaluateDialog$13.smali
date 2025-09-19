.class Lio/rong/imkit/widget/CSEvaluateDialog$13;
.super Ljava/lang/Object;
.source "CSEvaluateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/CSEvaluateDialog;->showStarMessage(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

.field final synthetic val$edit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/EditText;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->val$edit:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 247
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 248
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->val$edit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 249
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 250
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$13;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;->onEvaluateCanceled()V

    :cond_0
    return-void
.end method
