.class Lcom/yanhua/femv2/device/business/FlowBusiness$13;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 2697
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$13;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2700
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$13;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2701
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$13;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 2702
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$13;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$902(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    :cond_0
    return-void
.end method
