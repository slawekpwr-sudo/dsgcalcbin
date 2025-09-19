.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->dismissProcessState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 2047
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2050
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2051
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method
