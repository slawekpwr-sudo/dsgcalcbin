.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$16$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;)V
    .locals 0

    .line 1700
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1703
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1704
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 1705
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
