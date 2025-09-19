.class public Lcom/yanhua/femv2/fragment/MemberFragment;
.super Landroid/support/v4/app/Fragment;
.source "MemberFragment.java"


# static fields
.field static TAG:Ljava/lang/String;


# instance fields
.field contentView:Landroid/view/View;

.field headView:Landroid/view/View;

.field logoutText:Landroid/widget/TextView;

.field mContext:Landroid/content/Context;

.field mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

.field pushmsg_red_point:Landroid/view/View;

.field root:Landroid/view/View;

.field scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

.field private sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

.field tv_user_name:Landroid/widget/TextView;

.field zoomView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const-class v0, Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/MemberFragment;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/MemberFragment;->startDetailActivity(Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/MemberFragment;ZLjava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/MemberFragment;->setLogStatus(ZLjava/lang/String;)V

    return-void
.end method

.method private setLogStatus(ZLjava/lang/String;)V
    .locals 2

    .line 333
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "setLogStatus"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 336
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->logoutText:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 337
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    const p2, 0x7f100223

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/MemberFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 339
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    const p2, 0x7f0e005f

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/CircleImageView;->setImageResource(I)V

    goto :goto_0

    .line 341
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->logoutText:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 342
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    :goto_0
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string p2, "end"

    invoke-static {p1, v1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private startDetailActivity(Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 3

    .line 326
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "startDetailActivity"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 328
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p1

    const-string v1, "user_id_key"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 329
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method initView()V
    .locals 7

    .line 139
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "initView"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->root:Landroid/view/View;

    const v2, 0x7f0903f0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x7f0c00db

    invoke-virtual {v0, v4, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    const v4, 0x7f09020b

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/CircleImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    const v4, 0x7f0904d1

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    const v4, 0x7f0902e8

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->pushmsg_red_point:Landroid/view/View;

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    const v5, 0x7f090248

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->logoutText:Landroid/widget/TextView;

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0c00dc

    invoke-virtual {v0, v5, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->zoomView:Landroid/view/View;

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0c00da

    invoke-virtual {v0, v5, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->contentView:Landroid/view/View;

    .line 152
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/MemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f070b59

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    const/4 v6, -0x1

    invoke-virtual {v0, v6, v5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->setHeaderViewSize(II)V

    .line 153
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->headView:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->setHeaderView(Landroid/view/View;)V

    .line 154
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->zoomView:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->setZoomView(Landroid/view/View;)V

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->contentView:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->setScrollContentView(Landroid/view/View;)V

    .line 156
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$1;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$1;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/ui/CircleImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f090476

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$2;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$2;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f090271

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$3;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$3;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f0904fb

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$4;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$4;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f090066

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$5;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$5;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f0904f5

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$6;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$6;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v5, 0x7f09018d

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/fragment/MemberFragment$7;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$7;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->pushmsg_red_point:Landroid/view/View;

    .line 258
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v4, 0x7f090512

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v4, Lcom/yanhua/femv2/fragment/MemberFragment$8;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$8;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->scrollView:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getPullRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const v4, 0x7f090013

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v4, Lcom/yanhua/femv2/fragment/MemberFragment$9;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$9;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 291
    invoke-direct {p0, v2, v3}, Lcom/yanhua/femv2/fragment/MemberFragment;->setLogStatus(ZLjava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 293
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->setLogStatus(ZLjava/lang/String;)V

    .line 296
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    new-instance v2, Lcom/yanhua/femv2/fragment/MemberFragment$10;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$10;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->logoutText:Landroid/widget/TextView;

    new-instance v2, Lcom/yanhua/femv2/fragment/MemberFragment$11;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/MemberFragment$11;-><init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v2, "end"

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 87
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 88
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "onActivityCreated"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/MemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    .line 90
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/MemberFragment;->initView()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 81
    sget-object p3, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreateView"

    invoke-static {p3, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const p3, 0x7f0c00b0

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->root:Landroid/view/View;

    return-object p1
.end method

.method public onHiddenChanged(Z)V
    .locals 2

    .line 107
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "onHiddenChanged"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/MemberFragment;->updateUI()V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 102
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 95
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 96
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/MemberFragment;->updateUI()V

    return-void
.end method

.method updateUI()V
    .locals 6

    .line 113
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v1, "updateUI"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    .line 115
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 116
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2}, Lcom/yanhua/femv2/fragment/MemberFragment;->setLogStatus(ZLjava/lang/String;)V

    .line 117
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->tv_user_name:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v2

    .line 119
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v5

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getAvatar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v2, 0x7f0e0054

    .line 120
    invoke-virtual {v0, v2}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v2, 0x7f0e0047

    .line 121
    invoke-virtual {v0, v2}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 122
    invoke-virtual {v0, v2}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 124
    invoke-direct {p0, v4, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->setLogStatus(ZLjava/lang/String;)V

    .line 126
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v2, "end"

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->pushmsg_red_point:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 128
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "pushmsg_read"

    aput-object v2, v1, v4

    const-string v2, "%s=? "

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "pushmsg"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->pushmsg_red_point:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 133
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment;->pushmsg_red_point:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method
