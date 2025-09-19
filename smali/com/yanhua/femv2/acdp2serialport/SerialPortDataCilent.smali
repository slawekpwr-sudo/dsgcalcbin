.class public Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;
.super Ljava/lang/Object;
.source "SerialPortDataCilent.java"

# interfaces
.implements Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;
.implements Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;,
        Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;
    }
.end annotation


# static fields
.field public static ACDP2PORT_TCP:I = 0x2712

.field private static final BIND_DATA:[B

.field private static final INTENT_ACTION_GRANT_USB:Ljava/lang/String; = "com.yanhua.femv2.GRANT_USB"

.field public static final SCAN_DATA:[B

.field public static final TAG:Ljava/lang/String; = "SerialPortDataCilent"

.field private static final USB_DEVICE_ATTACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_ATTACHED"

.field private static final USB_DEVICE_DETACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_DETACHED"

.field private static final WRITE_WAIT_MILLIS:I = 0x7d0

.field public static connected:Z = false

.field public static instance:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;


# instance fields
.field public arlerTipShow:Z

.field private baudRate:I

.field private final broadcastReceiver:Landroid/content/BroadcastReceiver;

.field private deviceId:I

.field private isMount:Z

.field private mContext:Landroid/content/Context;

.field private final mDeviceItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hoho/android/usbserial/util/DeviceItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSendThread_ToLocalUDP:Ljava/lang/Thread;

.field private portNum:I

.field private reSendRTCTime:Z

.field private recvQueue_fromserialport_toudplocal:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field public serialPortListener:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;

.field private usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

.field private usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x1b

    new-array v0, v0, [B

    .line 79
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->SCAN_DATA:[B

    const/4 v0, 0x5

    new-array v0, v0, [B

    .line 511
    fill-array-data v0, :array_1

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->BIND_DATA:[B

    return-void

    :array_0
    .array-data 1
        -0x2ft
        0x0t
        0x18t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        -0x2ft
        0x0t
        0xet
        0x2t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    .line 73
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->recvQueue_fromserialport_toudplocal:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mDeviceItems:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 83
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    .line 85
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->reSendRTCTime:Z

    const/4 v0, 0x0

    .line 398
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mSendThread_ToLocalUDP:Ljava/lang/Thread;

    .line 102
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const-string v1, "SerialPortDataCilent"

    invoke-virtual {v0, v1, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->registerCurrentConnectModeListener(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;)V

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    .line 104
    new-instance p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connect()V

    return-void
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->disconnect()V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Landroid/content/Context;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->recvQueue_fromserialport_toudplocal:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method private connect()V
    .locals 7

    .line 311
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 315
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "usb"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbManager;

    .line 316
    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/usb/UsbDevice;

    .line 317
    invoke-virtual {v3}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v4

    iget v5, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->deviceId:I

    if-ne v4, v5, :cond_1

    move-object v0, v3

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    .line 322
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onNotDeviceException()V

    return-void

    .line 325
    :cond_3
    invoke-static {}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->getDefaultProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v0

    if-nez v0, :cond_4

    .line 327
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onNotDeviceException()V

    return-void

    .line 330
    :cond_4
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget v3, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->portNum:I

    if-ge v2, v3, :cond_5

    .line 331
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onNotDeviceException()V

    return-void

    .line 335
    :cond_5
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_7

    .line 336
    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    if-eqz v2, :cond_7

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-nez v0, :cond_6

    .line 338
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->needPermissionTip(Z)V

    goto :goto_1

    .line 340
    :cond_6
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V

    :goto_1
    return-void

    .line 346
    :cond_7
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v2

    iget v4, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->portNum:I

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    iput-object v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    .line 347
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v2

    if-nez v2, :cond_9

    .line 349
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 350
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v2, v4, :cond_8

    const/high16 v2, 0x4000000

    goto :goto_2

    :cond_8
    const/4 v2, 0x0

    .line 351
    :goto_2
    iget-object v4, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    new-instance v5, Landroid/content/Intent;

    const-string v6, "com.yanhua.femv2.GRANT_USB"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v3, v5, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 352
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    return-void

    :cond_9
    if-nez v2, :cond_a

    return-void

    .line 360
    :cond_a
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->open(Landroid/hardware/usb/UsbDeviceConnection;)V

    .line 361
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    iget v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->baudRate:I

    const/16 v2, 0x8

    const/4 v4, 0x1

    invoke-interface {v0, v1, v2, v4, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setParameters(IIII)V

    .line 362
    new-instance v0, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-direct {v0, v1, p0}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;-><init>(Lcom/hoho/android/usbserial/driver/UsbSerialPort;Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    .line 363
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->setReadBufferSize(I)V

    .line 364
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->start()V

    .line 365
    sput-boolean v4, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    .line 366
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    .line 367
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->initSendThread_ToLocalUDP()V

    const-wide/16 v0, 0x1f4

    .line 369
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 371
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setRTCTimeData()[B

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-interface {v0, v1, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V

    .line 372
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setRTCTimeData()[B

    move-result-object v1

    invoke-interface {v0, v1, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V

    .line 373
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getSCanData()[B

    move-result-object v1

    invoke-interface {v0, v1, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V

    .line 374
    iput-boolean v4, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->reSendRTCTime:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    nop

    .line 376
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->disconnect()V

    .line 378
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    if-eqz v0, :cond_b

    const-wide/16 v0, 0xbb8

    .line 380
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 381
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 382
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$6;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$6;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 389
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_b
    :goto_3
    return-void
.end method

.method private disconnect()V
    .locals 3

    const/4 v0, 0x0

    .line 425
    sput-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    .line 426
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 427
    invoke-virtual {v1, v2}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->setListener(Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;)V

    .line 428
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    invoke-virtual {v1}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->stop()V

    .line 430
    :cond_0
    iput-object v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    .line 432
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    if-eqz v1, :cond_1

    .line 433
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 436
    :cond_1
    :goto_0
    iput-object v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    .line 437
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->recvQueue_fromserialport_toudplocal:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 438
    iput-object v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mSendThread_ToLocalUDP:Ljava/lang/Thread;

    .line 439
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iput-boolean v0, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 440
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 441
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 442
    sput-boolean v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->isAreadyUpdateShowIcon:Z

    .line 443
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string/jumbo v1, "udp_dev_unbind_event"

    .line 444
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 445
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 446
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    .line 448
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-nez v0, :cond_2

    .line 449
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    goto :goto_1

    .line 451
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->usbDisConnectTip()V

    .line 453
    :goto_1
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->UNCONNECT:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result v0

    sput v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->CURRENT_VERSION_NUMBER:I

    .line 455
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    .line 456
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getLastBindDevId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "last_bind_dev_id"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private getBindDevData()[B
    .locals 5

    const/16 v0, 0x11

    .line 514
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    .line 515
    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 516
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getMac()[B

    move-result-object v1

    .line 517
    sget-object v2, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->BIND_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 518
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 519
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yy:MM:dd:HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 520
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ":"

    .line 521
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 523
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    .line 524
    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-byte v4, v4

    .line 525
    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 527
    :cond_0
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 528
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;
    .locals 2

    .line 91
    sget-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->instance:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    if-nez v0, :cond_1

    .line 92
    const-class v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->instance:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->instance:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    .line 96
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 98
    :cond_1
    :goto_0
    sget-object p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->instance:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    return-object p0
.end method

.method private getMac()[B
    .locals 3

    .line 532
    invoke-static {}, Lcom/yanhua/femv2/utils/ToolUtils;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method private getSCanData()[B
    .locals 4

    .line 588
    sget-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->SCAN_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x5

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 589
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x6a

    .line 590
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 591
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 592
    sget-object v2, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->SCAN_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 593
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 594
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 595
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private initSendThread_ToLocalUDP()V
    .locals 2

    .line 400
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mSendThread_ToLocalUDP:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 401
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$7;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mSendThread_ToLocalUDP:Ljava/lang/Thread;

    .line 417
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mSendThread_ToLocalUDP:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method private onNotDeviceException()V
    .locals 1

    .line 257
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    if-eqz v0, :cond_0

    .line 258
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->scanUsbDevice()V

    :cond_0
    return-void
.end method

.method private receiveForTcp([B)V
    .locals 1

    .line 567
    :try_start_0
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz v0, :cond_0

    .line 568
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getSocket()Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReceiveForSerialData([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 572
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private receiveForUdp([B)V
    .locals 2

    .line 557
    :try_start_0
    array-length v0, p1

    const/16 v1, 0x8

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x7

    aget-byte v1, p1, v1

    if-eq v0, v1, :cond_0

    .line 558
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->recvQueue_fromserialport_toudplocal:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 562
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private scanUsbDevice()V
    .locals 5

    .line 236
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    if-eqz v0, :cond_0

    .line 237
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    .line 238
    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$3;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;Ljava/util/concurrent/ScheduledExecutorService;)V

    const-wide/16 v2, 0x3e8

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_0
    return-void
.end method

.method private setRTCTimeData()[B
    .locals 4

    .line 500
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getBindDevData()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x5

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 501
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x6a

    .line 502
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 503
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 504
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getBindDevData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 505
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 506
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 507
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public changeSuccess(Ljava/util/concurrent/LinkedBlockingQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public currentMode(I)V
    .locals 0

    return-void
.end method

.method public getUsbDeviceList()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hoho/android/usbserial/util/DeviceItem;",
            ">;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "usb"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    .line 201
    invoke-static {}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->getDefaultProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v1

    .line 202
    invoke-static {}, Lcom/hoho/android/usbserial/util/CustomProber;->getCustomProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v2

    .line 203
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mDeviceItems:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 204
    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/usb/UsbDevice;

    .line 205
    invoke-virtual {v1, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    if-nez v4, :cond_1

    .line 207
    invoke-virtual {v2, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    :cond_1
    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 210
    :goto_1
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 211
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mDeviceItems:Ljava/util/ArrayList;

    new-instance v7, Lcom/hoho/android/usbserial/util/DeviceItem;

    invoke-direct {v7, v3, v5, v4}, Lcom/hoho/android/usbserial/util/DeviceItem;-><init>(Landroid/hardware/usb/UsbDevice;ILcom/hoho/android/usbserial/driver/UsbSerialDriver;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 213
    :cond_2
    iget-object v4, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mDeviceItems:Ljava/util/ArrayList;

    new-instance v6, Lcom/hoho/android/usbserial/util/DeviceItem;

    const/4 v7, 0x0

    invoke-direct {v6, v3, v5, v7}, Lcom/hoho/android/usbserial/util/DeviceItem;-><init>(Landroid/hardware/usb/UsbDevice;ILcom/hoho/android/usbserial/driver/UsbSerialDriver;)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 216
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mDeviceItems:Ljava/util/ArrayList;

    return-object v0
.end method

.method public handleDisconnect()V
    .locals 2

    const/4 v0, 0x0

    .line 288
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    .line 289
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 290
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$5;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public init()V
    .locals 0

    .line 153
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 154
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onResume()V

    return-void
.end method

.method public isMount()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->isMount:Z

    return v0
.end method

.method public needPermissionTip(Z)V
    .locals 6

    .line 265
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    const v2, 0x7f10054a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    const v4, 0x7f100525

    .line 266
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    new-instance v5, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    move v4, p1

    .line 265
    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;ZLcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;)V

    return-void
.end method

.method public onNewData([B)V
    .locals 8

    .line 462
    array-length v0, p1

    const/4 v1, 0x2

    if-le v0, v1, :cond_4

    .line 463
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->serialPortListener:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;

    if-eqz v0, :cond_0

    .line 464
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;->callback([B)V

    :cond_0
    const/4 v0, 0x0

    .line 467
    aget-byte v1, p1, v0

    const-string v2, "SerialPortDataCilent"

    const/16 v3, 0x5a

    const/16 v4, -0x5b

    const/4 v5, 0x1

    if-ne v1, v4, :cond_1

    aget-byte v1, p1, v5

    if-ne v1, v3, :cond_1

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewData  \u4e32\u53e3\u6536\u5230\u7684\u6570\u636e A55A 6002: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->receiveForTcp([B)V

    goto/16 :goto_0

    .line 471
    :cond_1
    aget-byte v1, p1, v0

    const/4 v6, 0x4

    if-ne v1, v4, :cond_2

    aget-byte v1, p1, v5

    const/16 v7, 0x6a

    if-ne v1, v7, :cond_2

    aget-byte v1, p1, v6

    const/16 v7, -0x2f

    if-ne v1, v7, :cond_2

    .line 473
    aput-byte v3, p1, v5

    .line 474
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNewData  \u4e32\u53e3\u6536\u5230\u7684\u6570\u636e A56A 6003: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->receiveForUdp([B)V

    .line 477
    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->reSendRTCTime:Z

    if-eqz p1, :cond_4

    .line 478
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->reSendRTCTime:Z

    .line 479
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    if-eqz p1, :cond_4

    .line 481
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setRTCTimeData()[B

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-interface {p1, v0, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 483
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 488
    :cond_2
    aget-byte v0, p1, v0

    if-ne v0, v4, :cond_3

    aget-byte v0, p1, v5

    const/16 v1, 0x7a

    if-ne v0, v1, :cond_3

    aget-byte v0, p1, v6

    const/16 v1, -0x40

    if-ne v0, v1, :cond_3

    .line 490
    aput-byte v3, p1, v5

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewData  \u4e32\u53e3\u6536\u5230\u7684\u6570\u636e A57A 6004 : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->receiveForTcp([B)V

    goto :goto_0

    .line 494
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->receiveForTcp([B)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onProfile()V
    .locals 3

    .line 161
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getUsbDeviceList()Ljava/util/List;

    move-result-object v0

    .line 162
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "SerialPortDataCilent"

    const-string/jumbo v1, "usb\u8bbe\u5907\u4e3a\u7a7a\u91cd\u65b0\u626b\u63cf"

    .line 163
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->scanUsbDevice()V

    return-void

    .line 167
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 169
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hoho/android/usbserial/util/DeviceItem;

    .line 170
    iget-object v1, v0, Lcom/hoho/android/usbserial/util/DeviceItem;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v1

    iget v0, v0, Lcom/hoho/android/usbserial/util/DeviceItem;->port:I

    const v2, 0x1b904

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setUsbAcmProfile(III)V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 178
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.yanhua.femv2.GRANT_USB"

    .line 179
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    .line 180
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    .line 181
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 182
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 184
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v0, :cond_0

    .line 185
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$2;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onRunError(Ljava/lang/Exception;)V
    .locals 2

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "\u4e32\u53e3\u5f02\u5e38 226 onRunError\uff1ae "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SerialPortDataCilent"

    invoke-static {v0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendDataToSerialPort([B)V
    .locals 3

    .line 535
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    if-eqz v0, :cond_1

    .line 536
    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 541
    :cond_0
    :try_start_0
    array-length v0, p1

    if-lez v0, :cond_1

    .line 543
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 544
    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 545
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/16 v0, 0x7d0

    invoke-interface {p1, v1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V

    const-string p1, "SerialPortDataCilent"

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u4e32\u53e3\u53d1\u9001--\u300b "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 549
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public sendKeepLiveData()V
    .locals 3

    .line 599
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v0, :cond_0

    .line 600
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    if-eqz v0, :cond_0

    .line 602
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getSCanData()[B

    move-result-object v1

    const/16 v2, 0x32

    invoke-interface {v0, v1, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 604
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public setOnSerialPortListener(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->serialPortListener:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;

    return-void
.end method

.method public setUsbAcmProfile(III)V
    .locals 2

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deviceId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " portNum = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " baudRate "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SerialPortDataCilent"

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    iput p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->deviceId:I

    .line 227
    iput p2, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->portNum:I

    .line 228
    iput p3, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->baudRate:I

    return-void
.end method
