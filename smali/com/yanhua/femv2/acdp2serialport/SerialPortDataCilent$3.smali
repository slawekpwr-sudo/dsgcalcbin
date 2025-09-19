.class Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;
.super Ljava/lang/Object;
.source "SerialPortDataCilent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->scanUsbDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

.field final synthetic val$executors:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    iput-object p2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->val$executors:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getUsbDeviceList()Ljava/util/List;

    move-result-object v0

    .line 242
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->val$executors:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 245
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$000(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    :cond_0
    return-void
.end method
