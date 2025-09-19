.class public Lcom/yanhua/femv2/activity/DeviceAuthInfo;
.super Landroid/app/Activity;
.source "DeviceAuthInfo.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field public static needRefresh:Z


# instance fields
.field private final PROGRESS_DLG_MIN_SHOW_TIME:J

.field private add_bt:Landroid/widget/Button;

.field private currentDevId:Ljava/lang/String;

.field devId:Landroid/widget/TextView;

.field devName:Landroid/widget/TextView;

.field private isRefresh:Z

.field listView:Landroid/widget/ListView;

.field mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

.field private mDevInfoLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field

.field public needShowRefreshDialog:Z

.field progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field private refresh_bt:Landroid/widget/Button;

.field private startLoadTime:J

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 59
    sput-boolean v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needRefresh:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-wide/16 v0, 0x3e8

    .line 54
    iput-wide v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->PROGRESS_DLG_MIN_SHOW_TIME:J

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Z)Z
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    return p1
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/DeviceAuthInfo;J)J
    .locals 0

    .line 43
    iput-wide p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->startLoadTime:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromServer(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refreshUI(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refreshFromSever(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/util/List;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    return-object p1
.end method

.method private dismissProgressDlg()V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private loadAuthFiles(Ljava/lang/String;)V
    .locals 7

    .line 199
    invoke-static {p1}, Lcom/yanhua/femv2/support/DevAuthFileManager;->getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 203
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 204
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "path"

    .line 205
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 207
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 210
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "."

    .line 211
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 213
    iget-object v3, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    .line 214
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getFuncId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 215
    invoke-virtual {v5, v4}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->setStatus(I)V

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_3

    .line 221
    new-instance v2, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$6;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 240
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    new-instance v0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->writeDescInfo(Ljava/lang/String;Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;)Z

    .line 241
    invoke-static {}, Lcom/yanhua/femv2/support/DevAuthFileManager;->deleteAuthFile()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 243
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private loadAuthInfoListFromLocal(Ljava/lang/String;)V
    .locals 2

    .line 122
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->showProcessState()V

    .line 123
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$3;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadAuthInfoListFromServer(Ljava/lang/String;)V
    .locals 2

    .line 133
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->showProcessState()V

    .line 134
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshFromSever(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 149
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    .line 151
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthFiles(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private refreshUI(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 156
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    .line 158
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mDevInfoLs:Ljava/util/List;

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthFiles(Ljava/lang/String;)V

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 170
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    .line 171
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromServer(Ljava/lang/String;)V

    return-void

    .line 174
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$5;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showProgressDlg()V
    .locals 2

    .line 285
    invoke-static {p0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 286
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const v1, 0x7f100218

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 287
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 312
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dismissProcessState()V
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 304
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002e

    .line 65
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->setContentView(I)V

    .line 66
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const p1, 0x7f090049

    .line 67
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->add_bt:Landroid/widget/Button;

    const p1, 0x7f0903cc

    .line 68
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refresh_bt:Landroid/widget/Button;

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->add_bt:Landroid/widget/Button;

    new-instance v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refresh_bt:Landroid/widget/Button;

    new-instance v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->finish()V

    return-void

    :cond_0
    const-string v0, "dev_id"

    .line 91
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    .line 92
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 93
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->finish()V

    return-void

    .line 96
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devName:Landroid/widget/TextView;

    const v2, 0x7f100101

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "dev_name"

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devId:Landroid/widget/TextView;

    const v2, 0x7f100100

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 99
    iput-boolean v6, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    .line 100
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->startLoadTime:J

    .line 101
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromLocal(Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 106
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 107
    sget-boolean v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needRefresh:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 108
    sput-boolean v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needRefresh:Z

    const/4 v0, 0x1

    .line 109
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->isRefresh:Z

    .line 110
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    .line 111
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->startLoadTime:J

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->currentDevId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromServer(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public refreshLicense(Landroid/view/View;)V
    .locals 5

    .line 251
    sget-object p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->TAG:Ljava/lang/String;

    const-string v0, "onClickRightImgView"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 255
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f030000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 256
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 257
    new-instance v4, Lme/kareluo/ui/OptionMenu;

    invoke-direct {v4, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 259
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 260
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 261
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    const/4 p1, 0x1

    .line 262
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const p1, 0x7f09048b

    .line 263
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 264
    new-instance p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    return-void
.end method

.method public showProcessState()V
    .locals 2

    .line 294
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 295
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 297
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 298
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const v1, 0x7f100068

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 299
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 300
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
