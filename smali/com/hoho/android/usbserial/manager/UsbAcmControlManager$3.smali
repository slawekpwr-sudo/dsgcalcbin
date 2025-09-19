.class Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;
.super Ljava/lang/Object;
.source "UsbAcmControlManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onNewData([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;[B)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    iput-object p2, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$3;->val$data:[B

    invoke-interface {v0, v1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->onNewData([B)V

    :cond_0
    return-void
.end method
