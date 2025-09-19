.class Lcom/yanhua/femv2/device/business/FlowBusiness$16;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;I)V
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

    .line 2829
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->val$tip:Ljava/lang/String;

    iput p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->val$uploadLen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2832
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$300(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    .line 2833
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v1, Landroid/app/Dialog;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 2834
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ae

    .line 2835
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2836
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2837
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const v2, 0x7f0902d9

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    invoke-static {v1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1702(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/ProgressBar;)Landroid/widget/ProgressBar;

    .line 2838
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2839
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2840
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 2841
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->val$uploadLen:I

    if-lez v0, :cond_0

    .line 2842
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1502(Lcom/yanhua/femv2/device/business/FlowBusiness;Lbuffer/IoBuffer;)Lbuffer/IoBuffer;

    .line 2843
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte v1, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$16;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte v2, v2, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$800(Lcom/yanhua/femv2/device/business/FlowBusiness;BB)V

    :cond_0
    return-void
.end method
