.class Lcom/yanhua/femv2/activity/AdvertisementActivity$3;
.super Landroid/os/Handler;
.source "AdvertisementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/AdvertisementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/AdvertisementActivity;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$500(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_2

    .line 188
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$010(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    .line 189
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$000(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result p1

    .line 190
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$000(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$600(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-virtual {v2}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10004b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "s"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$000(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result p1

    const/4 v0, 0x0

    if-gtz p1, :cond_1

    .line 194
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    const-class v2, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 195
    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->startActivity(Landroid/content/Intent;)V

    .line 196
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 197
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$400(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 198
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$502(Lcom/yanhua/femv2/activity/AdvertisementActivity;Z)Z

    .line 199
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->finish()V

    goto :goto_0

    .line 200
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$000(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result p1

    if-lez p1, :cond_2

    .line 201
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$3;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    :goto_0
    return-void
.end method
