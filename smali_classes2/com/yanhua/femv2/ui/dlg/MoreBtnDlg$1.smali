.class Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;
.super Ljava/lang/Object;
.source "MoreBtnDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->onBtnTap(I[Ljava/lang/String;)V

    return-void
.end method
