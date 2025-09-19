.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runProgressBar()V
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

    .line 280
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 284
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$600(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$700(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_1

    .line 285
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$708(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I

    .line 286
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$700(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I

    move-result v0

    if-lt v0, v1, :cond_0

    .line 287
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$800(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$800(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$2;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x258

    .line 313
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 316
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 317
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$702(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;I)I

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$700(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    return-void
.end method
