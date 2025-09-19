.class Lio/rong/imkit/utilities/PromptPopupDialog$1;
.super Ljava/lang/Object;
.source "PromptPopupDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/utilities/PromptPopupDialog;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/utilities/PromptPopupDialog;


# direct methods
.method constructor <init>(Lio/rong/imkit/utilities/PromptPopupDialog;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog$1;->this$0:Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 66
    iget-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog$1;->this$0:Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-static {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->access$000(Lio/rong/imkit/utilities/PromptPopupDialog;)Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 67
    iget-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog$1;->this$0:Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-static {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->access$000(Lio/rong/imkit/utilities/PromptPopupDialog;)Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;->onPositiveButtonClicked()V

    .line 69
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog$1;->this$0:Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-virtual {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->dismiss()V

    return-void
.end method
