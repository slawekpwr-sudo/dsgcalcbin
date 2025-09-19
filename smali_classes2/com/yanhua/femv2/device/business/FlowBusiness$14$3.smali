.class Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$14;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$14;)V
    .locals 0

    .line 2738
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2741
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$14;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->clickTipBtn(I)V

    .line 2742
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$14;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1100(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    return-void
.end method
