.class Lcom/yanhua/ble/Ble$2;
.super Landroid/bluetooth/le/ScanCallback;
.source "Ble.java"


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

    .line 342
    iput-object p1, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatchScanResults(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanResult;",
            ">;)V"
        }
    .end annotation

    .line 353
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onBatchScanResults(Ljava/util/List;)V

    return-void
.end method

.method public onScanFailed(I)V
    .locals 1

    .line 358
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onScanFailed(I)V

    .line 359
    iget-object p1, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz p1, :cond_0

    .line 360
    iget-object p1, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    iget-object p1, p1, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    const/4 v0, -0x3

    invoke-interface {p1, v0}, Lcom/yanhua/ble/BleCallback;->bleStatusChange(I)V

    :cond_0
    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 2

    const-string v0, "Ble"

    const-string v1, "onScanResult--new ble found"

    .line 345
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-super {p0, p1, p2}, Landroid/bluetooth/le/ScanCallback;->onScanResult(ILandroid/bluetooth/le/ScanResult;)V

    .line 347
    iget-object v0, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    instance-of v0, v0, Lcom/yanhua/ble/BleScanCallback;

    if-eqz v0, :cond_0

    .line 348
    iget-object v0, p0, Lcom/yanhua/ble/Ble$2;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mCallback:Lcom/yanhua/ble/BleCallback;

    check-cast v0, Lcom/yanhua/ble/BleScanCallback;

    invoke-interface {v0, p1, p2}, Lcom/yanhua/ble/BleScanCallback;->bleScanResult(ILandroid/bluetooth/le/ScanResult;)V

    :cond_0
    return-void
.end method
