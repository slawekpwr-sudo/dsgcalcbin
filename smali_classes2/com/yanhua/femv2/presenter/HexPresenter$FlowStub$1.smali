.class Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;
.super Ljava/lang/Object;
.source "HexPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

.field final synthetic val$error:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iput-object p2, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;->val$error:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;->val$error:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->bussinessExcption(Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    return-void
.end method
