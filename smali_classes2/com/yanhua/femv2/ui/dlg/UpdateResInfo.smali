.class public Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;
.super Landroid/app/Activity;
.source "UpdateResInfo.java"

# interfaces
.implements Lcom/yanhua/femv2/support/InitResource$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;,
        Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;
    }
.end annotation


# static fields
.field protected static TAG:Ljava/lang/String;


# instance fields
.field private mAdapter:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;

.field protected mErrDialog:Landroid/app/Dialog;

.field private mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
            ">;"
        }
    .end annotation
.end field

.field protected mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

.field private mSize:J

.field protected updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

.field vRoot:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    const-class v0, Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 125
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 126
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

.method protected deleteFirmwareBin()V
    .locals 11

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "CCDP_Web"

    .line 330
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 331
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "firmware/update.txt"

    aput-object v4, v0, v1

    .line 330
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 332
    invoke-static {v0}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 333
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\r\n"

    .line 334
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 335
    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_0

    aget-object v7, v4, v6

    .line 336
    sget-object v8, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "delete file:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-array v8, v1, [Ljava/lang/String;

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v2

    aput-object v7, v8, v3

    invoke-static {v8}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    move-result v7

    .line 338
    sget-object v8, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "delete file result:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 340
    :cond_0
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method protected dismissDlg(Landroid/app/Dialog;)V
    .locals 1

    .line 222
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;Landroid/app/Dialog;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected dismissErrDlg()V
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mErrDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    .line 252
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public finished()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    const v0, 0x7f1003d6

    .line 241
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method protected fixRes()V
    .locals 2

    const v0, 0x7f10014b

    .line 258
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->showLoadingDlg(Ljava/lang/String;II)V

    .line 259
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->fixResGo()V

    return-void
.end method

.method protected fixResGo()V
    .locals 0

    .line 255
    invoke-static {p0, p0}, Lcom/yanhua/femv2/support/InitResource;->initResGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    return-void
.end method

.method protected initView()V
    .locals 6

    .line 75
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "versions"

    .line 76
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 77
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, v1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    .line 78
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    .line 79
    new-instance v4, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;)V

    .line 80
    aget-object v5, v1, v3

    iput-object v5, v4, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;->strVer:Ljava/lang/String;

    .line 81
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-string v1, "updateSize"

    .line 84
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mSize:J

    .line 85
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "updatereskey"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mList:Ljava/util/List;

    const v0, 0x7f0903d3

    .line 87
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 88
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;

    invoke-direct {v1, p0, p0, v2}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;Landroid/content/Context;Ljava/util/List;)V

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mAdapter:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;

    .line 89
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mAdapter:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f0900ca

    .line 91
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 92
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$1;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0904f4

    .line 99
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 100
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$2;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005d

    .line 69
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->setContentView(I)V

    .line 71
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 115
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 116
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onEndUpdateRes()V
    .locals 0

    .line 344
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->finish()V

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/UpdateInfo;)V
    .locals 5
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 265
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    .line 266
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getUpdateType()I

    move-result v0

    const/16 v1, 0x11

    if-eq v0, v1, :cond_0

    .line 310
    sget-object p1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->TAG:Ljava/lang/String;

    const-string v0, "\u672a\u77e5\u7684\u66f4\u65b0\u7c7b\u578b\u3002"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 268
    :cond_0
    check-cast p1, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 v0, -0x1

    .line 269
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getErrorNumber()I

    move-result v1

    if-eq v0, v1, :cond_6

    .line 270
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getStatus()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/16 v2, 0xa

    if-eq v0, v2, :cond_3

    const/16 p1, 0x14

    if-eq v0, p1, :cond_1

    goto/16 :goto_0

    .line 288
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    const p1, 0x7f100584

    .line 289
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 290
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isResAliyun()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "temp"

    .line 291
    invoke-static {p1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->clearDir(Ljava/lang/String;)V

    .line 292
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->deleteFirmwareBin()V

    .line 293
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->onEndUpdateRes()V

    goto :goto_0

    .line 274
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    const v2, 0x7f100102

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 275
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFile()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 274
    invoke-virtual {p0, v2, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCurrentFile(Ljava/lang/String;)V

    .line 279
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalPercent()I

    move-result v1

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFileIndex()I

    move-result v2

    .line 280
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalFileCount()I

    move-result v3

    .line 279
    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setData(III)V

    .line 281
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingPercent()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setSubPercentage(I)V

    goto :goto_0

    :cond_5
    const p1, 0x7f1005bd

    .line 285
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 300
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    .line 301
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 302
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "needUpdateApp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_0

    :cond_7
    const p1, 0x7f100589

    .line 305
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    :goto_0
    return-void
.end method

.method public progress(JIIILjava/lang/String;)V
    .locals 0

    .line 247
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p3, p4, p5}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setData(III)V

    return-void
.end method

.method protected showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V
    .locals 2

    .line 317
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissErrDlg()V

    .line 318
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10015e

    .line 319
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 320
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const p1, 0x7f100594

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 321
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 322
    invoke-virtual {v0, p2, p3}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setId(J)V

    .line 323
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 324
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mErrDialog:Landroid/app/Dialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 326
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected showLoadingDlg(Ljava/lang/String;II)V
    .locals 1

    .line 208
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V

    .line 209
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCurrentFileViewVisibility(I)V

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setSubProgressBarVisibility(I)V

    .line 213
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 215
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public startDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public startUnzip(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 232
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    const p2, 0x7f100580

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    return-void
.end method

.method protected updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V
    .locals 2

    const v0, 0x7f1005a3

    .line 202
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->showLoadingDlg(Ljava/lang/String;II)V

    .line 203
    invoke-static {p1}, Lcom/yanhua/femv2/support/Update;->updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V

    return-void
.end method

.method protected updateRes2()V
    .locals 3

    const v0, 0x7f1005a3

    .line 195
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->showLoadingDlg(Ljava/lang/String;II)V

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mList:Ljava/util/List;

    iget-wide v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->mSize:J

    long-to-int v2, v1

    invoke-static {v0, v2}, Lcom/yanhua/femv2/support/Update;->updateRes2(Ljava/util/List;I)V

    return-void
.end method
