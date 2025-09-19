.class Lcom/yanhua/femv2/activity/SwitchServerActivity$1;
.super Ljava/lang/Object;
.source "SwitchServerActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SwitchServerActivity;->aliyunSetting(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 60
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_0
    const/4 p1, 0x1

    if-nez p4, :cond_1

    .line 62
    iget-object p2, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 64
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p2

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p3

    invoke-virtual {p3}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p2

    const-string p3, "switch_server"

    invoke-virtual {p2, p3, p1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 65
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->restartApp()V

    goto :goto_0

    :cond_1
    if-ne p1, p4, :cond_2

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_2
    :goto_0
    return-void
.end method
