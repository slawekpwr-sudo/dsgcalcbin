.class Lcom/yanhua/femv2/fragment/ToolFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "ToolFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/ToolFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ToolFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 112
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "udp_dev_bind_event"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v0, 0x7f100576

    const-string v1, ""

    if-eqz p1, :cond_4

    .line 113
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceive"

    invoke-static {p1, v3, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const-string p2, "udp_dev_bind_state_key"

    .line 118
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    const-string v2, "udp_dev_bind_signal_key"

    .line 119
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getByte(Ljava/lang/String;)B

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_3

    .line 123
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 124
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object v1, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    goto :goto_1

    .line 126
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 128
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 129
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object v1, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 134
    :cond_2
    :goto_1
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v1, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$100(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 136
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$100(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    :goto_2
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "end"

    invoke-static {p1, v3, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 139
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "udp_dev_unbind_event"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$1;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$100(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void
.end method
