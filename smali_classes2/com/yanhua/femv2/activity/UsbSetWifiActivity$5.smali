.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showTipDialog(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

.field final synthetic val$tip:Ljava/lang/String;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->val$tip:Ljava/lang/String;

    iput p3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 376
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 378
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$902(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 380
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    const v4, 0x7f1100cc

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$902(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 381
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 382
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 383
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 384
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f100539

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0900aa

    .line 385
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 386
    new-instance v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5$1;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 401
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 402
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070496

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 403
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 404
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 405
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 406
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 408
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
