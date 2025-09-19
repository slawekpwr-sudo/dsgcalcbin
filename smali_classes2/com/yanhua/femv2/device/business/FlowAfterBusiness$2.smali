.class Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;
.super Ljava/lang/Object;
.source "FlowAfterBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->postLogout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;)V
    .locals 0

    .line 575
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    .line 583
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_LOGOUT_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 1

    .line 578
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_LOGOUT_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
