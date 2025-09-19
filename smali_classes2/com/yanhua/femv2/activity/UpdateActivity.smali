.class public Lcom/yanhua/femv2/activity/UpdateActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;
.implements Lcom/yanhua/femv2/support/InitResource$Callback;


# static fields
.field protected static final DLG_ID_APP_DOWN_TYPE:I = 0x13

.field protected static final DLG_ID_APP_UPDATE:I = 0x11

.field protected static final DLG_ID_IS_CONTINUE:I = 0x2

.field protected static final DLG_ID_IS_UPDATE:I = 0x1

.field protected static final DLG_ID_RES_FIX:I = 0x12

.field protected static final DLG_ID_RES_UPDATE:I = 0x10

.field protected static final DLG_INIT_RES_INFO_ID:I = -0x3

.field protected static final DLG_RETRY_ID:I = -0x2

.field protected static final GET_UNKNOWN_APP_SOURCES:I = 0x102

.field protected static final INSTALL_APK_CODE:I = 0x100

.field protected static final INSTALL_PACKAGES_CODE:I = 0x101

.field protected static TAG:Ljava/lang/String;


# instance fields
.field protected mDialog:Landroid/app/Dialog;

.field protected mErrDialog:Landroid/app/Dialog;

.field protected mIsUpdateOnly:Z

.field protected mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

.field protected updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 82
    const-class v0, Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 779
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 780
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

.method protected checkAndUpdateRes()V
    .locals 0

    .line 176
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->checkAndUpdateRes()Z

    return-void
.end method

.method protected checkApkUpdate()V
    .locals 3

    .line 182
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkApkUpdate, mIsUpdateOnly="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_0

    .line 184
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->showProcessDlg()V

    .line 185
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "checkApkUpdate, \u5f00\u59cb\u8c03\u7528\u68c0\u67e5\u65b9\u6cd5"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 188
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->checkApkOurServer()V

    goto :goto_0

    .line 190
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->checkApk()V

    :goto_0
    return-void
.end method

.method protected checkResUpdate()V
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_0

    .line 171
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->showProcessDlg()V

    .line 172
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->checkRes()V

    return-void
.end method

.method protected deleteFirmwareBin()V
    .locals 11

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "CCDP_Web"

    .line 401
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 402
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "firmware/update.txt"

    aput-object v4, v0, v1

    .line 401
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 403
    invoke-static {v0}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 404
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\r\n"

    .line 405
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 406
    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_0

    aget-object v7, v4, v6

    .line 407
    sget-object v8, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "delete file:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-array v8, v1, [Ljava/lang/String;

    .line 408
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v2

    aput-object v7, v8, v3

    invoke-static {v8}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    move-result v7

    .line 409
    sget-object v8, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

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

    .line 411
    :cond_0
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method protected dismissDlg(Landroid/app/Dialog;)V
    .locals 1

    .line 513
    new-instance v0, Lcom/yanhua/femv2/activity/UpdateActivity$2;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity$2;-><init>(Lcom/yanhua/femv2/activity/UpdateActivity;Landroid/app/Dialog;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected dismissErrDlg()V
    .locals 1

    .line 415
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mErrDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method protected dismissProcessDlg()V
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 2

    if-eqz p3, :cond_9

    const/16 p5, 0x10

    if-eq p3, p5, :cond_3

    const/16 p5, 0x12

    if-eq p3, p5, :cond_0

    goto/16 :goto_0

    :cond_0
    const-wide/16 v0, 0x13

    cmp-long p3, v0, p1

    if-nez p3, :cond_a

    .line 533
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissProcessDlg()V

    if-eqz p4, :cond_a

    const/4 p1, 0x1

    if-eq p4, p1, :cond_2

    const/4 p1, 0x2

    if-eq p4, p1, :cond_1

    goto/16 :goto_0

    .line 541
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 542
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 543
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/UpdateActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 538
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->updateApk(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    goto :goto_0

    .line 550
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissProcessDlg()V

    long-to-int p2, p1

    const/4 p1, -0x2

    if-eq p2, p1, :cond_7

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-nez p4, :cond_a

    .line 577
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->fixRes()V

    goto :goto_0

    :pswitch_1
    if-nez p4, :cond_5

    const/4 p1, 0x0

    .line 561
    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/WebViewHelper;->clearWebViewCache(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V

    .line 562
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 563
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->updateApkOurServer(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    goto :goto_0

    .line 565
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->showAckLoadApkDlg()V

    goto :goto_0

    .line 572
    :cond_5
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onNoUpdateApp()V

    goto :goto_0

    :pswitch_2
    if-nez p4, :cond_6

    .line 554
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V

    goto :goto_0

    .line 556
    :cond_6
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onNoUpdateRes()V

    goto :goto_0

    :cond_7
    if-nez p4, :cond_8

    .line 583
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->initResRetry()V

    goto :goto_0

    .line 585
    :cond_8
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->initResExit()V

    goto :goto_0

    .line 529
    :cond_9
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissProcessDlg()V

    :cond_a
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    .line 726
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 727
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public finished()V
    .locals 1

    .line 719
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    const v0, 0x7f1003d6

    .line 720
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 721
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->checkResUpdate()V

    return-void
.end method

.method protected fixRes()V
    .locals 2

    const v0, 0x7f10014b

    .line 235
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->showLoadingDlg(Ljava/lang/String;II)V

    .line 236
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->fixResGo()V

    return-void
.end method

.method protected fixResGo()V
    .locals 0

    .line 239
    invoke-static {p0, p0}, Lcom/yanhua/femv2/support/InitResource;->initResGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    return-void
.end method

.method protected getFileSize(Ljava/lang/String;I)J
    .locals 0

    .line 245
    invoke-static {p1, p2}, Lcom/yanhua/femv2/net/HttpHelper;->getFileSize(Ljava/lang/String;I)J

    move-result-wide p1

    return-wide p1
.end method

.method protected getInitFileSize(I)J
    .locals 2

    .line 242
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource;->getFetchUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getFileSize(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method protected getNewApkPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "apk"

    .line 617
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 622
    :cond_0
    :try_start_0
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 623
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 626
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_2

    return-object v2

    .line 630
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v2

    .line 632
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 633
    array-length v1, v0

    const/4 v3, 0x1

    if-ge v1, v3, :cond_4

    return-object v2

    :cond_4
    const-string v1, "acdp_\\d+(\\.\\d+){0,3}.apk"

    .line 635
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 636
    array-length v3, v0

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 637
    :goto_1
    array-length v6, v0

    if-ge v5, v6, :cond_5

    .line 638
    aget-object v6, v0, v5

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 642
    :cond_5
    :goto_2
    array-length v0, v3

    if-ge v4, v0, :cond_7

    .line 643
    aget-object v0, v3, v4

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 644
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 645
    aget-object v0, v3, v4

    const-string v5, ""

    const-string v6, "acdp_"

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v6, ".apk"

    .line 646
    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 647
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_6

    .line 648
    aget-object v0, v3, v4

    move-object v2, v0

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_7
    return-object v2
.end method

.method protected initResExit()V
    .locals 0

    return-void
.end method

.method protected initResRetry()V
    .locals 0

    return-void
.end method

.method protected initView()V
    .locals 10

    const v0, 0x7f0c005b

    .line 107
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->setContentView(I)V

    const v0, 0x7f090047

    .line 108
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f100052

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "3.0.106"

    .line 110
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getNewApkPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const v2, 0x7f09005d

    if-nez v1, :cond_0

    const v1, 0x7f09005c

    .line 112
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f100050

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    const-string v8, "apk"

    .line 113
    invoke-static {v8}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    aput-object v0, v7, v5

    invoke-static {v7}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v9

    .line 112
    invoke-virtual {p0, v4, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 115
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const v0, 0x7f09041d

    .line 118
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09005b

    .line 119
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public install(Ljava/lang/String;)V
    .locals 5

    const-string v0, "\u542f\u52a8\u5b89\u88c5"

    const-string v1, "\u51c6\u5907\u5b89\u88c5"

    .line 658
    :try_start_0
    invoke-static {p0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 659
    sget-object v2, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    sget-object v2, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 662
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 665
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x18

    const-string v4, "application/vnd.android.package-archive"

    if-lt v2, v3, :cond_0

    :try_start_1
    const-string v2, "com.yanhua.femv2.FileProvider"

    .line 667
    invoke-static {p0, v2, v1}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    .line 670
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 671
    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 673
    :cond_0
    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 676
    :goto_0
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 677
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x100

    .line 678
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 680
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "\u5b89\u88c5\u5931\u8d25"

    .line 681
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5931\u8d25\u539f\u56e0\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 683
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b89\u88c5\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method protected installCheck()Z
    .locals 2

    .line 688
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u67e5\u68c0\u5b89\u88c5"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 690
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 691
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.permission.REQUEST_INSTALL_PACKAGES"

    .line 692
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x101

    invoke-static {p0, v0, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 732
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0x102

    if-ne p2, p1, :cond_0

    .line 734
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getSaveApkFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->install(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09005b

    if-eq p1, v0, :cond_2

    const v0, 0x7f09005d

    if-eq p1, v0, :cond_1

    const v0, 0x7f09041d

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->finish()V

    goto :goto_0

    :cond_1
    const p1, 0x7f09005c

    .line 145
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 147
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->install(Ljava/lang/String;)V

    goto :goto_0

    .line 136
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isResAliyun()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 137
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->checkApkUpdate()V

    goto :goto_0

    :cond_3
    const-string p1, "Apk\u66f4\u65b0\u53ea\u652f\u6301\u963f\u91cc\u4e91\u670d\u52a1\u5668\u7684\u53d1\u5e03\u7248\u672c"

    .line 139
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 91
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 92
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 97
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 98
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onEndUpdateRes()V
    .locals 0

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/UpdateInfo;)V
    .locals 11
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 261
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v2, "onMainThread-UpdateInfo"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    .line 263
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getUpdateType()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const v7, 0x7f100589

    const/4 v8, 0x1

    if-eqz v1, :cond_11

    const/4 v9, -0x1

    if-eq v1, v8, :cond_b

    const/16 v2, 0x10

    if-eq v1, v2, :cond_8

    const/16 v2, 0x11

    if-eq v1, v2, :cond_0

    .line 395
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u672a\u77e5\u7684\u66f4\u65b0\u7c7b\u578b\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 351
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 352
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getErrorNumber()I

    move-result v1

    if-eq v9, v1, :cond_6

    .line 353
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getStatus()I

    move-result v1

    if-eqz v1, :cond_5

    if-eq v1, v8, :cond_4

    const/16 v2, 0xa

    if-eq v1, v2, :cond_3

    const/16 v0, 0x14

    if-eq v1, v0, :cond_1

    goto/16 :goto_1

    .line 371
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    const v0, 0x7f100584

    .line 372
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 373
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isResAliyun()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "temp"

    .line 374
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->clearDir(Ljava/lang/String;)V

    .line 376
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->deleteFirmwareBin()V

    .line 378
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onEndUpdateRes()V

    goto/16 :goto_1

    .line 357
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    const v2, 0x7f100102

    new-array v4, v8, [Ljava/lang/Object;

    .line 358
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFile()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    .line 357
    invoke-virtual {p0, v2, v4}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCurrentFile(Ljava/lang/String;)V

    .line 362
    :cond_4
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalPercent()I

    move-result v2

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFileIndex()I

    move-result v3

    .line 363
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalFileCount()I

    move-result v4

    .line 362
    invoke-virtual {v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setData(III)V

    .line 364
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingPercent()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setSubPercentage(I)V

    goto/16 :goto_1

    :cond_5
    const v0, 0x7f1005bd

    .line 368
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 385
    :cond_6
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 386
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 387
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "needUpdateApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_1

    .line 390
    :cond_7
    invoke-virtual {p0, v7}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto/16 :goto_1

    .line 333
    :cond_8
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    .line 334
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getErrorNumber()I

    move-result v1

    if-eq v9, v1, :cond_a

    .line 335
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 336
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 338
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->installCheck()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 339
    invoke-static {p0, v6}, Lcom/yanhua/femv2/support/WebViewHelper;->clearWebViewCache(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V

    .line 340
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getSaveApkFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->install(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 343
    :cond_9
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getPercent()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setPercentage(I)V

    goto/16 :goto_1

    .line 346
    :cond_a
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 347
    invoke-virtual {p0, v7}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto/16 :goto_1

    .line 300
    :cond_b
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissProcessDlg()V

    .line 301
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getErrorNumber()I

    move-result v1

    if-nez v1, :cond_10

    .line 302
    move-object v1, p1

    check-cast v1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->isHaveNewVersion()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 303
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v4, "0.0#"

    invoke-direct {v0, v4}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 304
    iget-wide v4, v1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->totalSize:J

    long-to-double v4, v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    mul-double v4, v4, v6

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    div-double/2addr v4, v6

    div-double/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    const v4, 0x7f100595

    .line 305
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->MainVersion:Ljava/lang/String;

    aput-object v6, v5, v3

    .line 307
    invoke-virtual {v1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->getUpdateNum()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v5, v8

    aput-object v0, v5, v2

    .line 305
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v2, 0x10

    const v0, 0x7f1003d8

    .line 309
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    .line 311
    invoke-virtual {v1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->getUpdateSize()J

    move-result-wide v7

    const/4 v9, 0x0

    move-object v0, p0

    move-wide v1, v2

    move-object v3, v5

    move-object v5, v6

    move-wide v6, v7

    move-object v8, v9

    .line 309
    invoke-virtual/range {v0 .. v8}, Lcom/yanhua/femv2/activity/UpdateActivity;->showAckForUpdateDlg2(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)V

    goto/16 :goto_1

    .line 316
    :cond_c
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getErrorNumber()I

    move-result v1

    if-eq v9, v1, :cond_e

    .line 317
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_d

    const v0, 0x7f1003e0

    .line 319
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 318
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 320
    :cond_d
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onNoUpdateRes()V

    goto/16 :goto_1

    .line 322
    :cond_e
    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v1, :cond_16

    .line 324
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 325
    invoke-virtual {p0, v7}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_f
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    .line 323
    :goto_0
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 328
    :cond_10
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_16

    .line 329
    invoke-virtual {p0, v7}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto/16 :goto_1

    .line 265
    :cond_11
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v9, "\u5f53\u524d\u7248\u672c:3.0.106"

    invoke-static {v1, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "apk-check\u8bf7\u6c42\u670d\u52a1\u5668\u8fd4\u56de\u7248\u672c\u4fe1\u606f:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissProcessDlg()V

    .line 268
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateInfo;->getErrorNumber()I

    move-result v1

    if-nez v1, :cond_15

    .line 269
    sget-object v1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v4, "apk-check:\u786e\u8ba4\u66f4\u65b0\u5bf9\u8bdd\u6846"

    invoke-static {v1, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->isHaveNewVersion()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 271
    instance-of v1, p0, Lcom/yanhua/femv2/activity/MainActivity;

    const-string v4, "3.0.106"

    const v5, 0x7f10058d

    const v6, 0x7f100054

    if-eqz v1, :cond_12

    .line 272
    move-object v1, p0

    check-cast v1, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/MainActivity;->isFront()Z

    move-result v7

    if-eqz v7, :cond_16

    .line 273
    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/MainActivity;->getCurrIndex()I

    move-result v1

    if-nez v1, :cond_16

    const-wide/16 v9, 0x11

    .line 274
    invoke-virtual {p0, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v4, v1, v3

    .line 276
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    .line 275
    invoke-virtual {p0, v5, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, v9

    move-object v3, v6

    move-object v6, v7

    .line 274
    invoke-virtual/range {v0 .. v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showAckForUpdateDlg(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_1

    .line 279
    :cond_12
    instance-of v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;

    if-eqz v1, :cond_13

    goto :goto_1

    :cond_13
    const-wide/16 v9, 0x11

    .line 282
    invoke-virtual {p0, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v4, v1, v3

    .line 284
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    .line 283
    invoke-virtual {p0, v5, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, v9

    move-object v3, v6

    move-object v6, v7

    .line 282
    invoke-virtual/range {v0 .. v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showAckForUpdateDlg(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_1

    .line 287
    :cond_14
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "apk-check:\u5df2\u7ecf\u662f\u6700\u65b0\u7248\u672c"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onNoUpdateApp()V

    .line 289
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_16

    const v0, 0x7f100053

    .line 290
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 293
    :cond_15
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "apk-check:\u5176\u5b83\u9519\u8bef"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onNoUpdateApp()V

    .line 295
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mIsUpdateOnly:Z

    if-nez v0, :cond_16

    .line 296
    invoke-virtual {p0, v7}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/yanhua/femv2/activity/UpdateActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    :cond_16
    :goto_1
    return-void
.end method

.method protected onNoUpdateApp()V
    .locals 0

    return-void
.end method

.method protected onNoUpdateRes()V
    .locals 0

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 757
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x101

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 760
    :cond_0
    array-length p1, p3

    if-lez p1, :cond_1

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_1

    .line 761
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->updateInfo:Lcom/yanhua/femv2/support/UpdateInfo;

    check-cast p1, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getSaveApkFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->install(Ljava/lang/String;)V

    goto :goto_0

    .line 763
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_2

    .line 764
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 p2, 0x102

    .line 765
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/UpdateActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 103
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onResume()V

    return-void
.end method

.method public progress(JIIILjava/lang/String;)V
    .locals 0

    .line 714
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p3, p4, p5}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setData(III)V

    return-void
.end method

.method protected showAckForUpdateDlg(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 462
    :try_start_0
    iget-object p5, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, p5}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 463
    new-instance p5, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p5, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 464
    invoke-virtual {p5, p4}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 465
    invoke-virtual {p5, p3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    if-nez p6, :cond_0

    const p3, 0x7f100583

    .line 466
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p6

    :cond_0
    const p3, 0x7f1000a4

    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5, p6, p3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 467
    invoke-virtual {p5, p1, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setId(J)V

    .line 468
    invoke-virtual {p5}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 469
    iput-object p5, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 471
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    .line 472
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    :goto_0
    return-void
.end method

.method protected showAckForUpdateDlg2(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)V
    .locals 1

    .line 496
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 497
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;-><init>(Landroid/content/Context;)V

    .line 498
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    .line 499
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    if-nez p8, :cond_0

    const p3, 0x7f100583

    .line 500
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p8

    :cond_0
    const p3, 0x7f1001be

    .line 501
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    const p4, 0x7f1000c7

    .line 502
    invoke-virtual {p0, p4}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p4

    .line 500
    invoke-virtual {v0, p8, p3, p4}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    .line 503
    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setId(J)V

    .line 504
    invoke-virtual {v0, p5}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->SetVersion(Ljava/util/List;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    .line 505
    invoke-virtual {v0, p6, p7}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setSize(J)J

    .line 506
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->show()V

    .line 507
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 509
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected showAckLoadApkDlg()V
    .locals 4

    .line 477
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 478
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    const/4 v1, 0x0

    const v2, 0x7f1000a4

    .line 479
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x1

    const v2, 0x7f1005a0

    .line 480
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x2

    const v2, 0x7f1005a2

    .line 481
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 483
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    const v2, 0x7f1005a1

    .line 484
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V

    const-wide/16 v2, 0x13

    .line 485
    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setId(J)V

    .line 486
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->show()V

    .line 487
    iput-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 489
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    .line 490
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    :goto_0
    return-void
.end method

.method protected showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V
    .locals 2

    .line 419
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissErrDlg()V

    .line 420
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10015e

    .line 421
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 422
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const p1, 0x7f100594

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 423
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 424
    invoke-virtual {v0, p2, p3}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setId(J)V

    .line 425
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 426
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mErrDialog:Landroid/app/Dialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 428
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected showGetFixResInfoDlg(JLjava/lang/String;)V
    .locals 3

    .line 213
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    sget-object p1, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "endTime:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 216
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p2, v0

    const p3, 0x7f1001da

    .line 217
    invoke-virtual {p0, p3, p2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 218
    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    const-wide/16 p2, 0x12

    .line 219
    invoke-virtual {p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setId(J)V

    const p2, 0x7f100004

    .line 220
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const p3, 0x7f1000a4

    .line 221
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 220
    invoke-virtual {p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object p2

    .line 221
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 222
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected showGetInitResInfoErrDlg()V
    .locals 3

    .line 205
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100242

    .line 206
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    const v1, 0x7f100165

    .line 207
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1003e1

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    const-wide/16 v1, -0x2

    .line 208
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setId(J)V

    .line 209
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 210
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected showLoadingDlg(Ljava/lang/String;II)V
    .locals 1

    .line 450
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 451
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    .line 452
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    .line 453
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCurrentFileViewVisibility(I)V

    .line 454
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setSubProgressBarVisibility(I)V

    .line 455
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 457
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected showProcessDlg()V
    .locals 2

    .line 432
    sget-object v0, Lcom/yanhua/femv2/activity/UpdateActivity;->TAG:Ljava/lang/String;

    const-string v1, "showProcessDlg"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    new-instance v0, Lcom/yanhua/femv2/activity/UpdateActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/UpdateActivity$1;-><init>(Lcom/yanhua/femv2/activity/UpdateActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public startUnzip(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 709
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity;->mLoadingDlg:Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    const p2, 0x7f100580

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    return-void
.end method

.method protected updateApk(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 2

    const v0, 0x7f10014a

    .line 248
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->showLoadingDlg(Ljava/lang/String;II)V

    .line 249
    invoke-static {p1}, Lcom/yanhua/femv2/support/Update;->updateApk(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    return-void
.end method

.method protected updateApkOurServer(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 2

    const v0, 0x7f10014a

    .line 252
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->showLoadingDlg(Ljava/lang/String;II)V

    .line 253
    invoke-static {p1}, Lcom/yanhua/femv2/support/Update;->updateApkOurServer(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    return-void
.end method

.method protected updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V
    .locals 2

    const v0, 0x7f1005a3

    .line 256
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->showLoadingDlg(Ljava/lang/String;II)V

    .line 257
    invoke-static {p1}, Lcom/yanhua/femv2/support/Update;->updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V

    return-void
.end method
