.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->renovateUI(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

.field final synthetic val$data:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)V
    .locals 0

    .line 646
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 650
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->val$data:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 651
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_4

    .line 652
    aget-object v2, v0, v1

    const-string v3, "ssid"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 653
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 654
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v4, 0x6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1102(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 655
    :cond_0
    aget-object v2, v0, v1

    const-string v3, "psk"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 656
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 657
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v4, 0x5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1202(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 658
    :cond_1
    aget-object v2, v0, v1

    const-string v3, "key_mgmt"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 659
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 660
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/16 v4, 0x9

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1302(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 661
    :cond_2
    aget-object v2, v0, v1

    const-string v3, "wpa_state"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 662
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 663
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1402(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 666
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 667
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1100(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 668
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassword:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 669
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->encryptionTypeName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1300(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 671
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
