.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;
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

.field final synthetic val$action:I

.field final synthetic val$callbackId:Ljava/lang/String;

.field final synthetic val$req:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iput p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$action:I

    iput-object p3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$req:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$callbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz v0, :cond_0

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    :cond_0
    return-void
.end method

.method public onSure()V
    .locals 4

    .line 218
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iget v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$action:I

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$req:Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$300(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
