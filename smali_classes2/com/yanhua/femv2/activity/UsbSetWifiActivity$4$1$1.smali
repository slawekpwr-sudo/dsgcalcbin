.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 293
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$402(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z

    .line 294
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->dismissProcessState()V

    .line 295
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->closeWifi()V

    .line 296
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 297
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 299
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v3, 0x7f1005a7

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V

    return-void
.end method
