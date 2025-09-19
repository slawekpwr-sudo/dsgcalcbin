.class public Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;
.super Landroid/app/Activity;
.source "CreateGroupMemberActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private canClick:Z

.field mBackImg:Landroid/widget/ImageView;

.field private mContext:Landroid/content/Context;

.field private mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field mFriendLv:Landroid/widget/ListView;

.field private mGroupMemberAdapter:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

.field private mHandler:Landroid/os/Handler;

.field mIconImg:Landroid/widget/ImageView;

.field mNameEt:Landroid/widget/EditText;

.field mSelectBtn:Landroid/widget/Button;

.field mSubminTv:Landroid/widget/TextView;

.field private mTimer:Ljava/util/Timer;

.field private picturePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 51
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mTimer:Ljava/util/Timer;

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->canClick:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)Lcom/yanhua/femv2/adapter/GroupMemberAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mGroupMemberAdapter:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    return-object p0
.end method

.method private initView()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mBackImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSubminTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSelectBtn:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    new-instance v0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mGroupMemberAdapter:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mFriendLv:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mGroupMemberAdapter:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method private loadData()V
    .locals 2

    .line 82
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const v0, 0x7f1001a2

    .line 84
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 87
    :cond_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriends(ILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 234
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dismissProgressDailog()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/16 p2, 0x4002

    if-ne p1, p2, :cond_1

    if-nez p3, :cond_0

    return-void

    .line 126
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 127
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/squareup/picasso/Picasso;->load(Landroid/net/Uri;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p2

    const p3, 0x7f0e005f

    invoke-virtual {p2, p3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p2

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mIconImg:Landroid/widget/ImageView;

    invoke-virtual {p2, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 128
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ImagePathUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->picturePath:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 167
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901c2

    if-eq p1, v0, :cond_4

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_3

    const v0, 0x7f090471

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mNameEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mGroupMemberAdapter:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->getSelectedFriends()Ljava/util/List;

    move-result-object v0

    .line 174
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 175
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001e4

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 182
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-gtz p1, :cond_2

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001b5

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 190
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->showProgressDailog()V

    goto :goto_0

    .line 169
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->finish()V

    goto :goto_0

    .line 207
    :cond_4
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "android.intent.category.OPENABLE"

    .line 208
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "image/*"

    .line 209
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    .line 210
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, ""

    .line 211
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x4002

    .line 212
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    .line 72
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c002c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 73
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->setContentView(Landroid/view/View;)V

    .line 74
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 75
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->initView()V

    .line 76
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mHandler:Landroid/os/Handler;

    .line 77
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->loadData()V

    .line 78
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 134
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 135
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public showMemberList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showProgressDailog()V
    .locals 2

    .line 143
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->dismissProgressDailog()V

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mCustomProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method
