.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refreshUI(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

.field final synthetic val$devInfoLs:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->val$devInfoLs:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->dismissProcessState()V

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->val$devInfoLs:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-boolean v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 181
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    .line 182
    new-instance v2, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v2, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    .line 183
    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 184
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const v1, 0x7f10006a

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->val$devInfoLs:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$602(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)Ljava/util/List;

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->val$devInfoLs:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->setDevAuthInfoLs(Ljava/util/List;)V

    .line 188
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 190
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {v0, v2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    .line 191
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 192
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const v2, 0x7f10020e

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    :goto_0
    return-void
.end method
