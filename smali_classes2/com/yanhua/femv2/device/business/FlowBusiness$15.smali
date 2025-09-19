.class Lcom/yanhua/femv2/device/business/FlowBusiness$15;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunctionbLoadDialog(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$tip:Ljava/lang/String;

.field final synthetic val$uploadLen:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;I)V
    .locals 0

    .line 2805
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->val$tip:Ljava/lang/String;

    iput p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->val$uploadLen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2808
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1300(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    .line 2809
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v1, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1402(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/yanhua/femv2/ui/CustomProgressDialog;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 2810
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1400(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 2811
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1400(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 2812
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1400(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->val$tip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    .line 2813
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->val$uploadLen:I

    if-lez v0, :cond_0

    .line 2814
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1502(Lcom/yanhua/femv2/device/business/FlowBusiness;Lbuffer/IoBuffer;)Lbuffer/IoBuffer;

    .line 2815
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte v1, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte v2, v2, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$800(Lcom/yanhua/femv2/device/business/FlowBusiness;BB)V

    :cond_0
    return-void
.end method
