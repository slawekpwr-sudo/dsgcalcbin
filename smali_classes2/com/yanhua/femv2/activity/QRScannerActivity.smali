.class public Lcom/yanhua/femv2/activity/QRScannerActivity;
.super Landroid/app/Activity;
.source "QRScannerActivity.java"

# interfaces
.implements Lcom/journeyapps/barcodescanner/DecoratedBarcodeView$TorchListener;


# instance fields
.field private barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

.field private capture:Lcom/journeyapps/barcodescanner/CaptureManager;

.field private switchFlashlightButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private hasFlash()Z
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.camera.flash"

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c002d

    .line 21
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->setContentView(I)V

    const v0, 0x7f09052a

    .line 23
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    .line 24
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    invoke-virtual {v0, p0}, Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;->setTorchListener(Lcom/journeyapps/barcodescanner/DecoratedBarcodeView$TorchListener;)V

    const v0, 0x7f090475

    .line 26
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->switchFlashlightButton:Landroid/widget/Button;

    .line 30
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->hasFlash()Z

    move-result v0

    if-nez v0, :cond_0

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->switchFlashlightButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 34
    :cond_0
    new-instance v0, Lcom/journeyapps/barcodescanner/CaptureManager;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    invoke-direct {v0, p0, v1}, Lcom/journeyapps/barcodescanner/CaptureManager;-><init>(Landroid/app/Activity;Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/QRScannerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/journeyapps/barcodescanner/CaptureManager;->initializeFromIntent(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 36
    iget-object p1, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {p1}, Lcom/journeyapps/barcodescanner/CaptureManager;->decode()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 53
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {v0}, Lcom/journeyapps/barcodescanner/CaptureManager;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    invoke-virtual {v0, p1, p2}, Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 47
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 48
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {v0}, Lcom/journeyapps/barcodescanner/CaptureManager;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 41
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {v0}, Lcom/journeyapps/barcodescanner/CaptureManager;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->capture:Lcom/journeyapps/barcodescanner/CaptureManager;

    invoke-virtual {v0, p1}, Lcom/journeyapps/barcodescanner/CaptureManager;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onTorchOff()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->switchFlashlightButton:Landroid/widget/Button;

    const-string v1, "turn_on_flashlight"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onTorchOn()V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->switchFlashlightButton:Landroid/widget/Button;

    const-string v1, "turn_off_flashlight"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public switchFlashlight(Landroid/view/View;)V
    .locals 1

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->switchFlashlightButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string v0, "turn_on_flashlight"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    invoke-virtual {p1}, Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;->setTorchOn()V

    goto :goto_0

    .line 71
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/QRScannerActivity;->barcodeScannerView:Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;

    invoke-virtual {p1}, Lcom/journeyapps/barcodescanner/DecoratedBarcodeView;->setTorchOff()V

    :goto_0
    return-void
.end method
