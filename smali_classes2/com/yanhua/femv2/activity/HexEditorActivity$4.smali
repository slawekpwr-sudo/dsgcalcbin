.class Lcom/yanhua/femv2/activity/HexEditorActivity$4;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/DialogUtils$CallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/HexEditorActivity;->checkDevLoadStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/HexEditorActivity;)V
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$4;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 2

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$4;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$300(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/presenter/HexPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method public onSure()V
    .locals 1

    .line 432
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$4;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$300(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/presenter/HexPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    return-void
.end method
