.class Lio/rong/imkit/widget/CSEvaluateDialog$14;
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

    .line 253
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->val$edit:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 256
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 257
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->val$edit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 258
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$200(Lio/rong/imkit/widget/CSEvaluateDialog;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$300(Lio/rong/imkit/widget/CSEvaluateDialog;)I

    move-result v4

    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$400(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    move-result-object v5

    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lio/rong/imlib/RongIMClient;->evaluateCustomService(Ljava/lang/String;ILio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 260
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$14;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;->onEvaluateSubmit()V

    :cond_0
    return-void
.end method
