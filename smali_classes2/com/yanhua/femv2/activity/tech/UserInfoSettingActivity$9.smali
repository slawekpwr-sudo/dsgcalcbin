.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->loadUserInfoFromServer(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$userId:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;I)V
    .locals 0

    .line 473
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->val$userId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 482
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$600(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Z)V

    .line 483
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    if-nez p1, :cond_0

    .line 484
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v0, 0x7f1001a1

    .line 485
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 484
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 487
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v0, 0x7f10053c

    .line 488
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 487
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 476
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->val$userId:I

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$400(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;ILorg/json/JSONObject;)V

    .line 477
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$500(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/DetailInfo;)V

    return-void
.end method
