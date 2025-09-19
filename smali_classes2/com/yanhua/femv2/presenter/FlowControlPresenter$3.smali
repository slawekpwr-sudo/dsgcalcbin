.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$3;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/DialogUtils$CallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/FlowControlPresenter;->onMainThread(Lcom/yanhua/femv2/javascript/JSReques2APP;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$3;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 0

    return-void
.end method

.method public onSure()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$3;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
