.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;)V
    .locals 0

    .line 1069
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1072
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1073
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method
