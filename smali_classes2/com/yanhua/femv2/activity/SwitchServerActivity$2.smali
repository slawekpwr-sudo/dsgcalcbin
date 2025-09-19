.class Lcom/yanhua/femv2/activity/SwitchServerActivity$2;
.super Ljava/lang/Object;
.source "SwitchServerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SwitchServerActivity;->yanhuaSetting(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    if-nez p2, :cond_0

    .line 90
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 94
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 96
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/SwitchServerActivity;->inputDlg:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->getInputStr()Ljava/lang/String;

    move-result-object p1

    const-string p2, " "

    const-string v0, ""

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->access$000(Lcom/yanhua/femv2/activity/SwitchServerActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 97
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    invoke-virtual {p2}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const/4 p2, 0x0

    const-string v0, "switch_server"

    invoke-virtual {p1, v0, p2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 98
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->restartApp()V

    goto :goto_0

    .line 102
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->this$0:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    invoke-virtual {p2}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f10051f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/SwitchServerActivity$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/SwitchServerActivity$2;)V

    invoke-virtual {p1, p2, v0, v1}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V

    :goto_0
    return-void
.end method
