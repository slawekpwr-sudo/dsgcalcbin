.class Lcom/yanhua/femv2/activity/AdvertisementActivity$2;
.super Ljava/lang/Object;
.source "AdvertisementActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/AdvertisementActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$300(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$200(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    const-string v0, "link"

    .line 108
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 109
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$400(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 112
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    const-class v2, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "isfromadvertisementactivity"

    const-string v2, "1"

    .line 114
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "load_url_key"

    .line 115
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->startActivity(Landroid/content/Intent;)V

    .line 117
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$502(Lcom/yanhua/femv2/activity/AdvertisementActivity;Z)Z

    .line 118
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$2;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->finish()V

    :cond_0
    return-void
.end method
