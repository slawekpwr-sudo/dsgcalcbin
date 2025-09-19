.class public Lcom/yanhua/femv2/activity/FtpActivity;
.super Landroid/app/Activity;
.source "FtpActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/common/INetStateInterface;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private isFront:Z

.field private isServerStarted:Z

.field private ivNetStatus:Landroid/widget/ImageView;

.field private tvFtpServerAddress:Landroid/widget/TextView;

.field private tvFtpServerFuncDesc:Landroid/widget/TextView;

.field private tvNetStatusDec:Landroid/widget/TextView;

.field private tvSwitchButton:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/FtpActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->isServerStarted:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/FtpActivity;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/FtpActivity;->clipboardCopy(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/FtpActivity;ZLjava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/FtpActivity;->setNetStatus(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 34
    sget-object v0, Lcom/yanhua/femv2/activity/FtpActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private clipboardCopy(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    const-string v0, "clipboard"

    .line 195
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 198
    invoke-static {v0, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 200
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private setNetStatus(ZLjava/lang/String;)V
    .locals 8

    .line 205
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->isFront:Z

    if-nez v0, :cond_0

    return-void

    .line 207
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/activity/FtpActivity;->TAG:Ljava/lang/String;

    const-string v1, "setNetStatus"

    const-string v2, "\u8bbe\u7f6eWIFI\u7f51\u7edc\u72b6\u6001(\u6309\u94ae\u53ca\u63d0\u793a\u6587\u5b57)"

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x7f100193

    const v1, 0x7f060074

    const/4 v2, 0x1

    const v3, 0x7f100191

    const v4, 0x7f0e0091

    const v5, 0x7f10018f

    const/4 v6, 0x0

    if-eqz p1, :cond_1

    .line 209
    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 210
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->ivNetStatus:Landroid/widget/ImageView;

    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/FtpActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v6

    invoke-virtual {p0, v3, v2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FtpActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 213
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 215
    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 216
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->ivNetStatus:Landroid/widget/ImageView;

    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/FtpActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 217
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v6

    invoke-virtual {p0, v3, v2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FtpActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 222
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->ivNetStatus:Landroid/widget/ImageView;

    const p2, 0x7f0e0090

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/FtpActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    const p2, 0x7f100190

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    const p2, 0x7f10018e

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/activity/FtpActivity;->switchFtpServer(Z)V

    .line 227
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private switchFtpServer(Z)V
    .locals 3

    .line 232
    sget-object v0, Lcom/yanhua/femv2/activity/FtpActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f00\u542f/\u5173\u95edFTP\u670d\u52a1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "switchFtpServer"

    invoke-static {v0, v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/support/FtpService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 234
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    const-string v2, "root_path_key"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 235
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 236
    new-instance v0, Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/FtpServerMsg;-><init>()V

    const/4 v1, 0x0

    .line 237
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setFromServer(Z)V

    .line 238
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerCtrl(I)V

    .line 239
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 244
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public netConnected()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 148
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/activity/FtpActivity;->setNetStatus(ZLjava/lang/String;)V

    return-void
.end method

.method public netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const/4 p2, 0x1

    .line 143
    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->setNetStatus(ZLjava/lang/String;)V

    return-void
.end method

.method public netDisconnected()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 138
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/activity/FtpActivity;->setNetStatus(ZLjava/lang/String;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FtpActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0037

    .line 47
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->setContentView(I)V

    .line 48
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 49
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    const p1, 0x7f090047

    .line 50
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f10018a

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f09018c

    .line 51
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->ivNetStatus:Landroid/widget/ImageView;

    const p1, 0x7f090519

    .line 52
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvNetStatusDec:Landroid/widget/TextView;

    const p1, 0x7f090474

    .line 53
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    const p1, 0x7f09018b

    .line 54
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    const p1, 0x7f09018a

    .line 55
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    .line 57
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/activity/FtpActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FtpActivity$1;-><init>(Lcom/yanhua/femv2/activity/FtpActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 109
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 110
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->removeNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 111
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 7
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 153
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->isFront:Z

    if-nez v0, :cond_0

    return-void

    .line 156
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->isFromServer()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 157
    sget-object v0, Lcom/yanhua/femv2/activity/FtpActivity;->TAG:Ljava/lang/String;

    const-string v1, "onMainThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FTP\u670d\u52a1\u72b6\u6001\u56de\u590d:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_4

    const/4 p1, 0x3

    goto/16 :goto_0

    .line 169
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    const v3, 0x7f10018c

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v4, "ftp://%s:%d"

    new-array v1, v1, [Ljava/lang/Object;

    .line 171
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getBindAddress()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v1, v6

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getBindPort()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    .line 170
    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    const v0, 0x7f10018d

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 160
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerFuncDesc:Landroid/widget/TextView;

    const v0, 0x7f10018f

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvFtpServerAddress:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 163
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->isWifiEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 164
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    const v0, 0x7f100193

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 166
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity;->tvSwitchButton:Landroid/widget/TextView;

    const v0, 0x7f10018e

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 183
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->isFront:Z

    .line 104
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 71
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/FtpActivity;->isFront:Z

    .line 73
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FtpActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FtpActivity$2;-><init>(Lcom/yanhua/femv2/activity/FtpActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSwitchButtonClick(Landroid/view/View;)V
    .locals 3

    .line 119
    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f100193

    .line 120
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f10018d

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 121
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->switchFtpServer(Z)V

    .line 122
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 124
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/FtpActivity;->switchFtpServer(Z)V

    .line 125
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 128
    :cond_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 129
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.wifi.WifiSettings"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 132
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
