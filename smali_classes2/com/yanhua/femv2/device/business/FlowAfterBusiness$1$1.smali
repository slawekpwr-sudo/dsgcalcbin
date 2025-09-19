.class Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1$1;
.super Ljava/lang/Object;
.source "FlowAfterBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1$1;->this$1:Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    .line 542
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1$1;->this$1:Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 2

    .line 531
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1$1;->this$1:Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->POST_DEDUCT_POINT_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 533
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1$1;->this$1:Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;[B)V

    return-void
.end method
