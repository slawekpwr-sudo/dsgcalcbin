.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

.field final synthetic val$inputText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;Ljava/lang/String;)V
    .locals 0

    .line 710
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->this$1:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->val$inputText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 713
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->this$1:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->val$inputText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->this$1:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->val$inputText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->setRealName(Ljava/lang/String;)V

    .line 715
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->this$1:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;->val$inputText:Ljava/lang/String;

    const-string v3, "real_name"

    invoke-virtual {v0, v1, v3, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I

    return-void
.end method
