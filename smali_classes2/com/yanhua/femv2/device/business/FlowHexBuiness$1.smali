.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$1;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness;->startBusiness()V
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

    .line 110
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 114
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$000(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)V

    return-void
.end method
