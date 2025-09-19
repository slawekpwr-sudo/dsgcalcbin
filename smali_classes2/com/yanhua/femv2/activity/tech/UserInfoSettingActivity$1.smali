.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 204
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 205
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v1, 0x7f100113

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 206
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v0, 0x7f0900fa

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 188
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 189
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v1, 0x7f100114

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;I)V

    .line 190
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J

    .line 191
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "del_user_flag_key"

    const/4 v1, 0x1

    .line 192
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 193
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setResult(ILandroid/content/Intent;)V

    const-wide/16 v0, 0x3e8

    .line 195
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 197
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 199
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->finish()V

    return-void
.end method
