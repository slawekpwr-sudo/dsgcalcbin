.class Lio/rong/imkit/widget/CSEvaluateDialog$2;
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

    .line 72
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$2;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 75
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$2;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 76
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$2;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$100(Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;->onEvaluateCanceled()V

    :cond_0
    return-void
.end method
