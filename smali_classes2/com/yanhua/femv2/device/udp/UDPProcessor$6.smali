.class Lcom/yanhua/femv2/device/udp/UDPProcessor$6;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

.field final synthetic val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 0

    .line 1017
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iput-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;->val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1020
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;->val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->doManageAuto(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1022
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;->val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2302(Ljava/lang/String;)Ljava/lang/String;

    .line 1023
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
