.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromLocal(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;->val$id:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->readDescInfo(Ljava/lang/String;)Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;

    move-result-object v0

    .line 127
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->getDeviceAuthInfoList()Ljava/util/List;

    move-result-object v0

    :goto_0
    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$400(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V

    return-void
.end method
