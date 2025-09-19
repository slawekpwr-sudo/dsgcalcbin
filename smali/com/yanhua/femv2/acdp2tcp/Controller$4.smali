.class Lcom/yanhua/femv2/acdp2tcp/Controller$4;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V
    .locals 0

    .line 507
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$4;->this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBack(Landroid/app/Dialog;)V
    .locals 1

    .line 510
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 512
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_0

    .line 513
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    .line 514
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    move-result-object p1

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    :cond_0
    return-void
.end method

.method public onWaited(Landroid/app/Dialog;)V
    .locals 3

    .line 520
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f100534

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->showProcessState(Ljava/lang/String;)V

    .line 522
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 523
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    return-void
.end method
