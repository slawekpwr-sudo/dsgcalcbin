.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;)V
    .locals 0

    .line 523
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 526
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object p2, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 527
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$400(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    return-void
.end method
