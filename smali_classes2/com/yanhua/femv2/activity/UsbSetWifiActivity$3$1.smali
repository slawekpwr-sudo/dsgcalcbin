.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 249
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v2, 0x7f10044a

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showProcessState(Ljava/lang/String;)V

    .line 250
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 251
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 252
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v2, 0x7f10008a

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showProcessState(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$500(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    .line 254
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method
