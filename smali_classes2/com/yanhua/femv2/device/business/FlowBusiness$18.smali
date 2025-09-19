.class Lcom/yanhua/femv2/device/business/FlowBusiness$18;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->loadFile()V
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

    .line 2925
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2928
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1800(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 2929
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$18;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1802(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    return-void
.end method
