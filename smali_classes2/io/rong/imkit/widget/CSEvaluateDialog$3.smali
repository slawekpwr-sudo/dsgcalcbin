.class Lio/rong/imkit/widget/CSEvaluateDialog$3;
.super Ljava/lang/Object;
.source "CSEvaluateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/CSEvaluateDialog;->showRobot(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/CSEvaluateDialog;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/CSEvaluateDialog;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$3;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 83
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$3;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$200(Lio/rong/imkit/widget/CSEvaluateDialog;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$3;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$000(Lio/rong/imkit/widget/CSEvaluateDialog;)Z

    move-result v1

    const-string v2, ""

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imlib/RongIMClient;->evaluateCustomService(Ljava/lang/String;ZLjava/lang/String;)V

    .line 84
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$3;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 85
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$3;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;->onEvaluateSubmit()V

    :cond_0
    return-void
.end method
