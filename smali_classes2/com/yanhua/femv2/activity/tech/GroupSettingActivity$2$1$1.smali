.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;Z)V
    .locals 1

    .line 166
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    const v0, 0x7f10029f

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 166
    :goto_0
    invoke-static {p2, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;Z)V
    .locals 0

    .line 154
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    new-instance p2, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;)V

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
