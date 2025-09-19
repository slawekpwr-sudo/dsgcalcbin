.class Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;
.super Ljava/lang/Object;
.source "DeviceListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

.field final synthetic val$infos:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;Ljava/util/List;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->val$infos:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->val$infos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;

    .line 107
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 108
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->bindWithUserTv:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/BindDevAdapter;->notifyDataSetChanged()V

    return-void
.end method
