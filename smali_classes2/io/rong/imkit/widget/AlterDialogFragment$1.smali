.class Lio/rong/imkit/widget/AlterDialogFragment$1;
.super Ljava/lang/Object;
.source "AlterDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/AlterDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/AlterDialogFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/AlterDialogFragment;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lio/rong/imkit/widget/AlterDialogFragment$1;->this$0:Lio/rong/imkit/widget/AlterDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 61
    iget-object p1, p0, Lio/rong/imkit/widget/AlterDialogFragment$1;->this$0:Lio/rong/imkit/widget/AlterDialogFragment;

    invoke-static {p1}, Lio/rong/imkit/widget/AlterDialogFragment;->access$000(Lio/rong/imkit/widget/AlterDialogFragment;)Lio/rong/imkit/widget/AlterDialogFragment$AlterDialogBtnListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lio/rong/imkit/widget/AlterDialogFragment$1;->this$0:Lio/rong/imkit/widget/AlterDialogFragment;

    invoke-static {p1}, Lio/rong/imkit/widget/AlterDialogFragment;->access$000(Lio/rong/imkit/widget/AlterDialogFragment;)Lio/rong/imkit/widget/AlterDialogFragment$AlterDialogBtnListener;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/widget/AlterDialogFragment$1;->this$0:Lio/rong/imkit/widget/AlterDialogFragment;

    invoke-interface {p1, p2}, Lio/rong/imkit/widget/AlterDialogFragment$AlterDialogBtnListener;->onDialogPositiveClick(Lio/rong/imkit/widget/AlterDialogFragment;)V

    :cond_0
    return-void
.end method
