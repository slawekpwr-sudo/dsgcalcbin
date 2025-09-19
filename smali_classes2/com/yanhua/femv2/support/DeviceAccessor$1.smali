.class Lcom/yanhua/femv2/support/DeviceAccessor$1;
.super Landroid/content/BroadcastReceiver;
.source "DeviceAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/DeviceAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 30
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 31
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string v0, "udp_dev_get_code_event"

    .line 34
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    const-string p2, "udp_dev_get_code_key"

    .line 36
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_1

    .line 37
    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$000()[B

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$000()[B

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    .line 39
    :cond_1
    invoke-static {p1}, Lcom/yanhua/femv2/support/DeviceAccessor;->access$002([B)[B

    :cond_2
    return-void
.end method
