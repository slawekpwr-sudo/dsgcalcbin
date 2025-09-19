.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthFiles(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$600(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-boolean v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    .line 227
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v1, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 228
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const v2, 0x7f10006a

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->dismissProcessState()V

    .line 233
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$600(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->setDevAuthInfoLs(Ljava/util/List;)V

    .line 234
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->notifyDataSetChanged()V

    return-void
.end method
