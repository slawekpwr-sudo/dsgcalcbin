.class Lcom/yanhua/femv2/device/business/FlowBusiness$5;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->commandHandler_7109_Hex([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$btnContentSupid:[Ljava/lang/String;

.field final synthetic val$contentSupid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1267
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->val$contentSupid:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->val$btnContentSupid:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1270
    new-instance v0, Lcom/yanhua/femv2/ui/DialogUtil;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f0c0091

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/ui/DialogUtil;-><init>(Landroid/content/Context;I)V

    .line 1271
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->val$contentSupid:Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->val$btnContentSupid:[Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/DialogUtil;->showHexTipDialog(Ljava/util/Map;Ljava/lang/String;[Ljava/lang/String;Lcom/yanhua/femv2/device/business/Flow;)V

    return-void
.end method
