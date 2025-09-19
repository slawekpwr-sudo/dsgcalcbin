.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialogforReSendCount(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 0

    .line 2063
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$tip:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2066
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2067
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 2068
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    .line 2070
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1100ca

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    .line 2071
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 2072
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2073
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 2074
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 2075
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10022d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2076
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0900aa

    .line 2090
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 2091
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f100164

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2092
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$2;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2101
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2102
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2103
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
