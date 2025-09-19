.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096005(Ljava/nio/ByteBuffer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

.field final synthetic val$fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;->val$fileName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 449
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;->val$fileName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->showFileSaveDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
