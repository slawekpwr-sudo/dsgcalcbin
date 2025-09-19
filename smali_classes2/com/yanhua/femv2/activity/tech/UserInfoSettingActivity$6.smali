.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateSex(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$newSex:I

.field final synthetic val$sexStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;I)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->val$sexStr:Ljava/lang/String;

    iput p3, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->val$newSex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 379
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexTV:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->val$sexStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 380
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    iget v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->val$newSex:I

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->setSex(I)V

    .line 381
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;->val$newSex:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "sex"

    invoke-virtual {v0, v1, v3, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I

    return-void
.end method
