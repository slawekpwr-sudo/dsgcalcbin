.class Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;
.super Ljava/lang/Object;
.source "DeviceListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getDeviceList()V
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

    .line 95
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->info:Lcom/yanhua/femv2/model/tech/LoginInfo;

    if-eqz v0, :cond_0

    :cond_0
    return-void
.end method
