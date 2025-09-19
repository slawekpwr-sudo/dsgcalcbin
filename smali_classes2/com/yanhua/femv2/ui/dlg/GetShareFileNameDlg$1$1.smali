.class Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$1;
.super Ljava/lang/Object;
.source "GetShareFileNameDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$1;->this$1:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$1;->this$1:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
