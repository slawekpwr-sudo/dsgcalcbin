.class Lcom/yanhua/ble/Ble$3;
.super Ljava/lang/Object;
.source "Ble.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/ble/Ble;->getScanCallback()Ljava/lang/Object;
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

    .line 364
    iput-object p1, p0, Lcom/yanhua/ble/Ble$3;->this$0:Lcom/yanhua/ble/Ble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 2

    const-string v0, "Ble"

    const-string v1, "onLeScan--new ble found"

    .line 367
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object v0, p0, Lcom/yanhua/ble/Ble$3;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/ble/Ble$3;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    instance-of v0, v0, Lcom/yanhua/ble/BleScanCallback;

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lcom/yanhua/ble/Ble$3;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    check-cast v0, Lcom/yanhua/ble/BleScanCallback;

    invoke-interface {v0, p1, p2, p3}, Lcom/yanhua/ble/BleScanCallback;->bleScanResult(Landroid/bluetooth/BluetoothDevice;I[B)V

    :cond_0
    return-void
.end method
