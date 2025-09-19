.class Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$2;
.super Ljava/lang/Object;
.source "UsbAcmControlManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;


# direct methods
.method constructor <init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$2;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$2;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connect()V

    return-void
.end method
