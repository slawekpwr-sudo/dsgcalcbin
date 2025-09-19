.class Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;
.super Ljava/lang/Object;
.source "DeviceListActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    const v0, 0x7f100427

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 6

    .line 136
    new-instance p1, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v3, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceID:Ljava/lang/String;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v1, 0x1

    const-string v2, "123456"

    const-string v5, "1"

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 138
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/BindDevAdapter;->setData(Ljava/util/List;)V

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/BindDevAdapter;->notifyDataSetChanged()V

    .line 141
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    const v0, 0x7f100428

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;Ljava/lang/String;)V

    return-void
.end method
