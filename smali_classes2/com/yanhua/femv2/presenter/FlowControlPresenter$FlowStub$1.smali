.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;)V
    .locals 0

    .line 713
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 716
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 720
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect_ACDP2_Net_6004()V

    .line 721
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v1, v1, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 722
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->start()V

    :cond_0
    return-void
.end method
