.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;)V
    .locals 0

    .line 1634
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1637
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1638
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 1639
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    return-void
.end method
