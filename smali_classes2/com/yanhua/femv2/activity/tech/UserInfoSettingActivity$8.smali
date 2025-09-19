.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 438
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 439
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v0, 0x7f10058b

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 7

    .line 421
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 422
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->setAvatar(Ljava/lang/String;)V

    .line 423
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->setAvatar(Ljava/lang/String;)V

    .line 424
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p1

    .line 425
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v0, 0x7f0e0054

    .line 426
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v0, 0x7f0e0047

    .line 427
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 428
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 430
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    .line 431
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v4

    const-string v3, "3"

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 430
    invoke-virtual/range {v1 .. v6}, Lcom/yanhua/rong_yun_server/RongYunServer;->updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method
