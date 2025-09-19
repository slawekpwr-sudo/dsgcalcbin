.class Lcom/yanhua/femv2/activity/AdvertisementActivity$1;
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

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$1;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 92
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$1;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$002(Lcom/yanhua/femv2/activity/AdvertisementActivity;I)I

    .line 93
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$1;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
