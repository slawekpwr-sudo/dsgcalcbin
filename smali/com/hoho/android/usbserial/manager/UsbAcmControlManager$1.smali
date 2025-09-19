.class Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;
.super Landroid/content/BroadcastReceiver;
.source "UsbAcmControlManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;-><init>(Landroid/content/Context;)V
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

    .line 107
    iput-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 111
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 112
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1, v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$002(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Z)Z

    .line 113
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->isMount(Z)V

    .line 116
    :cond_0
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$200(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)V

    .line 119
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 120
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$002(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Z)Z

    .line 122
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->hasPermissionOfUsbDevice()Z

    move-result p1

    if-nez p1, :cond_2

    .line 123
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    sget-object v2, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Unknown:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    invoke-static {p1, v2}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$302(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    .line 126
    :cond_2
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 127
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-static {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$100(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$Listener;->isMount(Z)V

    .line 129
    :cond_3
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->onProfile()V

    .line 130
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connect()V

    .line 132
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.hoho.android.usbserial.GRANT_USB"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 133
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    const-string v1, "permission"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 134
    sget-object p2, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Granted:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    goto :goto_0

    :cond_5
    sget-object p2, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;->Denied:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    .line 133
    :goto_0
    invoke-static {p1, p2}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->access$302(Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;)Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$UsbPermission;

    .line 135
    iget-object p1, p0, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager$1;->this$0:Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;

    invoke-virtual {p1}, Lcom/hoho/android/usbserial/manager/UsbAcmControlManager;->connect()V

    :cond_6
    return-void
.end method
