.class public Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;
.super Landroid/app/Activity;
.source "GroupSettingActivity.java"


# static fields
.field public static final GROUP_ID_KEY:Ljava/lang/String; = "group_id_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private advocateName:Ljava/lang/String;

.field private groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

.field private mAdapter:Lcom/yanhua/femv2/adapter/SelectTechAdapter;

.field private mContext:Landroid/content/Context;

.field private mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field private mDlg:Landroid/app/Dialog;

.field private mGroupIdInt:I

.field private mGroupIdStr:Ljava/lang/String;

.field private mOldGroupName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 58
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mOldGroupName:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdInt:I

    return p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Lcom/yanhua/femv2/model/tech/GroupInfo;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/model/tech/GroupInfo;)Lcom/yanhua/femv2/model/tech/GroupInfo;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/model/tech/GroupInfo;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->showViewData(Lcom/yanhua/femv2/model/tech/GroupInfo;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Landroid/app/Dialog;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mDlg:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mDlg:Landroid/app/Dialog;

    return-object p1
.end method

.method private closeProgressDiaglog()V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private dismissDlg()V
    .locals 1

    .line 332
    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 96
    new-instance v0, Lcom/yanhua/femv2/adapter/SelectTechAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/adapter/SelectTechAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mAdapter:Lcom/yanhua/femv2/adapter/SelectTechAdapter;

    .line 97
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshListView()V
    .locals 0

    return-void
.end method

.method private showLoadingDlg()V
    .locals 1

    .line 320
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->dismissDlg()V

    .line 321
    new-instance v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showProgressDiaglog()V
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-nez v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 196
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method

.method private showViewData(Lcom/yanhua/femv2/model/tech/GroupInfo;)V
    .locals 1

    .line 291
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const p1, 0x7f10005b

    .line 293
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 296
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mOldGroupName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 342
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/16 p2, 0x4002

    if-eq p1, p2, :cond_0

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_2

    :cond_0
    if-nez p3, :cond_1

    return-void

    .line 305
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 306
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ImagePathUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "/"

    .line 307
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    .line 308
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    const/16 p2, 0x64

    .line 309
    invoke-static {p1, p2, p2}, Lcom/yanhua/femv2/utils/BitmapUtils;->zoomBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    :cond_2
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003c

    .line 66
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 67
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1001b9

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mContext:Landroid/content/Context;

    .line 69
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "group_id_key"

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdStr:Ljava/lang/String;

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdStr:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdInt:I

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->initView()V

    .line 74
    iget p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdInt:I

    invoke-static {p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 77
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    if-eqz p1, :cond_0

    .line 78
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getAvatar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    .line 80
    invoke-virtual {v0, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0054

    .line 81
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0047

    .line 82
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f090068

    .line 83
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    const v0, 0x7f0901a6

    .line 84
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090258

    .line 85
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lio/rong/imlib/model/Group;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 88
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v1, v2, v3, p1}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 87
    invoke-virtual {v0, v1}, Lio/rong/imkit/RongIM;->refreshGroupInfoCache(Lio/rong/imlib/model/Group;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 91
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 126
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 127
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onExitGroup(Landroid/view/View;)V
    .locals 2

    .line 132
    new-instance p1, Landroid/util/SparseArray;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/util/SparseArray;-><init>(I)V

    const v0, 0x7f1005e9

    .line 133
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v0, 0x7f10024b

    .line 134
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 135
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    const v1, 0x7f10029a

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 136
    new-instance p1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    invoke-direct {p1, p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 175
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->show()V

    return-void
.end method

.method public onGroupMembers(Landroid/view/View;)V
    .locals 2

    .line 182
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 183
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdInt:I

    const-string v1, "group_id_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 184
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 116
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 117
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->mGroupIdInt:I

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 118
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    if-eqz v0, :cond_0

    const v0, 0x7f090258

    .line 119
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->groupInfo:Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
