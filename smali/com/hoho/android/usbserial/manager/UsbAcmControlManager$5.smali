.class Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;
.super Ljava/lang/Object;
.source "UsbAcmControlManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->scanUsbDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

.field final synthetic val$executors:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    iput-object p2, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->val$executors:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->getUsbDeviceList()Ljava/util/List;

    move-result-object v0

    .line 295
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->val$executors:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 297
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onProfile()V

    .line 298
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$5;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connect()V

    :cond_0
    return-void
.end method
