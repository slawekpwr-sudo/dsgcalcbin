.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$700(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
