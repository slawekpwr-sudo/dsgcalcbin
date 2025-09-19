.class Lcom/yanhua/femv2/device/business/FlowBusiness$11;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showTipDialog(Ljava/lang/String;B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$businessId:B

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;B)V
    .locals 0

    .line 2463
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->val$tip:Ljava/lang/String;

    iput-byte p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->val$businessId:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2466
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2467
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 2468
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 2470
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1100ca

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 2471
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 2472
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2473
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 2474
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0900aa

    .line 2475
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 2476
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10022d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2477
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$11;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2519
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2520
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2521
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
