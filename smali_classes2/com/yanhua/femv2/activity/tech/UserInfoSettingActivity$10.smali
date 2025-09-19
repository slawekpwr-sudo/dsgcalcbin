.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateDatabase(Lcom/yanhua/femv2/model/tech/DetailInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/DetailInfo;)V
    .locals 0

    .line 496
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 499
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    .line 500
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getRealName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v5}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getSex()I

    move-result v5

    iget-object v6, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getContact()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    .line 501
    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getEmail()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v8}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getCompany()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v9}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAddress()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;->val$info:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v10}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getZoneCode()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 499
    invoke-virtual/range {v0 .. v10}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J

    return-void
.end method
