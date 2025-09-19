.class Lcom/yanhua/femv2/device/business/FlowBusiness$17;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V
    .locals 0

    .line 2850
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->val$tip:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2853
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$300(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    .line 2854
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v1, Landroid/app/Dialog;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 2855
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ae

    .line 2856
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2857
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2858
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const v2, 0x7f0902d9

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    invoke-static {v1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1702(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/ProgressBar;)Landroid/widget/ProgressBar;

    .line 2859
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2860
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2861
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
