.class public Lcom/yanhua/femv2/activity/tech/DeviceListActivity;
.super Landroid/app/Activity;
.source "DeviceListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

.field bindWithUserTv:Landroid/widget/TextView;

.field cBindDevVersionTv:Landroid/widget/TextView;

.field cBindNameTv:Landroid/widget/TextView;

.field cBindTv:Landroid/widget/TextView;

.field deviceID:Ljava/lang/String;

.field deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

.field deviceList:Landroid/widget/ListView;

.field dialog:Landroid/app/Dialog;

.field info:Lcom/yanhua/femv2/model/tech/LoginInfo;

.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 59
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceID:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->showTip(Ljava/lang/String;)V

    return-void
.end method

.method private getDeviceList()V
    .locals 7

    .line 87
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceID:Ljava/lang/String;

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindTv:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const v2, 0x7f100073

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceID:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindNameTv:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const v2, 0x7f100071

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindDevVersionTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getVersionInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->bindWithUserTv:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 95
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showTip(Ljava/lang/String;)V
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c017a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 159
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0904a5

    .line 160
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 161
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900aa

    .line 162
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f0900df

    .line 163
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 171
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 172
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 183
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 125
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090073

    if-eq p1, v0, :cond_1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->finish()V

    goto :goto_0

    .line 127
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-nez p1, :cond_2

    const p1, 0x7f100072

    .line 128
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 131
    :cond_2
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->info:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string p1, "123456"

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 133
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V

    .line 131
    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServer;->modifyGetCaptchaDev(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :goto_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->mContext:Landroid/content/Context;

    const p1, 0x7f0c002f

    .line 67
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 68
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f100240

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 70
    new-instance p1, Lcom/yanhua/femv2/adapter/BindDevAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/adapter/BindDevAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceList:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->adapter:Lcom/yanhua/femv2/adapter/BindDevAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 72
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->bindWithUserTv:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->info:Lcom/yanhua/femv2/model/tech/LoginInfo;

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 178
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 78
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 79
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getDeviceList()V

    return-void
.end method
