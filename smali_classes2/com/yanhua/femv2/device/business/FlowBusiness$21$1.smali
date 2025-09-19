.class Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$21;)V
    .locals 0

    .line 3041
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3044
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 3045
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2102(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 3047
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100416

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2200(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;I)V

    .line 3048
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->val$file:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2300(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/io/File;)V

    return-void
.end method
