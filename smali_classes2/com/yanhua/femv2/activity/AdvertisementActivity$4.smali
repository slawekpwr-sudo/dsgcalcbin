.class Lcom/yanhua/femv2/activity/AdvertisementActivity$4;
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

    .line 208
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$500(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_0

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$200(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$300(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$208(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    .line 213
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$300(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$200(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    const-string v0, "yhdelay"

    .line 214
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$100(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 216
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$800(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$700(Lcom/yanhua/femv2/activity/AdvertisementActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AdvertisementActivity$4;->this$0:Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/AdvertisementActivity;->access$200(Lcom/yanhua/femv2/activity/AdvertisementActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
