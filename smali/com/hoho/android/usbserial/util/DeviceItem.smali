.class public Lcom/hoho/android/usbserial/util/DeviceItem;
.super Ljava/lang/Object;
.source "DeviceItem.java"


# instance fields
.field public device:Landroid/hardware/usb/UsbDevice;

.field public driver:Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

.field public port:I


# direct methods
.method public constructor <init>(Landroid/hardware/usb/UsbDevice;ILcom/hoho/android/usbserial/driver/UsbSerialDriver;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/hoho/android/usbserial/util/DeviceItem;->device:Landroid/hardware/usb/UsbDevice;

    .line 18
    iput p2, p0, Lcom/hoho/android/usbserial/util/DeviceItem;->port:I

    .line 19
    iput-object p3, p0, Lcom/hoho/android/usbserial/util/DeviceItem;->driver:Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    return-void
.end method
