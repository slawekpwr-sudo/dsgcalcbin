.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "RegisterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 145
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "udp_dev_bind_event"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 146
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const-string p2, "udp_dev_bind_state_key"

    .line 149
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    :cond_0
    if-eqz p2, :cond_1

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 153
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 154
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cDeviveTv:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 158
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cDeviveTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v0, 0x7f100570

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method
