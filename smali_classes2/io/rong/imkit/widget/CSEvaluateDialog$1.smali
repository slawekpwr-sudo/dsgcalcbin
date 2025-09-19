.class Lio/rong/imkit/widget/CSEvaluateDialog$1;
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

.field final synthetic val$linearLayout:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x1

    .line 59
    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    .line 60
    iget-object v1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 62
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 63
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$002(Lio/rong/imkit/widget/CSEvaluateDialog;Z)Z

    goto :goto_0

    .line 65
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-static {p1, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$002(Lio/rong/imkit/widget/CSEvaluateDialog;Z)Z

    .line 66
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$1;->val$linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    :goto_0
    return-void
.end method
