.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 227
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    const/4 v1, -0x2

    if-nez v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v2, 0x7f1005a6

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V

    goto/16 :goto_2

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 231
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 237
    :cond_1
    :try_start_0
    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isSpecialChar(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isSpecialChar(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 240
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$300(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 241
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v2, 0x7f10008d

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 242
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$300(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->profileWifi()V

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$402(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z

    .line 245
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$302(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 238
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v3, 0x7f100090

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 261
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    goto :goto_2

    .line 234
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v1, 0x7f1005c4

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showLongMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method
