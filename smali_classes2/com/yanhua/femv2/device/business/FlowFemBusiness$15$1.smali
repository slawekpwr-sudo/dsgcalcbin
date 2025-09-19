.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;)V
    .locals 0

    .line 1664
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1667
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1668
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 1670
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1671
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    goto :goto_0

    .line 1672
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x15

    if-eq p1, v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x16

    if-ne p1, v0, :cond_2

    .line 1674
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspForE005Finished(BB)V

    :cond_2
    :goto_0
    return-void
.end method
