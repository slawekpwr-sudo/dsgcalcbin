.class Lcom/yanhua/ble/Ble$1;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "Ble.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/ble/Ble;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/ble/Ble;


# direct methods
.method constructor <init>(Lcom/yanhua/ble/Ble;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 1

    .line 205
    sget-object p1, Lcom/yanhua/ble/Ble;->TAG:Ljava/lang/String;

    const-string v0, "onCharacteristicChanged"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {v0}, Lcom/yanhua/ble/Ble;->access$600(Lcom/yanhua/ble/Ble;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 207
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    instance-of p1, p1, Lcom/yanhua/ble/BleTransCallback;

    if-eqz p1, :cond_0

    .line 208
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    check-cast p1, Lcom/yanhua/ble/BleTransCallback;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleTransCallback;->bleRecvData([B)V

    :cond_0
    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    .line 187
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onCharacteristicRead  characteristic "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Ble"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    const-string p1, "Ble"

    const-string p3, "onCharacteristicWrite"

    .line 193
    invoke-static {p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p2}, Lcom/yanhua/ble/Ble;->access$500(Lcom/yanhua/ble/Ble;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 195
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p1}, Lcom/yanhua/ble/Ble;->access$100(Lcom/yanhua/ble/Ble;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 196
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    const/4 p3, 0x1

    invoke-static {p2, p3}, Lcom/yanhua/ble/Ble;->access$202(Lcom/yanhua/ble/Ble;Z)Z

    .line 197
    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p2}, Lcom/yanhua/ble/Ble;->access$100(Lcom/yanhua/ble/Ble;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 198
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_0
    :goto_0
    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onConnectionStateChange, status:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", newState:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Ble"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p1, p3}, Lcom/yanhua/ble/Ble;->access$002(Lcom/yanhua/ble/Ble;I)I

    if-nez p3, :cond_1

    .line 144
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    .line 145
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 p2, 0x4

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    .line 146
    :cond_0
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 148
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p1}, Lcom/yanhua/ble/Ble;->access$100(Lcom/yanhua/ble/Ble;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    :try_start_1
    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    const/4 p3, 0x1

    invoke-static {p2, p3}, Lcom/yanhua/ble/Ble;->access$202(Lcom/yanhua/ble/Ble;Z)Z

    .line 150
    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p2}, Lcom/yanhua/ble/Ble;->access$100(Lcom/yanhua/ble/Ble;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 151
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 153
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne p3, p1, :cond_3

    .line 159
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_2

    .line 160
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 p2, 0x3

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    .line 161
    :cond_2
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p1}, Lcom/yanhua/ble/Ble;->access$300(Lcom/yanhua/ble/Ble;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    goto :goto_0

    .line 164
    :cond_3
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_4

    .line 165
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/16 p2, -0x63

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 0

    .line 215
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onDescriptorWrite, status:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Ble"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServicesDiscovered  status "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ble"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    const-wide/16 v0, 0x7d0

    .line 174
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 176
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 178
    :goto_0
    iget-object p2, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    invoke-static {p2, p1}, Lcom/yanhua/ble/Ble;->access$400(Lcom/yanhua/ble/Ble;Landroid/bluetooth/BluetoothGatt;)Z

    .line 179
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    .line 180
    iget-object p1, p0, Lcom/yanhua/ble/Ble$1;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 p2, 0x5

    invoke-interface {p1, p2}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void
.end method
