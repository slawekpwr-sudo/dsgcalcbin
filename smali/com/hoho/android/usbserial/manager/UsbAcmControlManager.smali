.class public Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;
.super Ljava/lang/Object;
.source "UsbAcmControlManager.java"

# interfaces
.implements Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;,
        Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;
    }
.end annotation


# static fields
.field private static final INTENT_ACTION_GRANT_USB:Ljava/lang/String; = "com.hoho.android.usbserial.GRANT_USB"

.field private static final READ_WAIT_MILLIS:I = 0x7d0

.field private static final TAG:Ljava/lang/String; = "UsbAcmControlManager"

.field private static final USB_DEVICE_ATTACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_ATTACHED"

.field private static final USB_DEVICE_DETACHED:Ljava/lang/String; = "android.hardware.usb.action.USB_DEVICE_DETACHED"

.field private static final WRITE_WAIT_MILLIS:I = 0x7d0

.field private static instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;


# instance fields
.field private baudRate:I

.field private broadcastReceiver:Landroid/content/BroadcastReceiver;

.field private connected:Z

.field private context:Landroid/content/Context;

.field private deviceId:I

.field private isMount:Z

.field private final listItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hoho/android/usbserial/util/DeviceItem;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

.field private mUsbDevice:Landroid/hardware/usb/UsbDevice;

.field private mainLooper:Landroid/os/Handler;

.field private portNum:I

.field private usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

.field private usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

.field private usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

.field private withIoManager:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->listItems:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->withIoManager:Z

    .line 61
    sget-object v0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Unknown:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    iput-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->isMount:Z

    .line 106
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    .line 107
    new-instance p1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;

    invoke-direct {p1, p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;-><init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)V

    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 140
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mainLooper:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$002(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->isMount:Z

    return p1
.end method

.method static synthetic access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->disconnect()V

    return-void
.end method

.method static synthetic access$302(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    return-object p1
.end method

.method private disconnect()V
    .locals 2

    const/4 v0, 0x0

    .line 390
    iput-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connected:Z

    .line 391
    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    if-eqz v1, :cond_0

    .line 392
    invoke-interface {v1, v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->isConnect(Z)V

    .line 394
    :cond_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 395
    invoke-virtual {v0, v1}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->setListener(Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;)V

    .line 396
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->stop()V

    .line 397
    iput-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    .line 400
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    if-eqz v0, :cond_2

    .line 401
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->close()V

    .line 402
    iput-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;
    .locals 2

    .line 144
    sget-object v0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    if-nez v0, :cond_1

    .line 145
    const-class v0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    monitor-enter v0

    .line 146
    :try_start_0
    sget-object v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    if-nez v1, :cond_0

    .line 147
    new-instance v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-direct {v1, p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    .line 149
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 152
    :cond_1
    :goto_0
    sget-object p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    return-object p0
.end method

.method private onConnectException()V
    .locals 1

    .line 310
    iget-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->isMount:Z

    if-eqz v0, :cond_0

    .line 311
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->scanUsbDevice()V

    :cond_0
    return-void
.end method

.method private scanUsbDevice()V
    .locals 5

    .line 289
    iget-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->isMount:Z

    if-eqz v0, :cond_0

    .line 290
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    .line 291
    new-instance v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;

    invoke-direct {v1, p0, v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;-><init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Ljava/util/concurrent/ScheduledExecutorService;)V

    const-wide/16 v2, 0x3e8

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_0
    return-void
.end method


# virtual methods
.method public connect()V
    .locals 7

    .line 321
    :try_start_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    const-string/jumbo v1, "usb"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    .line 322
    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/usb/UsbDevice;

    .line 323
    invoke-virtual {v4}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v5

    iget v6, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->deviceId:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-ne v5, v6, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_1
    const-string v1, "UsbAcmControlManager"

    if-nez v3, :cond_2

    .line 326
    :try_start_1
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onConnectException()V

    const-string v0, "connection failed: device not found"

    .line 327
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 330
    :cond_2
    invoke-static {}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->getDefaultProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    if-nez v4, :cond_3

    .line 332
    invoke-static {}, Lcom/hoho/android/usbserial/util/CustomProber;->getCustomProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    :cond_3
    if-nez v4, :cond_4

    .line 335
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onConnectException()V

    const-string v0, "connection failed: no driver for device"

    .line 336
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 339
    :cond_4
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget v5, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->portNum:I

    if-ge v3, v5, :cond_5

    .line 340
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onConnectException()V

    const-string v0, "connection failed: not enough ports at device"

    .line 341
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 344
    :cond_5
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v3

    iget v5, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->portNum:I

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    iput-object v3, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 347
    :try_start_2
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 349
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u6253\u5f00\u5f02\u5e38"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    const/4 v3, 0x0

    if-nez v2, :cond_6

    .line 352
    iget-object v5, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    sget-object v6, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Unknown:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    if-ne v5, v6, :cond_6

    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 353
    sget-object v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Requested:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    iput-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    .line 354
    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-string v5, "com.hoho.android.usbserial.GRANT_USB"

    invoke-direct {v2, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v3, v2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 355
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    return-void

    :cond_6
    if-nez v2, :cond_8

    .line 360
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "connection failed: permission denied"

    .line 361
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_7
    const-string v0, "connection failed: open failed"

    .line 363
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void

    .line 369
    :cond_8
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->open(Landroid/hardware/usb/UsbDeviceConnection;)V

    .line 370
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    iget v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->baudRate:I

    const/16 v2, 0x8

    const/4 v4, 0x1

    invoke-interface {v0, v1, v2, v4, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setParameters(IIII)V

    .line 371
    iget-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->withIoManager:Z

    if-eqz v0, :cond_9

    .line 372
    new-instance v0, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-direct {v0, v1, p0}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;-><init>(Lcom/hoho/android/usbserial/driver/UsbSerialPort;Lcom/hoho/android/usbserial/util/SerialInputOutputManager$Listener;)V

    iput-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    .line 373
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->setReadBufferSize(I)V

    .line 374
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbIoManager:Lcom/hoho/android/usbserial/util/SerialInputOutputManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager;->start()V

    .line 377
    :cond_9
    iput-boolean v4, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connected:Z

    .line 378
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    if-eqz v0, :cond_a

    .line 379
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    invoke-interface {v0, v4}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->isConnect(Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    .line 382
    :catch_1
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->disconnect()V

    :cond_a
    :goto_3
    return-void
.end method

.method public declared-synchronized getListener()Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;
    .locals 1

    monitor-enter p0

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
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

    .line 209
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    const-string/jumbo v1, "usb"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    .line 210
    invoke-static {}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->getDefaultProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v1

    .line 211
    invoke-static {}, Lcom/hoho/android/usbserial/util/CustomProber;->getCustomProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v2

    .line 212
    iget-object v3, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->listItems:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 213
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

    .line 214
    invoke-virtual {v1, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    if-nez v4, :cond_1

    .line 216
    invoke-virtual {v2, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->probeDevice(Landroid/hardware/usb/UsbDevice;)Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object v4

    :cond_1
    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 219
    :goto_1
    invoke-interface {v4}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 220
    iget-object v6, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->listItems:Ljava/util/ArrayList;

    new-instance v7, Lcom/hoho/android/usbserial/util/DeviceItem;

    invoke-direct {v7, v3, v5, v4}, Lcom/hoho/android/usbserial/util/DeviceItem;-><init>(Landroid/hardware/usb/UsbDevice;ILcom/hoho/android/usbserial/driver/UsbSerialDriver;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 222
    :cond_2
    iget-object v4, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->listItems:Ljava/util/ArrayList;

    new-instance v6, Lcom/hoho/android/usbserial/util/DeviceItem;

    const/4 v7, 0x0

    invoke-direct {v6, v3, v5, v7}, Lcom/hoho/android/usbserial/util/DeviceItem;-><init>(Landroid/hardware/usb/UsbDevice;ILcom/hoho/android/usbserial/driver/UsbSerialDriver;)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 225
    :cond_3
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->listItems:Ljava/util/ArrayList;

    return-object v0
.end method

.method public hasPermissionOfUsbDevice()Z
    .locals 4

    .line 230
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    const-string/jumbo v1, "usb"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    .line 232
    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/usb/UsbDevice;

    goto :goto_0

    .line 235
    :cond_0
    invoke-virtual {v0, v2}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public init()Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;
    .locals 1

    .line 156
    invoke-virtual {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onProfile()V

    .line 157
    invoke-virtual {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onResume()V

    .line 158
    sget-object v0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->instance:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    return-object v0
.end method

.method public isConnect()Z
    .locals 1

    .line 414
    iget-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connected:Z

    return v0
.end method

.method public onNewData([B)V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mainLooper:Landroid/os/Handler;

    new-instance v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;

    invoke-direct {v1, p0, p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;-><init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 199
    iget-boolean v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connected:Z

    if-eqz v0, :cond_0

    .line 200
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->disconnect()V

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onProfile()V
    .locals 3

    .line 165
    invoke-virtual {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->getUsbDeviceList()Ljava/util/List;

    move-result-object v0

    .line 166
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 167
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->scanUsbDevice()V

    return-void

    .line 170
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 171
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hoho/android/usbserial/util/DeviceItem;

    .line 172
    iget-object v1, v0, Lcom/hoho/android/usbserial/util/DeviceItem;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v1

    iget v0, v0, Lcom/hoho/android/usbserial/util/DeviceItem;->port:I

    const v2, 0x1b904

    invoke-virtual {p0, v1, v0, v2}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->setUsbAcmProfile(III)V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 180
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hoho.android.usbserial.GRANT_USB"

    .line 181
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    .line 182
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    .line 183
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 186
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    sget-object v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Unknown:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbPermission:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    sget-object v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Granted:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    if-ne v0, v1, :cond_1

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mainLooper:Landroid/os/Handler;

    new-instance v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$2;

    invoke-direct {v1, p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$2;-><init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onRunError(Ljava/lang/Exception;)V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    if-eqz v0, :cond_0

    .line 273
    invoke-interface {v0, p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->onRunError(Ljava/lang/Exception;)V

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mainLooper:Landroid/os/Handler;

    new-instance v1, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$4;

    invoke-direct {v1, p0, p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$4;-><init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public read()V
    .locals 3

    const/16 v0, 0x2000

    :try_start_0
    new-array v0, v0, [B

    .line 453
    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/16 v2, 0x7d0

    invoke-interface {v1, v0, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->read([BI)I

    move-result v1

    .line 454
    iget-object v2, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->onNewData([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 456
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UsbAcmControlManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    invoke-direct {p0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->disconnect()V

    :goto_0
    return-void
.end method

.method public send(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    const-string v0, " "

    .line 423
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 425
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 426
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 428
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hoho/android/usbserial/util/DataUtils;->HexToByteArr(Ljava/lang/String;)[B

    move-result-object p1

    .line 429
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/16 v1, 0x7d0

    invoke-interface {v0, p1, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 431
    invoke-virtual {p0, p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onRunError(Ljava/lang/Exception;)V

    :goto_1
    return-void
.end method

.method public send([B)V
    .locals 2

    .line 441
    :try_start_0
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->usbSerialPort:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/16 v1, 0x7d0

    invoke-interface {v0, p1, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 443
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setListener(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->mListener:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    return-void
.end method

.method public setUsbAcmProfile(III)V
    .locals 2

    .line 248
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

    const-string v1, "UsbAcmControlManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iput p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->deviceId:I

    .line 250
    iput p2, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->portNum:I

    .line 251
    iput p3, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->baudRate:I

    return-void
.end method
