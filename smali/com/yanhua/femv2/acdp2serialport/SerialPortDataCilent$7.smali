.class Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;
.super Ljava/lang/Object;
.source "SerialPortDataCilent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->initSendThread_ToLocalUDP()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 404
    :cond_0
    :goto_0
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz v0, :cond_1

    .line 406
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$400(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_0

    .line 408
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recevSerialPortData([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 411
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 414
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$400(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    return-void
.end method
