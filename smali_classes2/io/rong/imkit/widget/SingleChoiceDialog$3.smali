.class Lio/rong/imkit/widget/SingleChoiceDialog$3;
.super Ljava/lang/Object;
.source "SingleChoiceDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/SingleChoiceDialog;->initData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/SingleChoiceDialog;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/SingleChoiceDialog;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 115
    iget-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->access$000(Lio/rong/imkit/widget/SingleChoiceDialog;)Lio/rong/imkit/widget/SingleChoiceAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/SingleChoiceAdapter;->getSelectItem()I

    move-result p1

    if-eq p3, p1, :cond_1

    .line 116
    iget-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    iget-object p1, p1, Lio/rong/imkit/widget/SingleChoiceDialog;->mButtonOK:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 117
    iget-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    iget-object p1, p1, Lio/rong/imkit/widget/SingleChoiceDialog;->mButtonOK:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 119
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->access$000(Lio/rong/imkit/widget/SingleChoiceDialog;)Lio/rong/imkit/widget/SingleChoiceAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lio/rong/imkit/widget/SingleChoiceAdapter;->setSelectItem(I)V

    .line 120
    iget-object p1, p0, Lio/rong/imkit/widget/SingleChoiceDialog$3;->this$0:Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-static {p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->access$000(Lio/rong/imkit/widget/SingleChoiceDialog;)Lio/rong/imkit/widget/SingleChoiceAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/SingleChoiceAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method
