.class Lcom/yanhua/femv2/activity/BindDevActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "BindDevActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/BindDevActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/BindDevActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BindDevActivity;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 92
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-boolean p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    if-nez p1, :cond_0

    return-void

    .line 95
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 96
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    const-string v0, "udp_dev_unbind_event"

    .line 100
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f10056c

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 101
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1, v2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$002(Lcom/yanhua/femv2/activity/BindDevActivity;Z)Z

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {p2, v1}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_2
    const-string v0, "udp_dev_bind_event"

    .line 106
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x4

    if-eqz p2, :cond_8

    .line 107
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz p1, :cond_7

    .line 109
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const-string v0, "udp_dev_bind_state_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$002(Lcom/yanhua/femv2/activity/BindDevActivity;Z)Z

    .line 110
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$000(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 111
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 113
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 115
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$100(Lcom/yanhua/femv2/activity/BindDevActivity;)Landroid/app/Dialog;

    move-result-object p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDeviceOk()Landroid/app/Dialog;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$102(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 117
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$100(Lcom/yanhua/femv2/activity/BindDevActivity;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    .line 120
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$300(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 121
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$400(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$402(Lcom/yanhua/femv2/activity/BindDevActivity;Z)Z

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const p2, 0x7f100074

    .line 125
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 124
    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-boolean p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    if-eqz p1, :cond_4

    .line 127
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$500(Lcom/yanhua/femv2/activity/BindDevActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/BindDevActivity$1;)V

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    return-void

    .line 143
    :cond_5
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$600(Lcom/yanhua/femv2/activity/BindDevActivity;)Lcom/yanhua/femv2/adapter/DeviceAdapter;

    move-result-object p2

    if-eqz p2, :cond_b

    .line 144
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$600(Lcom/yanhua/femv2/activity/BindDevActivity;)Lcom/yanhua/femv2/adapter/DeviceAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->removeDevice(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$700(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$600(Lcom/yanhua/femv2/activity/BindDevActivity;)Lcom/yanhua/femv2/adapter/DeviceAdapter;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$700(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->setData(Ljava/util/List;)V

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$600(Lcom/yanhua/femv2/activity/BindDevActivity;)Lcom/yanhua/femv2/adapter/DeviceAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 151
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {p2, v1}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 154
    :cond_7
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {p2, v1}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result p1

    if-nez p1, :cond_b

    .line 158
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$800(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 159
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$800(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$900(Lcom/yanhua/femv2/activity/BindDevActivity;Ljava/util/concurrent/ConcurrentMap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 161
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_8
    if-eqz p1, :cond_a

    const-string p2, "udp_dev_discover_key"

    .line 167
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 169
    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfos;

    .line 170
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfos;->getMaps()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    .line 171
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-boolean p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-nez p2, :cond_9

    .line 172
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 173
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$900(Lcom/yanhua/femv2/activity/BindDevActivity;Ljava/util/concurrent/ConcurrentMap;)V

    goto :goto_0

    .line 175
    :cond_9
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 179
    :cond_a
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$900(Lcom/yanhua/femv2/activity/BindDevActivity;Ljava/util/concurrent/ConcurrentMap;)V

    :cond_b
    :goto_0
    return-void
.end method
