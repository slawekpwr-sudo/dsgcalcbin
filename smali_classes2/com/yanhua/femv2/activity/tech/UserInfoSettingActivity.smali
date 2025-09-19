.class public Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;
.super Landroid/app/Activity;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final DEL_USER_FLAG_KEY:Ljava/lang/String; = "del_user_flag_key"

.field private static final RESET_AVATAR_REQ_CODE:I = 0x64

.field public static final UPDATE_TYPE_ACCOUNT:Ljava/lang/String; = "1"

.field public static final UPDATE_TYPE_ADDRESS:Ljava/lang/String; = "13"

.field public static final UPDATE_TYPE_AVATAR_NAME:Ljava/lang/String; = "3"

.field public static final UPDATE_TYPE_COMPANY:Ljava/lang/String; = "11"

.field public static final UPDATE_TYPE_EMAIL:Ljava/lang/String; = "10"

.field public static final UPDATE_TYPE_NICK_NAME:Ljava/lang/String; = "4"

.field public static final UPDATE_TYPE_PASSWORD:Ljava/lang/String; = "9"

.field public static final UPDATE_TYPE_REAL_NAME:Ljava/lang/String; = "12"

.field public static final UPDATE_TYPE_SERVICE_INTRODUC:Ljava/lang/String; = "7"

.field public static final UPDATE_TYPE_SERVICE_TIME:Ljava/lang/String; = "6"

.field public static final UPDATE_TYPE_SEX:Ljava/lang/String; = "2"

.field public static final UPDATE_TYPE_ZONE:Ljava/lang/String; = "14"

.field public static final USER_ID_KEY:Ljava/lang/String; = "user_id_key"


# instance fields
.field private actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

.field addressRL:Landroid/widget/RelativeLayout;

.field addressTv:Landroid/widget/TextView;

.field companyRL:Landroid/widget/RelativeLayout;

.field companyTv:Landroid/widget/TextView;

.field detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

.field editTextDialog:Landroid/app/Dialog;

.field isMyInfo:Z

.field mContext:Landroid/content/Context;

.field mDelBtn:Landroid/widget/TextView;

.field mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

.field mIconRL:Landroid/widget/RelativeLayout;

.field mNickDialog:Landroid/app/Dialog;

.field mNickEt:Landroid/widget/EditText;

.field mNickRL:Landroid/widget/RelativeLayout;

.field mNickTV:Landroid/widget/TextView;

.field mNumberTV:Landroid/widget/TextView;

.field mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field mSexDialog:Landroid/app/Dialog;

.field mSexRL:Landroid/widget/RelativeLayout;

.field mSexTV:Landroid/widget/TextView;

.field mTechSettingRl:Landroid/widget/RelativeLayout;

.field mailBoxRL:Landroid/widget/RelativeLayout;

.field mailTv:Landroid/widget/TextView;

.field private picPath:Ljava/lang/String;

.field realNameRL:Landroid/widget/RelativeLayout;

.field realNameTv:Landroid/widget/TextView;

.field zone_rl:Landroid/widget/RelativeLayout;

.field zone_tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->isMyInfo:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeProgressDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Lcom/yanhua/femv2/ui/ActionSheet;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->picPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->picPath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->loadUserInfoFromServer(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;ILorg/json/JSONObject;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->initViewData(ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/DetailInfo;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateDatabase(Lcom/yanhua/femv2/model/tech/DetailInfo;)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Z)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setEditable(Z)V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeEditTextDialog()V

    return-void
.end method

.method private closeDialog(Landroid/app/Dialog;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 598
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 599
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private closeEditTextDialog()V
    .locals 1

    .line 771
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 772
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 773
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeProgressDialog()V
    .locals 1

    .line 588
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 589
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    const/4 v0, 0x0

    .line 590
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    :cond_0
    return-void
.end method

.method private initViewData(ILorg/json/JSONObject;)V
    .locals 12

    const-string v0, "avatar"

    .line 507
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 508
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "icon"

    .line 509
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v4, v0

    const-string v0, "nick_name"

    .line 510
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 511
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "nickName"

    .line 512
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    move-object v3, v0

    const-string v0, "real_name"

    .line 513
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 514
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "realName"

    .line 515
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    move-object v9, v0

    .line 516
    new-instance v0, Lcom/yanhua/femv2/model/tech/DetailInfo;

    const-string v1, "sex"

    .line 519
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    const-string v1, "email"

    .line 520
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "address"

    .line 521
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "company"

    .line 522
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "contact"

    .line 524
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v1, "zone"

    .line 525
    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v1, v0

    move v2, p1

    invoke-direct/range {v1 .. v11}, Lcom/yanhua/femv2/model/tech/DetailInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    .line 526
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickTV:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getNickName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 527
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexTV:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getSex()I

    move-result p2

    invoke-static {p0, p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getSexStr(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNumberTV:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getContact()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getEmail()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getCompany()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getRealName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressTv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAddress()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_tv:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getZoneCode()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p1

    .line 535
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p2, 0x7f0e0054

    .line 536
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p2, 0x7f0e0047

    .line 537
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 538
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 539
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->isMyInfo:Z

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setEditable(Z)V

    return-void
.end method

.method private loadInfo(I)V
    .locals 1

    const/4 v0, 0x0

    .line 463
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setEditable(Z)V

    .line 464
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 466
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->initViewData(ILorg/json/JSONObject;)V

    .line 468
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->loadUserInfoFromServer(I)V

    return-void
.end method

.method private loadUserInfoFromServer(I)V
    .locals 3

    .line 472
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$9;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;I)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserPersonalInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private setEditable(Z)V
    .locals 4

    .line 543
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 544
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 545
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 546
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailBoxRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 547
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 548
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 549
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 550
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_rl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    const v0, 0x7f090480

    .line 551
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090178

    .line 552
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090179

    .line 553
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017a

    .line 554
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_3

    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    const/16 v3, 0x8

    :goto_3
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017b

    .line 555
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_4

    const/4 v3, 0x0

    goto :goto_4

    :cond_4
    const/16 v3, 0x8

    :goto_4
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017c

    .line 556
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_5

    const/4 v3, 0x0

    goto :goto_5

    :cond_5
    const/16 v3, 0x8

    :goto_5
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017d

    .line 557
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_6

    const/4 v3, 0x0

    goto :goto_6

    :cond_6
    const/16 v3, 0x8

    :goto_6
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017e

    .line 558
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_7

    const/4 v3, 0x0

    goto :goto_7

    :cond_7
    const/16 v3, 0x8

    :goto_7
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09017f

    .line 559
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_8

    const/4 v3, 0x0

    goto :goto_8

    :cond_8
    const/16 v3, 0x8

    :goto_8
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090180

    .line 560
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_9

    const/4 v3, 0x0

    goto :goto_9

    :cond_9
    const/16 v3, 0x8

    :goto_9
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090440

    .line 561
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_a

    const/16 v3, 0x8

    goto :goto_a

    :cond_a
    const/4 v3, 0x0

    :goto_a
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090441

    .line 562
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_b

    const/16 v3, 0x8

    goto :goto_b

    :cond_b
    const/4 v3, 0x0

    :goto_b
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090442

    .line 563
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_c

    const/16 v3, 0x8

    goto :goto_c

    :cond_c
    const/4 v3, 0x0

    :goto_c
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090443

    .line 564
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_d

    const/16 v3, 0x8

    goto :goto_d

    :cond_d
    const/4 v3, 0x0

    :goto_d
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090444

    .line 565
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_e

    const/16 v3, 0x8

    goto :goto_e

    :cond_e
    const/4 v3, 0x0

    :goto_e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090445

    .line 566
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_f

    const/16 v3, 0x8

    goto :goto_f

    :cond_f
    const/4 v3, 0x0

    :goto_f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090446

    .line 567
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_10

    const/16 v3, 0x8

    goto :goto_10

    :cond_10
    const/4 v3, 0x0

    :goto_10
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090447

    .line 568
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_11

    const/16 v3, 0x8

    goto :goto_11

    :cond_11
    const/4 v3, 0x0

    :goto_11
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090448

    .line 569
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_12

    const/16 v1, 0x8

    :cond_12
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setOnClickListener()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mDelBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailBoxRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressRL:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_rl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mTechSettingRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->isMyInfo:Z

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mDelBtn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 169
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mDelBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method private showActionSheet()V
    .locals 3

    .line 289
    new-instance v0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000a4

    .line 290
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setCancel(Ljava/lang/String;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#ff69b4"

    .line 291
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setTitleTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#aaaaaa"

    .line 292
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setCancelTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#1e90ff"

    .line 293
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setSheetTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const v1, 0x7f10009f

    .line 294
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const v1, 0x7f10004c

    .line 312
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 323
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addCancelListener(Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->create()Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

    return-void
.end method

.method private showChangeNickDialog(Ljava/lang/String;)V
    .locals 8

    .line 607
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 608
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f1100ca

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    .line 610
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0099

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090284

    .line 611
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 612
    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 613
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 614
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 615
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 616
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    .line 617
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 618
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 619
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/4 v4, -0x2

    .line 620
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 621
    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result p1

    int-to-double v4, p1

    const-wide v6, 0x3fe999999999999aL    # 0.8

    mul-double v4, v4, v6

    double-to-int p1, v4

    iput p1, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 p1, 0x11

    .line 622
    invoke-virtual {v2, p1}, Landroid/view/Window;->setGravity(I)V

    .line 623
    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const p1, 0x7f0900b1

    .line 624
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090470

    .line 625
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 626
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickEt:Landroid/widget/EditText;

    .line 627
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showChangeSexDialog()V
    .locals 7

    .line 634
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 635
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f1100ca

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    .line 637
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c009c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 638
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    const v1, 0x7f090251

    .line 639
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f09051d

    .line 640
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 641
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 642
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 643
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 644
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const/4 v3, -0x2

    .line 645
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 646
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    int-to-double v3, v0

    const-wide v5, 0x3fe999999999999aL    # 0.8

    mul-double v3, v3, v5

    double-to-int v0, v3

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v0, 0x11

    .line 647
    invoke-virtual {v1, v0}, Landroid/view/Window;->setGravity(I)V

    .line 648
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 649
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showEditTextDialog(ILjava/lang/CharSequence;)V
    .locals 5

    .line 653
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeEditTextDialog()V

    .line 654
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    .line 655
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0099

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ac

    .line 656
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v2, 0x7f100048

    .line 668
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :pswitch_1
    const v2, 0x7f1003bb

    .line 665
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :pswitch_2
    const v2, 0x7f1000cb

    .line 662
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :pswitch_3
    const v2, 0x7f10022b

    .line 659
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const v1, 0x7f090284

    .line 671
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 672
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 673
    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 674
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    const p2, 0x7f0900b1

    .line 676
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const v2, 0x7f090470

    .line 677
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 678
    new-instance v3, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;

    invoke-direct {v3, p0, v1, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Landroid/widget/EditText;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 735
    new-instance p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$12;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$12;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 741
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 742
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    .line 743
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 744
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    .line 745
    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x2

    .line 746
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 747
    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result p1

    int-to-double v1, p1

    const-wide v3, 0x3fe999999999999aL    # 0.8

    mul-double v1, v1, v3

    double-to-int p1, v1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 p1, 0x11

    .line 748
    invoke-virtual {p2, p1}, Landroid/view/Window;->setGravity(I)V

    .line 749
    invoke-virtual {p2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 750
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->editTextDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private showProgressDiaglog()V
    .locals 2

    .line 576
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-nez v0, :cond_0

    .line 577
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 579
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 580
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 581
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method

.method private updateDatabase(Lcom/yanhua/femv2/model/tech/DetailInfo;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 496
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$10;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/DetailInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    .line 754
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;

    invoke-direct {v5, p0, p3}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/Runnable;)V

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServer;->updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private updateSex(I)V
    .locals 3

    .line 375
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getSexStr(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;

    invoke-direct {v2, p0, v0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;I)V

    const-string p1, "2"

    invoke-direct {p0, p1, v1, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 778
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    const/4 v0, -0x1

    const/16 v1, 0x23

    if-ne v1, p1, :cond_1

    if-ne v0, p2, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "country_zone_ret_key"

    .line 390
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    if-eqz p1, :cond_0

    .line 392
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "+"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 393
    new-instance p3, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;

    invoke-direct {p3, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$7;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/CountryZoneInfo;)V

    const-string p1, "14"

    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :cond_1
    const-string v1, "avatar_path"

    const/16 v2, 0x64

    if-ne v2, p1, :cond_3

    if-ne v0, p2, :cond_2

    if-eqz p3, :cond_2

    .line 410
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 411
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    const-string p3, "temp"

    .line 412
    invoke-static {p3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "avatar"

    aput-object v3, v1, v2

    .line 413
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const-string p1, "%s.%s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 414
    invoke-static {p2, p3, p1}, Lcom/yanhua/femv2/utils/BitmapUtils;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Z

    .line 416
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showProgressDiaglog()V

    .line 417
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p2

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 418
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/String;

    aput-object p3, v0, v2

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$8;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 417
    invoke-virtual {p2, v1, v4, p1, p3}, Lcom/yanhua/rong_yun_server/RongYunServer;->uploadAvatar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 443
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const/16 v3, 0x4002

    if-ne p1, v3, :cond_5

    if-ne v0, p2, :cond_5

    if-eqz p3, :cond_4

    .line 451
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ImagePathUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 453
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->picPath:Ljava/lang/String;

    .line 454
    :goto_1
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 455
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 456
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 457
    invoke-virtual {p0, p2, v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_5
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 175
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 276
    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x23

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    .line 255
    :sswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    const/4 p1, 0x2

    .line 256
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateSex(I)V

    goto/16 :goto_0

    .line 281
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    const-class v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user_id_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 228
    :sswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 229
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    return-void

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 234
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    return-void

    .line 237
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    .line 238
    new-instance v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$2;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;)V

    const-string v1, "4"

    invoke-direct {p0, v1, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 222
    :sswitch_4
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showChangeSexDialog()V

    goto/16 :goto_0

    :sswitch_5
    const/16 p1, 0xc

    .line 268
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showEditTextDialog(ILjava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 217
    :sswitch_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickTV:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 218
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showChangeNickDialog(Ljava/lang/String;)V

    goto :goto_0

    .line 251
    :sswitch_7
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    const/4 p1, 0x1

    .line 252
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateSex(I)V

    goto :goto_0

    :sswitch_8
    const/16 p1, 0xa

    .line 260
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showEditTextDialog(ILjava/lang/CharSequence;)V

    goto :goto_0

    .line 213
    :sswitch_9
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showActionSheet()V

    goto :goto_0

    .line 177
    :sswitch_a
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    const v0, 0x7f0900fa

    .line 180
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 182
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showProgressDiaglog()V

    .line 183
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 184
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->detailInfo:Lcom/yanhua/femv2/model/tech/DetailInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;

    invoke-direct {v3, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    invoke-virtual {v1, v0, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->delFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    :sswitch_b
    const/16 p1, 0xb

    .line 264
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showEditTextDialog(ILjava/lang/CharSequence;)V

    goto :goto_0

    .line 225
    :sswitch_c
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->closeDialog(Landroid/app/Dialog;)V

    goto :goto_0

    :sswitch_d
    const/16 p1, 0xd

    .line 272
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showEditTextDialog(ILjava/lang/CharSequence;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f090050 -> :sswitch_d
        0x7f0900b1 -> :sswitch_c
        0x7f0900cd -> :sswitch_b
        0x7f0900fa -> :sswitch_a
        0x7f0901c1 -> :sswitch_9
        0x7f09024e -> :sswitch_8
        0x7f090251 -> :sswitch_7
        0x7f090285 -> :sswitch_6
        0x7f0903c7 -> :sswitch_5
        0x7f090426 -> :sswitch_4
        0x7f090470 -> :sswitch_3
        0x7f090480 -> :sswitch_2
        0x7f09051d -> :sswitch_1
        0x7f090527 -> :sswitch_0
    .end sparse-switch
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 154
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 134
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 135
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setResult(I)V

    .line 136
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f0c0063

    .line 137
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setContentView(I)V

    const v0, 0x7f090047

    .line 138
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f100269

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 140
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "user_id_key"

    .line 141
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 142
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x1

    :cond_0
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->isMyInfo:Z

    .line 143
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->setOnClickListener()V

    .line 144
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->loadInfo(I)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 150
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
