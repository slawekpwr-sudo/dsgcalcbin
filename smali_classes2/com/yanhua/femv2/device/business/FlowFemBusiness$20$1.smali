.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;)V
    .locals 0

    .line 2076
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 2080
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getTimeout()I

    move-result v6

    .line 2081
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v2

    .line 2083
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object v0, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendType()I

    move-result v1

    array-length p1, v2

    add-int/lit8 v4, p1, -0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v3, 0x0

    const/16 v5, 0xa

    invoke-virtual/range {v0 .. v8}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->reset(I[BIIIIJ)V

    .line 2084
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->val$sendDataObject:Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->resend(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 2085
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 2086
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$1000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    return-void
.end method
