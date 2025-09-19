.class Lcom/yanhua/femv2/device/business/Flow$1;
.super Landroid/content/BroadcastReceiver;
.source "Flow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/Flow;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/Flow;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Flow$1;->this$0:Lcom/yanhua/femv2/device/business/Flow;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 58
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "udp_dev_unnormal_reset_event"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 59
    invoke-static {}, Lcom/yanhua/femv2/device/business/Flow;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RESTART_ACTION:\u8bbe\u5907\u5df2\u91cd\u8d77"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 61
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/Flow$1;->this$0:Lcom/yanhua/femv2/device/business/Flow;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Flow;->deviceRestart()V

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "udp_dev_bind_event"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 64
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p2, "udp_dev_bind_state_key"

    .line 65
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 66
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBusinessTag()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 67
    invoke-static {}, Lcom/yanhua/femv2/device/business/Flow;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BIND_ACTION:\u8bbe\u5907\u5df2\u5931\u8054"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/Flow$1;->this$0:Lcom/yanhua/femv2/device/business/Flow;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Flow;->deviceLost()V

    :cond_1
    :goto_0
    return-void
.end method
