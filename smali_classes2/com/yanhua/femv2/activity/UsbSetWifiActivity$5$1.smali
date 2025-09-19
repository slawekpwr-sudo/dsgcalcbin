.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;)V
    .locals 0

    .line 386
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 389
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 390
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$902(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 391
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->val$type:I

    const/4 v0, -0x1

    if-eq v0, p1, :cond_0

    .line 393
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v1, 0x7f10044a

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$1000(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    .line 395
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$302(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z

    .line 396
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->dismissProcessState()V

    :cond_0
    return-void
.end method
