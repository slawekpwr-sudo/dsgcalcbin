.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;)V
    .locals 0

    .line 2092
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2095
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 2096
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$1000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 2097
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
