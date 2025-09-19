.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness;->showErrorDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

.field final synthetic val$error:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V
    .locals 0

    .line 1055
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1058
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1059
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1060
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    .line 1062
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1100ca

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    .line 1063
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 1064
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1065
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->val$error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 1066
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0900aa

    .line 1067
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1068
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10022d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1069
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1076
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1077
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1078
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
