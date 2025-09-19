.class Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;
.super Landroid/content/BroadcastReceiver;
.source "SerialPortDataCilent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;-><init>(Landroid/content/Context;)V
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

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 107
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.yanhua.femv2.GRANT_USB"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    iput-boolean v0, p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    .line 112
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$1;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 119
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$102(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;Z)Z

    .line 121
    sput-boolean v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$200(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$300(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {v1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$300(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f10052d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 126
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 127
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$102(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;Z)Z

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    iput-boolean v0, p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    .line 129
    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 130
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$2;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$2;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method
