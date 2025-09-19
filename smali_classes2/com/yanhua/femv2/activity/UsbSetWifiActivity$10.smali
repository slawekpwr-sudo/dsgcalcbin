.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->profileWifiSuccess()V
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

    .line 605
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 608
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 609
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 610
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$902(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 612
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 613
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const-class v2, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 614
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
