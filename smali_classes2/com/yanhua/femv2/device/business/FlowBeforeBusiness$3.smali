.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V
    .locals 0

    .line 519
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 522
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$402(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Lcom/yanhua/femv2/ui/dlg/AlertDlg;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 523
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$400(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 530
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$400(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    return-void
.end method
