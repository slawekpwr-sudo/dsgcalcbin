.class public Lcom/hoho/android/usbserial/util/CustomProber;
.super Ljava/lang/Object;
.source "CustomProber.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCustomProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;
    .locals 4

    .line 11
    new-instance v0, Lcom/hoho/android/usbserial/driver/ProbeTable;

    invoke-direct {v0}, Lcom/hoho/android/usbserial/driver/ProbeTable;-><init>()V

    .line 12
    const-class v1, Lcom/hoho/android/usbserial/driver/CdcAcmSerialDriver;

    const/16 v2, 0x1d6b

    const/16 v3, 0x104

    invoke-virtual {v0, v2, v3, v1}, Lcom/hoho/android/usbserial/driver/ProbeTable;->addProduct(IILjava/lang/Class;)Lcom/hoho/android/usbserial/driver/ProbeTable;

    .line 13
    new-instance v1, Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    invoke-direct {v1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;-><init>(Lcom/hoho/android/usbserial/driver/ProbeTable;)V

    return-object v1
.end method
