.class Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;
.super Ljava/lang/Object;
.source "AlertDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/AlertDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/AlertDlg;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 42
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-nez p1, :cond_0

    .line 43
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    goto :goto_0

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget-wide v1, v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mId:J

    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget v3, p1, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mType:I

    const/4 v4, 0x0

    const/4 p1, 0x0

    new-array v5, p1, [Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->onBtnTap(JII[Ljava/lang/String;)V

    :goto_0
    return-void
.end method
