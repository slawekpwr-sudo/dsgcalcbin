.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showProcessState(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$description:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V
    .locals 0

    .line 2028
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->val$description:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2031
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2032
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$902(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 2034
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->val$description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 2035
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2036
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
