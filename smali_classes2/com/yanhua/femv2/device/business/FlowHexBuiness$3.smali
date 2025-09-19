.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)V
    .locals 0

    .line 979
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 982
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$100(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 983
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$100(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 984
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$102(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    :cond_0
    return-void
.end method
