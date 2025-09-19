.class Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;
.super Ljava/lang/Object;
.source "HexPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 336
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 340
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect_ACDP2_Net_6004()V

    .line 341
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v1, v1, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 342
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->start()V

    :cond_0
    return-void
.end method
