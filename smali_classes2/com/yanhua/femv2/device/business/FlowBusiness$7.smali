.class Lcom/yanhua/femv2/device/business/FlowBusiness$7;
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

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V
    .locals 0

    .line 1767
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$7;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$7;->val$tip:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1770
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$7;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$7;->val$tip:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$400(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V

    return-void
.end method
