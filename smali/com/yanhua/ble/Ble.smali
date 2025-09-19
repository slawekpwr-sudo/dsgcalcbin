.class public Lcom/yanhua/ble/Ble;
.super Landroid/app/Service;
.source "Ble.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/ble/Ble$LocalBinder;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;


# instance fields
.field private isCancelSend:Z

.field private isSendNotify:Z

.field private final mBinder:Landroid/os/IBinder;

.field private mBleDevice:Landroid/bluetooth/BluetoothDevice;

.field private mBleState:I

.field protected mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

.field protected mBluetoothManager:Landroid/bluetooth/BluetoothManager;

.field protected mCallback:Lcom/yanhua/ble/BleCallback;

.field protected mCanScan:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private mReadGattUUIDStr:Ljava/lang/String;

.field private mScanCallback:Ljava/lang/Object;

.field private mScanSettings:Ljava/lang/Object;

.field protected mScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mSendRunnable:Ljava/lang/Runnable;

.field protected mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mServiceUUIDStr:Ljava/lang/String;

.field private mThreadPool:Ljava/util/concurrent/ExecutorService;

.field private mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mWriteGattUUIDStr:Ljava/lang/String;

.field private final sendLock:Ljava/lang/Object;

.field private unHasPermList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/ble/Ble;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 50
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mCanScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->unHasPermList:Ljava/util/List;

    const/16 v0, -0x63

    .line 56
    iput v0, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->sendLock:Ljava/lang/Object;

    .line 65
    iput-boolean v1, p0, Lcom/yanhua/ble/Ble;->isSendNotify:Z

    .line 66
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 70
    iput-boolean v1, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    .line 137
    new-instance v0, Lcom/yanhua/ble/Ble$1;

    invoke-direct {v0, p0}, Lcom/yanhua/ble/Ble$1;-><init>(Lcom/yanhua/ble/Ble;)V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 284
    new-instance v0, Lcom/yanhua/ble/Ble$LocalBinder;

    invoke-direct {v0, p0}, Lcom/yanhua/ble/Ble$LocalBinder;-><init>(Lcom/yanhua/ble/Ble;)V

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mBinder:Landroid/os/IBinder;

    return-void
.end method

.method static synthetic access$002(Lcom/yanhua/ble/Ble;I)I
    .locals 0

    .line 45
    iput p1, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/ble/Ble;)Ljava/lang/Object;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/yanhua/ble/Ble;->sendLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/ble/Ble;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/yanhua/ble/Ble;->isSendNotify:Z

    return p1
.end method

.method static synthetic access$300(Lcom/yanhua/ble/Ble;)Landroid/bluetooth/BluetoothGatt;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/ble/Ble;Landroid/bluetooth/BluetoothGatt;)Z
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/yanhua/ble/Ble;->setCharacteristics(Landroid/bluetooth/BluetoothGatt;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/yanhua/ble/Ble;)Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/yanhua/ble/Ble;->mWriteGattUUIDStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/ble/Ble;)Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/yanhua/ble/Ble;->mReadGattUUIDStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lcom/yanhua/ble/Ble;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    return p1
.end method

.method static synthetic access$800(Lcom/yanhua/ble/Ble;[B)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/yanhua/ble/Ble;->sendDataRunnable([B)V

    return-void
.end method

.method private checkPermission()Z
    .locals 6

    .line 484
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_4

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    const-string v3, "android.permission.BLUETOOTH"

    const-string v4, "android.permission.BLUETOOTH_ADMIN"

    .line 485
    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    .line 491
    iget-object v2, p0, Lcom/yanhua/ble/Ble;->unHasPermList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 492
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_2

    .line 493
    aget-object v4, v0, v3

    .line 494
    invoke-virtual {p0, v4}, Lcom/yanhua/ble/Ble;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_1

    .line 497
    iget-object v5, p0, Lcom/yanhua/ble/Ble;->unHasPermList:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 500
    :cond_2
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->unHasPermList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_2
    return v1
.end method

.method private getScanCallback()Ljava/lang/Object;
    .locals 2

    .line 341
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 342
    new-instance v0, Lcom/yanhua/ble/Ble$2;

    invoke-direct {v0, p0}, Lcom/yanhua/ble/Ble$2;-><init>(Lcom/yanhua/ble/Ble;)V

    return-object v0

    .line 364
    :cond_0
    new-instance v0, Lcom/yanhua/ble/Ble$3;

    invoke-direct {v0, p0}, Lcom/yanhua/ble/Ble$3;-><init>(Lcom/yanhua/ble/Ble;)V

    return-object v0
.end method

.method private getScanSettings()Landroid/bluetooth/le/ScanSettings;
    .locals 2

    .line 336
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 337
    new-instance v0, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private initBle()Z
    .locals 2

    .line 476
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "bluetooth"

    .line 477
    invoke-virtual {p0, v0}, Lcom/yanhua/ble/Ble;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    .line 478
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    if-nez v0, :cond_0

    return v1

    .line 481
    :cond_0
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private declared-synchronized sendDataRunnable([B)V
    .locals 12

    monitor-enter p0

    const/16 v0, 0x14

    const/4 v1, 0x0

    if-eqz p1, :cond_8

    .line 73
    :try_start_0
    array-length v2, p1

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    goto/16 :goto_5

    :cond_0
    new-array v2, v0, [B

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 92
    :goto_0
    iget-boolean v6, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    const/4 v7, 0x2

    if-nez v6, :cond_3

    iget v6, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    if-ne v6, v7, :cond_3

    array-length v6, p1

    if-ge v4, v6, :cond_3

    if-eqz v5, :cond_3

    add-int/lit8 v6, v4, 0x14

    .line 93
    array-length v8, p1

    if-ge v6, v8, :cond_1

    .line 94
    invoke-static {p1, v4, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v6, v2

    goto :goto_1

    .line 97
    :cond_1
    array-length v6, p1

    sub-int/2addr v6, v4

    new-array v6, v6, [B

    .line 98
    array-length v8, p1

    sub-int/2addr v8, v4

    invoke-static {p1, v4, v6, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 101
    :goto_1
    array-length v8, v6

    add-int/2addr v4, v8

    .line 102
    iget-object v8, p0, Lcom/yanhua/ble/Ble;->sendLock:Ljava/lang/Object;

    monitor-enter v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 103
    :try_start_1
    iget-object v9, p0, Lcom/yanhua/ble/Ble;->mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v9, v6}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 104
    iget-object v6, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    iget-object v9, p0, Lcom/yanhua/ble/Ble;->mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v6, v9}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v6

    const-string v9, "Ble"

    .line 105
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "sendFlag:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iput-boolean v1, p0, Lcom/yanhua/ble/Ble;->isSendNotify:Z

    .line 108
    :goto_2
    iget v6, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    if-ne v6, v7, :cond_2

    iget-boolean v6, p0, Lcom/yanhua/ble/Ble;->isSendNotify:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v6, :cond_2

    .line 110
    :try_start_2
    iget-object v6, p0, Lcom/yanhua/ble/Ble;->sendLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_0
    move-exception v5

    .line 112
    :try_start_3
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    const/4 v5, 0x0

    .line 117
    :cond_2
    monitor-exit v8

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    :cond_3
    const-string p1, "Ble"

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "end send data, state:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    if-ne v2, v7, :cond_4

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", temFlag:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-boolean p1, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    if-eqz p1, :cond_5

    .line 121
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_7

    .line 122
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/16 v0, 0x64

    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    goto :goto_4

    .line 124
    :cond_5
    iget p1, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    if-ne p1, v7, :cond_6

    if-eqz v5, :cond_6

    .line 125
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_7

    .line 126
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    goto :goto_4

    .line 128
    :cond_6
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_7

    .line 129
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 v0, 0x7

    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    .line 133
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 134
    monitor-exit p0

    return-void

    .line 74
    :cond_8
    :goto_5
    :try_start_5
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_9

    .line 75
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    .line 76
    :cond_9
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 77
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private setCharacteristics(Landroid/bluetooth/BluetoothGatt;)Z
    .locals 3

    .line 224
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mServiceUUIDStr:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 226
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    const/16 v1, 0xa

    .line 227
    invoke-interface {p1, v1}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return v0

    .line 230
    :cond_1
    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mReadGattUUIDStr:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    if-nez v1, :cond_3

    .line 232
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_2

    const/16 v1, 0xb

    .line 233
    invoke-interface {p1, v1}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_2
    return v0

    :cond_3
    const/4 v2, 0x1

    .line 236
    invoke-virtual {p0, v1, v2}, Lcom/yanhua/ble/Ble;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result v1

    if-nez v1, :cond_5

    .line 238
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_4

    const/16 v1, 0xf

    .line 239
    invoke-interface {p1, v1}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_4
    return v0

    .line 243
    :cond_5
    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mWriteGattUUIDStr:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/ble/Ble;->mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 244
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez p1, :cond_7

    .line 245
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_6

    const/16 v1, 0xc

    .line 246
    invoke-interface {p1, v1}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_6
    return v0

    :cond_7
    return v2
.end method

.method private startLeScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;",
            "Landroid/bluetooth/le/ScanSettings;",
            "Landroid/bluetooth/le/ScanCallback;",
            ")V"
        }
    .end annotation

    .line 256
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->checkPermission()Z

    move-result p3

    if-nez p3, :cond_1

    .line 257
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    const/4 p2, -0x2

    .line 258
    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void

    .line 261
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->initBle()Z

    move-result p3

    if-nez p3, :cond_3

    .line 262
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_2

    const/4 p2, -0x1

    .line 263
    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_2
    return-void

    .line 266
    :cond_3
    iget-object p3, p0, Lcom/yanhua/ble/Ble;->mCanScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-eqz p3, :cond_7

    .line 267
    iget-object p3, p0, Lcom/yanhua/ble/Ble;->mScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p3

    if-nez p3, :cond_8

    .line 268
    iget-object p3, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 v0, 0x0

    if-eqz p3, :cond_4

    .line 269
    invoke-interface {p3, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    .line 270
    :cond_4
    iput v0, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    .line 271
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p3, v0, :cond_6

    .line 272
    iget-object p3, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p3}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object p3

    if-eqz p2, :cond_5

    goto :goto_0

    .line 273
    :cond_5
    iget-object p2, p0, Lcom/yanhua/ble/Ble;->mScanSettings:Ljava/lang/Object;

    check-cast p2, Landroid/bluetooth/le/ScanSettings;

    :goto_0
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mScanCallback:Ljava/lang/Object;

    check-cast v0, Landroid/bluetooth/le/ScanCallback;

    .line 272
    invoke-virtual {p3, p1, p2, v0}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_1

    .line 275
    :cond_6
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object p2, p0, Lcom/yanhua/ble/Ble;->mScanCallback:Ljava/lang/Object;

    check-cast p2, Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    :goto_1
    const-string p1, "Ble"

    const-string p2, "startScan"

    .line 276
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 280
    :cond_7
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_8

    .line 281
    iget p2, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_8
    :goto_2
    return-void
.end method


# virtual methods
.method public cancelSend()V
    .locals 1

    const/4 v0, 0x1

    .line 453
    iput-boolean v0, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    return-void
.end method

.method public connect(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    .line 395
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_1

    .line 396
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    const/4 v0, -0x2

    .line 397
    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void

    .line 400
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->initBle()Z

    move-result v0

    if-nez v0, :cond_3

    .line 401
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_2

    const/4 v0, -0x1

    .line 402
    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_2
    return-void

    .line 405
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/ble/Ble;->stopScan()V

    .line 406
    invoke-virtual {p0}, Lcom/yanhua/ble/Ble;->disconnect()V

    .line 407
    iput-object p1, p0, Lcom/yanhua/ble/Ble;->mBleDevice:Landroid/bluetooth/BluetoothDevice;

    .line 408
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCanScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 410
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x2

    if-lt p1, v1, :cond_4

    .line 411
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mBleDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-virtual {p1, p0, v0, v1, v2}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    goto :goto_0

    .line 414
    :cond_4
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mBleDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-virtual {p1, p0, v0, v1}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    .line 418
    :goto_0
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_5

    .line 419
    invoke-interface {p1, v2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_5
    return-void
.end method

.method public connect(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_3

    .line 377
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_1

    .line 378
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    const/4 p2, -0x2

    .line 379
    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void

    .line 382
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->initBle()Z

    move-result v0

    if-nez v0, :cond_3

    .line 383
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_2

    const/4 p2, -0x1

    .line 384
    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_2
    return-void

    .line 389
    :cond_3
    iput-object p2, p0, Lcom/yanhua/ble/Ble;->mServiceUUIDStr:Ljava/lang/String;

    .line 390
    iput-object p3, p0, Lcom/yanhua/ble/Ble;->mReadGattUUIDStr:Ljava/lang/String;

    .line 391
    iput-object p4, p0, Lcom/yanhua/ble/Ble;->mWriteGattUUIDStr:Ljava/lang/String;

    .line 392
    iget-object p2, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/ble/Ble;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public disconnect()V
    .locals 3

    .line 424
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    .line 425
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V

    :cond_0
    const/4 v0, 0x1

    .line 426
    iput-boolean v0, p0, Lcom/yanhua/ble/Ble;->isCancelSend:Z

    .line 427
    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 428
    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mCanScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public getUnHasPermList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 506
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->unHasPermList:Ljava/util/List;

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 287
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 297
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "Ble"

    const-string v1, "onCreate"

    .line 298
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->getScanCallback()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mScanCallback:Ljava/lang/Object;

    .line 300
    invoke-direct {p0}, Lcom/yanhua/ble/Ble;->getScanSettings()Landroid/bluetooth/le/ScanSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mScanSettings:Ljava/lang/Object;

    return-void
.end method

.method public sendData([B)V
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 433
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    .line 434
    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void

    .line 438
    :cond_1
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mWriteGatt:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_2

    .line 439
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/yanhua/ble/Ble$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/ble/Ble$4;-><init>(Lcom/yanhua/ble/Ble;[B)V

    iput-object v1, p0, Lcom/yanhua/ble/Ble;->mSendRunnable:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 448
    :cond_2
    iget-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_3

    const/16 v0, 0x1e

    .line 449
    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setCallback(Lcom/yanhua/ble/BleCallback;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    return-void
.end method

.method public setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    .locals 3

    .line 461
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_0

    goto :goto_1

    .line 464
    :cond_0
    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 465
    sget-object v0, Lcom/yanhua/ble/Ble;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCharacteristicNotification>>setFlag:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptors()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothGattDescriptor;

    .line 467
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 468
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 471
    sget-object v0, Lcom/yanhua/ble/Ble;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "writeDescriptor>>setFlag:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public setCharacteristics()Z
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-direct {p0, v0}, Lcom/yanhua/ble/Ble;->setCharacteristics(Landroid/bluetooth/BluetoothGatt;)Z

    move-result v0

    return v0
.end method

.method public setUUID()V
    .locals 0

    return-void
.end method

.method public startScan()V
    .locals 1

    const/4 v0, 0x0

    .line 306
    invoke-direct {p0, v0, v0, v0}, Lcom/yanhua/ble/Ble;->startLeScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void
.end method

.method public startScan(Landroid/bluetooth/le/ScanCallback;)V
    .locals 1

    const/4 v0, 0x0

    .line 309
    invoke-direct {p0, v0, v0, p1}, Lcom/yanhua/ble/Ble;->startLeScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void
.end method

.method public startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;",
            "Landroid/bluetooth/le/ScanSettings;",
            "Landroid/bluetooth/le/ScanCallback;",
            ")V"
        }
    .end annotation

    .line 313
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/ble/Ble;->startLeScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void
.end method

.method public stopScan()V
    .locals 3

    .line 316
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 317
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 318
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 319
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mScanCallback:Ljava/lang/Object;

    check-cast v1, Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_0

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Lcom/yanhua/ble/Ble;->mScanCallback:Ljava/lang/Object;

    check-cast v1, Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    .line 325
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 326
    invoke-interface {v0, v1}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_2
    const-string v0, "Ble"

    const-string v2, "stopScan"

    .line 327
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iput v1, p0, Lcom/yanhua/ble/Ble;->mBleState:I

    const/4 v0, 0x0

    .line 331
    iput-object v0, p0, Lcom/yanhua/ble/Ble;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    :cond_3
    return-void
.end method
