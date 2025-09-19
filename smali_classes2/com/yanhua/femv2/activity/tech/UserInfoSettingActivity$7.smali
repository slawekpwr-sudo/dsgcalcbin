.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$info:Lcom/yanhua/femv2/model/tech/CountryZoneInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/CountryZoneInfo;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;->val$info:Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 398
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;->val$info:Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    .line 399
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "zone"

    .line 398
    invoke-virtual {v0, v1, v3, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I

    .line 400
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$300(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;I)V

    return-void
.end method
