.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->parseData([B)V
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

    .line 556
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 560
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->profileWifiSuccess()V

    .line 561
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->dismissProcessState()V

    .line 562
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 563
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method
