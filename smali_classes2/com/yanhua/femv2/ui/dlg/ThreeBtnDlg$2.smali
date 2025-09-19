.class Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$2;
.super Ljava/lang/Object;
.source "ThreeBtnDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 46
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->onBtnTap(I[Ljava/lang/String;)V

    return-void
.end method
