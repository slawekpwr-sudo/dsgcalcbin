.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;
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

    .line 747
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 750
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 751
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;->this$1:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->close()V

    :cond_0
    return-void
.end method
