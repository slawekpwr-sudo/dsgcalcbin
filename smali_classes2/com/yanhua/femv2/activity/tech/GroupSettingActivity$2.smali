.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->onExitGroup(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->val$dlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 139
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->val$dlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->dismiss()V

    if-nez p4, :cond_1

    .line 141
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 146
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    new-instance p3, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    invoke-direct {p3, p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
