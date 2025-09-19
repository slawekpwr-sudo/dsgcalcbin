.class public interface abstract Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;
.super Ljava/lang/Object;
.source "UsbAcmControlManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract isConnect(Z)V
.end method

.method public abstract isMount(Z)V
.end method

.method public abstract onNewData([B)V
.end method

.method public abstract onRunError(Ljava/lang/Exception;)V
.end method
