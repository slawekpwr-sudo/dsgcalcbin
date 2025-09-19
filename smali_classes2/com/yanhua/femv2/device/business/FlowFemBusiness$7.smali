.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showFileSaveDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$cDirpathTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/TextView;)V
    .locals 0

    .line 1455
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1458
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1459
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    return-void
.end method
