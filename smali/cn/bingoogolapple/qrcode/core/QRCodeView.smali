.class public abstract Lcn/bingoogolapple/qrcode/core/QRCodeView;
.super Landroid/widget/RelativeLayout;
.source "QRCodeView.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;
.implements Lcn/bingoogolapple/qrcode/core/ProcessDataTask$Delegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;
    }
.end annotation


# instance fields
.field protected mCamera:Landroid/hardware/Camera;

.field protected mDelegate:Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;

.field protected mHandler:Landroid/os/Handler;

.field private mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

.field protected mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

.field protected mProcessDataTask:Lcn/bingoogolapple/qrcode/core/ProcessDataTask;

.field protected mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

.field protected mSpotAble:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 17
    iput-boolean p3, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 269
    new-instance p3, Lcn/bingoogolapple/qrcode/core/QRCodeView$2;

    invoke-direct {p3, p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView$2;-><init>(Lcn/bingoogolapple/qrcode/core/QRCodeView;)V

    iput-object p3, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    .line 26
    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    iput-object p3, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    .line 27
    invoke-direct {p0, p1, p2}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 31
    new-instance v0, Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/bingoogolapple/qrcode/core/CameraPreview;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    .line 33
    new-instance v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    .line 34
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {v0, p1, p2}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->initCustomAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    sget v1, Lcn/bingoogolapple/qrcode/core/R$id;->bgaqrcode_camera_preview:I

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->setId(I)V

    .line 36
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {p0, v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->addView(Landroid/view/View;)V

    .line 37
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    iget-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {p1}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->getId()I

    move-result p1

    const/4 p2, 0x6

    invoke-virtual {v0, p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 39
    iget-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {p1}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->getId()I

    move-result p1

    const/16 p2, 0x8

    invoke-virtual {v0, p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 40
    iget-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {p0, p1, v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private startCameraById(I)V
    .locals 1

    .line 102
    :try_start_0
    invoke-static {p1}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    .line 103
    iget-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->setCamera(Landroid/hardware/Camera;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 105
    iget-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mDelegate:Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;

    if-eqz p1, :cond_0

    .line 106
    invoke-interface {p1}, Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;->onScanQRCodeOpenCameraError()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method protected cancelProcessDataTask()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mProcessDataTask:Lcn/bingoogolapple/qrcode/core/ProcessDataTask;

    if-eqz v0, :cond_0

    .line 212
    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/ProcessDataTask;->cancelTask()V

    const/4 v0, 0x0

    .line 213
    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mProcessDataTask:Lcn/bingoogolapple/qrcode/core/ProcessDataTask;

    :cond_0
    return-void
.end method

.method public changeToScanBarcodeStyle()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    :cond_0
    return-void
.end method

.method public changeToScanQRCodeStyle()V
    .locals 2

    .line 230
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    :cond_0
    return-void
.end method

.method public closeFlashlight()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->closeFlashlight()V

    return-void
.end method

.method public getIsScanBarcodeStyle()Z
    .locals 1

    .line 241
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    return v0
.end method

.method public getScanBoxView()Lcn/bingoogolapple/qrcode/core/ScanBoxView;
    .locals 1

    .line 53
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    return-object v0
.end method

.method public hiddenScanRect()V
    .locals 2

    .line 69
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 70
    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 201
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->stopCamera()V

    const/4 v0, 0x0

    .line 202
    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    .line 203
    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mDelegate:Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;

    .line 204
    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    return-void
.end method

.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 7

    .line 246
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mSpotAble:Z

    if-eqz v0, :cond_0

    .line 247
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->cancelProcessDataTask()V

    .line 248
    new-instance v0, Lcn/bingoogolapple/qrcode/core/QRCodeView$1;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcn/bingoogolapple/qrcode/core/QRCodeView$1;-><init>(Lcn/bingoogolapple/qrcode/core/QRCodeView;Landroid/hardware/Camera;[BLcn/bingoogolapple/qrcode/core/ProcessDataTask$Delegate;Landroid/hardware/Camera;)V

    .line 265
    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView$1;->perform()Lcn/bingoogolapple/qrcode/core/ProcessDataTask;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mProcessDataTask:Lcn/bingoogolapple/qrcode/core/ProcessDataTask;

    :cond_0
    return-void
.end method

.method public openFlashlight()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->openFlashlight()V

    return-void
.end method

.method public setDelegate(Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mDelegate:Lcn/bingoogolapple/qrcode/core/QRCodeView$Delegate;

    return-void
.end method

.method public showScanRect()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mScanBoxView:Lcn/bingoogolapple/qrcode/core/ScanBoxView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 61
    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public startCamera()V
    .locals 1

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->startCamera(I)V

    return-void
.end method

.method public startCamera(I)V
    .locals 3

    .line 87
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    return-void

    .line 90
    :cond_0
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v1, 0x0

    .line 91
    :goto_0
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 92
    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 93
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v2, p1, :cond_1

    .line 94
    invoke-direct {p0, v1}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->startCameraById(I)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public startSpot()V
    .locals 1

    const/16 v0, 0x5dc

    .line 131
    invoke-virtual {p0, v0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->startSpotDelay(I)V

    return-void
.end method

.method public startSpotAndShowRect()V
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->startSpot()V

    .line 180
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->showScanRect()V

    return-void
.end method

.method public startSpotDelay(I)V
    .locals 4

    const/4 v0, 0x1

    .line 140
    iput-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 142
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->startCamera()V

    .line 144
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 145
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public stopCamera()V
    .locals 2

    .line 116
    :try_start_0
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->stopSpotAndHiddenRect()V

    .line 117
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->stopCameraPreview()V

    .line 119
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mPreview:Lcn/bingoogolapple/qrcode/core/CameraPreview;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/qrcode/core/CameraPreview;->setCamera(Landroid/hardware/Camera;)V

    .line 120
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V

    .line 121
    iput-object v1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public stopSpot()V
    .locals 2

    .line 152
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->cancelProcessDataTask()V

    const/4 v0, 0x0

    .line 154
    iput-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 156
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 158
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setOneShotPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 162
    :cond_0
    :goto_0
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 163
    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public stopSpotAndHiddenRect()V
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->stopSpot()V

    .line 172
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/QRCodeView;->hiddenScanRect()V

    return-void
.end method
