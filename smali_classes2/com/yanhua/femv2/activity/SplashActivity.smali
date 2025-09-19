.class public Lcom/yanhua/femv2/activity/SplashActivity;
.super Lcom/yanhua/femv2/activity/UpdateActivity;
.source "SplashActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;
.implements Lcom/yanhua/femv2/utils/FileUtils$FileCallback;


# static fields
.field public static final BIN_MD5_FILE:Ljava/lang/String; = "bin_md5_file.txt"

.field private static final DELAYED:I = 0x7d0

.field private static final EXIT_DLG_ID:J = -0x1L

.field public static final KEY_FIRST_IN:Ljava/lang/String; = "FIRST_IN"

.field public static final REQ_PERMISSION:I = 0x64

.field public static final RES_MD5_FILE:Ljava/lang/String; = "res_md5_file.txt"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field adimgdownloadtime:I

.field amagreen:Z

.field public authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

.field private binMd5:Ljava/lang/String;

.field private copyFileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentLanguage:Ljava/lang/String;

.field private fileSizeOrIndexTextView:Landroid/widget/TextView;

.field private index:I

.field private initFileSize:J

.field private inputStream:Ljava/io/InputStream;

.field isAdimgexist:Z

.field private isLoadFile:Z

.field isNeedDownloadadimg:Z

.field private isShowamagreenDialog:Z

.field private isTimetoStartMainActivity:Z

.field private loadingLayout:Landroid/widget/LinearLayout;

.field private loadingProgressBar:Landroid/widget/ProgressBar;

.field private mContext:Landroid/content/Context;

.field private mDialog:Landroid/app/Dialog;

.field private mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

.field private msgTextView:Landroid/widget/TextView;

.field private percentTextView:Landroid/widget/TextView;

.field private resMd5:Ljava/lang/String;

.field private totalSizeStr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 88
    const-class v0, Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;-><init>()V

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    const/4 v0, 0x0

    .line 111
    iput v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    const/4 v1, 0x0

    .line 113
    iput-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    .line 114
    iput-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->binMd5:Ljava/lang/String;

    .line 116
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isAdimgexist:Z

    .line 117
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->amagreen:Z

    .line 119
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isShowamagreenDialog:Z

    const/16 v1, 0xbb8

    .line 120
    iput v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->adimgdownloadtime:I

    .line 121
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isTimetoStartMainActivity:Z

    .line 991
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isNeedDownloadadimg:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->checkForUnzipResource()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startMainActivity()V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->fileSizeOrIndexTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/SplashActivity;)I
    .locals 0

    .line 87
    iget p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    return p0
.end method

.method static synthetic access$1108(Lcom/yanhua/femv2/activity/SplashActivity;)I
    .locals 2

    .line 87
    iget v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    return v0
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/SplashActivity;)Ljava/util/List;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/SplashActivity;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isLoadFile:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/activity/SplashActivity;)Ljava/lang/String;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->totalSizeStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->totalSizeStr:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/app/Dialog;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/activity/SplashActivity;ILjava/lang/String;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/SplashActivity;->setLoadingLayout(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startMMMActivity()V

    return-void
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/lang/String;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->downloadadimgfiles(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-object p0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 87
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/SplashActivity;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isTimetoStartMainActivity:Z

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isTimetoStartMainActivity:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingProgressBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->percentTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->msgTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/SplashActivity;)J
    .locals 2

    .line 87
    iget-wide v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->initFileSize:J

    return-wide v0
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/activity/SplashActivity;J)J
    .locals 0

    .line 87
    iput-wide p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->initFileSize:J

    return-wide p1
.end method

.method private checkForResUpdate()V
    .locals 13

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "CCDP_Web"

    .line 748
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v1, v5

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 749
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/String;

    const-string v3, "update"

    .line 751
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-array v2, v0, [Ljava/lang/String;

    aput-object v10, v2, v4

    const-string v3, "ver_down.txt"

    aput-object v3, v2, v5

    .line 752
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    aput-object v1, v3, v4

    .line 755
    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    aput-object v1, v3, v5

    const-string v1, "version.txt"

    aput-object v1, v3, v0

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 757
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 759
    invoke-static {v2}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result v9

    .line 760
    invoke-static {v12}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result v8

    if-le v9, v8, :cond_0

    .line 762
    iput v4, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    sub-int v1, v9, v8

    int-to-long v1, v1

    .line 763
    iput-wide v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->initFileSize:J

    .line 764
    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v1, 0x7f1003df

    new-array v2, v5, [Ljava/lang/Object;

    .line 765
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v0, v0, [Ljava/lang/Object;

    iget v6, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    .line 766
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v0, v4

    iget-wide v6, p0, Lcom/yanhua/femv2/activity/SplashActivity;->initFileSize:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v0, v5

    const-string v5, "%d/%d"

    invoke-static {v3, v5, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v4

    .line 765
    invoke-virtual {p0, v1, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->setLoadingLayout(ILjava/lang/String;)V

    .line 767
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$14;

    move-object v6, v1

    move-object v7, p0

    invoke-direct/range {v6 .. v12}, Lcom/yanhua/femv2/activity/SplashActivity$14;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 823
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startMainActivity()V

    goto :goto_0

    .line 826
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startMainActivity()V

    :goto_0
    return-void
.end method

.method private checkForUnzipResource()V
    .locals 14

    const-string v0, "res/%s"

    .line 900
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v5, "%s.zip"

    .line 901
    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "ATmatch"

    aput-object v7, v6, v4

    .line 902
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "CCDP_Web"

    .line 903
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 904
    invoke-static {v7}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/String;

    aput-object v6, v8, v4

    aput-object v1, v8, v2

    const/4 v1, 0x2

    const-string v6, "res_md5_file.txt"

    aput-object v6, v8, v1

    .line 905
    invoke-static {v8}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v8, v1, [Ljava/lang/String;

    aput-object v7, v8, v4

    const-string v7, "bin_md5_file.txt"

    aput-object v7, v8, v2

    .line 906
    invoke-static {v8}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "temp"

    .line 907
    invoke-static {v8}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v1, [Ljava/lang/String;

    aput-object v8, v9, v4

    const-string v10, "0.zip"

    aput-object v10, v9, v2

    .line 908
    invoke-static {v9}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v1, v1, [Ljava/lang/String;

    aput-object v8, v1, v4

    aput-object v5, v1, v2

    .line 909
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 914
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-array v10, v2, [Ljava/lang/Object;

    aput-object v3, v10, v4

    invoke-static {v0, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8}, Lcom/yanhua/femv2/utils/ToolsMD5;->getMd5(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    .line 915
    iget-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    const-wide/16 v10, -0x1

    const v12, 0x7f100451

    if-nez v8, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    aput-object v3, v0, v4

    .line 916
    invoke-virtual {p0, v12, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v10, v11, p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void

    .line 920
    :cond_0
    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 921
    iget-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    .line 923
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-array v13, v2, [Ljava/lang/Object;

    aput-object v5, v13, v4

    invoke-static {v0, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8}, Lcom/yanhua/femv2/utils/ToolsMD5;->getMd5(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity;->binMd5:Ljava/lang/String;

    .line 924
    iget-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity;->binMd5:Ljava/lang/String;

    if-nez v8, :cond_2

    new-array v0, v2, [Ljava/lang/Object;

    aput-object v5, v0, v4

    .line 925
    invoke-virtual {p0, v12, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v10, v11, p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void

    .line 929
    :cond_2
    invoke-static {v7}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 930
    iget-object v7, p0, Lcom/yanhua/femv2/activity/SplashActivity;->binMd5:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v2

    if-eqz v6, :cond_4

    .line 934
    iget-object v6, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_3

    .line 936
    iget-object v5, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 938
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    .line 940
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, p0}, Lcom/yanhua/femv2/utils/FileUtils;->copyFile(Ljava/io/InputStream;Ljava/io/File;Lcom/yanhua/femv2/utils/FileUtils$FileCallback;)V

    goto :goto_1

    .line 942
    :cond_4
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$18;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$18;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 951
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 952
    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->closeInputStream(Ljava/io/InputStream;)V

    .line 953
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 954
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$19;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$19;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method

.method private checkpermissioninstall()V
    .locals 4

    .line 832
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2

    .line 833
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-nez v0, :cond_0

    .line 835
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 836
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 v0, 0x2766

    .line 837
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 839
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->amagreen:Z

    if-nez v0, :cond_1

    .line 840
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showAgreementDialog()V

    goto :goto_0

    .line 843
    :cond_1
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 844
    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$15;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$15;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    iget v2, p0, Lcom/yanhua/femv2/activity/SplashActivity;->adimgdownloadtime:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_0

    .line 853
    :cond_2
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->amagreen:Z

    if-nez v0, :cond_3

    .line 854
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showAgreementDialog()V

    goto :goto_0

    .line 858
    :cond_3
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 859
    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$16;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$16;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    iget v2, p0, Lcom/yanhua/femv2/activity/SplashActivity;->adimgdownloadtime:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :goto_0
    return-void
.end method

.method private closeInputStream(Ljava/io/InputStream;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 667
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 669
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private dismissDlg()V
    .locals 1

    .line 700
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$13;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$13;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private downloadadimg()V
    .locals 4

    .line 994
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "position"

    const-string v2, "4"

    .line 995
    invoke-virtual {v0, v1, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 997
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "en"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "language"

    if-eqz v1, :cond_0

    .line 999
    invoke-virtual {v0, v3, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "https://usa.yhstore.net:9903/wx/ad/detail"

    goto :goto_0

    :cond_0
    const-string v1, "zh-CN"

    .line 1001
    invoke-virtual {v0, v3, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "https://china.yhstore.net:9903/wx/ad/detail"

    .line 1004
    :goto_0
    new-instance v2, Lcom/yanhua/femv2/activity/SplashActivity$20;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/SplashActivity$20;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-static {v1, v0, v2}, Lcom/yanhua/femv2/net/HttpHelper;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private downloadadimgfiles(Ljava/lang/String;)V
    .locals 3

    .line 1066
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data"

    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/adimg/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1067
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 1068
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1070
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1072
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$21;

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/activity/SplashActivity$21;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/io/File;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method

.method private initDirs()V
    .locals 3

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-initSaveDirs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 461
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 463
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    const-string v1, "app_logs"

    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/yanhua/log/FLog;->init(Ljava/util/concurrent/ExecutorService;Ljava/lang/String;)V

    .line 464
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2tcp/FileHelper;->deleteOneWeekBeforeLogs(Ljava/lang/String;)V

    const-string v0, "local_server_logs"

    .line 466
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setLogFilePath(Ljava/lang/String;)V

    const-string v0, "Diagnosis"

    .line 467
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 468
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setDataFilePath(Ljava/lang/String;)V

    .line 470
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 469
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getLocalServerRemoteResBasePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 471
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setRemoteDataFilePath(Ljava/lang/String;)V

    .line 473
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->startServer(I)V

    goto :goto_1

    .line 477
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u521d\u59cb\u5316\u6587\u4ef6\u76ee\u5f55\u5931\u8d25."

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f1000f6

    .line 478
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 479
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    :goto_1
    return-void
.end method

.method private initRes()V
    .locals 1

    const/4 v0, 0x0

    .line 451
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mIsUpdateOnly:Z

    .line 452
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->fixResGo()V

    return-void
.end method

.method private requstPermission()V
    .locals 17

    move-object/from16 v0, p0

    .line 198
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const v2, 0x7f1005be

    const/16 v3, 0x64

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x1e

    if-lt v1, v6, :cond_5

    const-string v7, "android.permission.REQUEST_INSTALL_PACKAGES"

    const-string v8, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v9, "android.permission.READ_CONTACTS"

    const-string v10, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v11, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v12, "android.permission.WRITE_SETTINGS"

    const-string v13, "android.permission.READ_PHONE_STATE"

    const-string v14, "android.permission.ACCESS_FINE_LOCATION"

    const-string v15, "android.permission.MANAGE_EXTERNAL_STORAGE"

    const-string v16, "android.permission.CAMERA"

    .line 205
    filled-new-array/range {v7 .. v16}, [Ljava/lang/String;

    move-result-object v1

    .line 217
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    .line 218
    :goto_0
    array-length v8, v1

    if-ge v7, v8, :cond_2

    .line 219
    aget-object v8, v1, v7

    .line 220
    invoke-virtual {v0, v8}, Lcom/yanhua/femv2/activity/SplashActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_0

    const/4 v9, 0x1

    goto :goto_1

    :cond_0
    const/4 v9, 0x0

    :goto_1
    if-nez v9, :cond_1

    .line 223
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    invoke-virtual {v0, v8}, Lcom/yanhua/femv2/activity/SplashActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 225
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 229
    :cond_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 230
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 231
    :goto_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v5, v2, :cond_3

    .line 232
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 235
    :cond_3
    invoke-static {v0, v1, v3}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 238
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    .line 239
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startInMain()V

    goto/16 :goto_6

    .line 241
    :cond_5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v1, v6, :cond_b

    const-string v7, "android.permission.REQUEST_INSTALL_PACKAGES"

    const-string v8, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v9, "android.permission.READ_CONTACTS"

    const-string v10, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v11, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v12, "android.permission.WRITE_SETTINGS"

    const-string v13, "android.permission.READ_PHONE_STATE"

    const-string v14, "android.permission.ACCESS_FINE_LOCATION"

    const-string v15, "android.permission.CAMERA"

    .line 242
    filled-new-array/range {v7 .. v15}, [Ljava/lang/String;

    move-result-object v1

    .line 253
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    .line 254
    :goto_3
    array-length v8, v1

    if-ge v7, v8, :cond_8

    .line 255
    aget-object v8, v1, v7

    .line 256
    invoke-virtual {v0, v8}, Lcom/yanhua/femv2/activity/SplashActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_6

    const/4 v9, 0x1

    goto :goto_4

    :cond_6
    const/4 v9, 0x0

    :goto_4
    if-nez v9, :cond_7

    .line 259
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    invoke-virtual {v0, v8}, Lcom/yanhua/femv2/activity/SplashActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 261
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 265
    :cond_8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_a

    .line 266
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 267
    :goto_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v5, v2, :cond_9

    .line 268
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 271
    :cond_9
    invoke-static {v0, v1, v3}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_6

    .line 274
    :cond_a
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    .line 275
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startInMain()V

    goto :goto_6

    .line 278
    :cond_b
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    .line 280
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startInMain()V

    :goto_6
    return-void
.end method

.method private setLoadingLayout(ILjava/lang/String;)V
    .locals 4

    .line 890
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 891
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 892
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->percentTextView:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v1

    const-string p1, "%d%%"

    invoke-static {v2, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 893
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->msgTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showAgreementDialog()V
    .locals 3

    .line 328
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isShowamagreenDialog:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 329
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isShowamagreenDialog:Z

    .line 334
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    .line 335
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10027b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    .line 336
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100279

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->setTvContent(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    .line 337
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10027c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/SplashActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/SplashActivity$4;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    .line 393
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10027a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/SplashActivity$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/SplashActivity$3;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->setNegativeButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    .line 402
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->create()Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->show()V

    :cond_0
    return-void
.end method

.method private startInMain()V
    .locals 2

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-startInMain"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 303
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->initDirs()V

    .line 304
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result v0

    if-nez v0, :cond_0

    .line 305
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$1;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 313
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$2;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 320
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_1

    .line 321
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->downloadadimg()V

    :cond_1
    :goto_0
    return-void
.end method

.method private startLanguageSetting()V
    .locals 2

    .line 696
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/ChangeLanguageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 697
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startMMMActivity()V
    .locals 1

    .line 417
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$5;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startMainActivity()V
    .locals 0

    .line 408
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->checkpermissioninstall()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 3

    .line 965
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attachBaseContext:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 966
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 2

    const-wide/16 v0, -0x1

    cmp-long p5, v0, p1

    if-nez p5, :cond_0

    .line 711
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->dismissErrDlg()V

    .line 712
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    return-void

    :cond_0
    const/16 p1, 0x10

    if-eq p3, p1, :cond_5

    const/16 p1, 0x11

    if-eq p3, p1, :cond_1

    goto :goto_0

    .line 725
    :cond_1
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "index:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p4, :cond_4

    const/4 p1, 0x1

    if-eq p4, p1, :cond_3

    const/4 p1, 0x2

    if-eq p4, p1, :cond_2

    goto :goto_0

    .line 735
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->dismissDlg()V

    .line 736
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->initRes()V

    goto :goto_0

    .line 732
    :cond_3
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startLanguageSetting()V

    goto :goto_0

    .line 728
    :cond_4
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->dismissDlg()V

    .line 729
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    goto :goto_0

    .line 717
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->dismissDlg()V

    if-nez p4, :cond_6

    .line 719
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    :cond_6
    :goto_0
    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 2

    const-wide/16 v0, -0x1

    .line 603
    invoke-virtual {p0, p1, v0, v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method

.method public finished()V
    .locals 8

    .line 567
    iget v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    .line 568
    iget v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "res_md5_file.txt"

    const-string v4, "CCDP_Web"

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-ge v0, v2, :cond_0

    new-array v0, v5, [Ljava/lang/String;

    .line 570
    invoke-static {v4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v7

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    aput-object v2, v0, v1

    aput-object v3, v0, v6

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 573
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->startUnzip(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/support/InitResource;->setInputPath(Ljava/lang/String;)V

    .line 575
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/InitResource;->setOutputPath(Ljava/lang/String;)V

    .line 576
    invoke-static {p0, p0}, Lcom/yanhua/femv2/support/InitResource;->unzipGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    goto :goto_2

    .line 578
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_1

    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "ATmatch"

    .line 580
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v7

    const-string v2, "bin_md5_file.txt"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->binMd5:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    new-array v0, v5, [Ljava/lang/String;

    .line 584
    invoke-static {v4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v7

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    aput-object v2, v0, v1

    aput-object v3, v0, v6

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->resMd5:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 587
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "FIRST_IN"

    invoke-virtual {v0, v1, v7}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 588
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "load_res"

    invoke-virtual {v0, v1, v7}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 589
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v7, v0, :cond_2

    .line 590
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 592
    :cond_2
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$9;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method

.method public getScreenInfo()V
    .locals 8

    .line 488
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-getScreenInfo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    const-string v0, "window"

    .line 489
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 490
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 491
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 492
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 493
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 494
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 495
    sget-object v2, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dev-width:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", dev-height:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v3, v0, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr v2, v3

    float-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 497
    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    add-double v4, v2, v0

    .line 498
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    const-string v6, "ScreenInfo"

    const/4 v7, 0x0

    .line 499
    invoke-virtual {p0, v6, v7}, Lcom/yanhua/femv2/activity/SplashActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    double-to-long v2, v2

    const-string v7, "x"

    .line 500
    invoke-interface {v6, v7, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z

    double-to-long v0, v0

    const-string v7, "y"

    .line 501
    invoke-interface {v6, v7, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z

    double-to-long v4, v4

    const-string v7, "diagonal"

    .line 502
    invoke-interface {v6, v7, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 503
    sget-object v4, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u521d\u59cb\u5316\u5c4f\u5e55X:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    sget-object v2, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u521d\u59cb\u5316\u5c4f\u5e55Y:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 871
    invoke-super {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, -0x1

    if-ne p2, p3, :cond_1

    const/16 p2, 0x2766

    if-ne p1, p2, :cond_1

    .line 873
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->amagreen:Z

    if-nez p1, :cond_0

    .line 874
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showAgreementDialog()V

    goto :goto_0

    .line 878
    :cond_0
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    .line 879
    new-instance p2, Lcom/yanhua/femv2/activity/SplashActivity$17;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/SplashActivity$17;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    iget p3, p0, Lcom/yanhua/femv2/activity/SplashActivity;->adimgdownloadtime:I

    int-to-long v0, p3

    invoke-virtual {p1, p2, v0, v1}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCopyFailed()V
    .locals 1

    .line 676
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 678
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 680
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 682
    iput-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    .line 684
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$12;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$12;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCopyFinish()V
    .locals 8

    const-string v0, "ATmatch"

    .line 643
    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    .line 644
    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity;->copyFileList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ge v1, v3, :cond_0

    .line 647
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v3, "res/%s.zip"

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v0, v5, v4

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    .line 648
    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    new-instance v3, Ljava/io/File;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "temp"

    .line 649
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    const-string v6, "%s.zip"

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v0, v7, v4

    .line 650
    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v2

    .line 648
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v3, p0}, Lcom/yanhua/femv2/utils/FileUtils;->copyFile(Ljava/io/InputStream;Ljava/io/File;Lcom/yanhua/femv2/utils/FileUtils$FileCallback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 652
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 653
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->closeInputStream(Ljava/io/InputStream;)V

    goto :goto_0

    .line 656
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->inputStream:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->closeInputStream(Ljava/io/InputStream;)V

    .line 657
    iput v4, p0, Lcom/yanhua/femv2/activity/SplashActivity;->index:I

    const/4 v0, 0x0

    .line 659
    invoke-virtual {p0, v0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->startUnzip(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    invoke-static {p0, p0}, Lcom/yanhua/femv2/support/InitResource;->unzipGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    :goto_0
    return-void
.end method

.method public onCopyPercentage(II)V
    .locals 0

    .line 628
    new-instance p2, Lcom/yanhua/femv2/activity/SplashActivity$11;

    invoke-direct {p2, p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity$11;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;I)V

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCopyStart(I)V
    .locals 1

    .line 608
    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$10;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity$10;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;I)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 125
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onCreate(Landroid/os/Bundle;)V

    .line 126
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    .line 127
    invoke-static {p1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->currentLanguage:Ljava/lang/String;

    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mIsUpdateOnly:Z

    .line 129
    iput-object p0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mContext:Landroid/content/Context;

    .line 130
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f53\u524d\u8bed\u8a00:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v1, "app\u7248\u672c\u7c7b\u578b:7"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v3, "\u662f\u5426\u662fDEBUG\u7248:false"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v4, "\u8d44\u6e90\u670d\u52a1\u5668IP:112.124.26.243"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v5, "\u8d44\u6e90\u670d\u52a1\u5668\u7aef\u53e3:8090"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v6, "\u6280\u5e08\u5708\u670d\u52a1\u5668IP:www.iccdp.com"

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v7, "\u6280\u5e08\u5708\u670d\u52a1\u5668\u7aef\u53e3:20080"

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v8, "\u5934\u50cf\u670d\u52a1\u5668\u7aef\u53e3:20080"

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v9, "\u8d44\u6e90\u670d\u52a1\u5668\u672c\u5730IP:192.168.1.37"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v10, "\u8d44\u6e90\u670d\u52a1\u5668\u672c\u5730IP:8091"

    invoke-static {v0, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v5}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v6}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v7}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v8}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v10}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u5b89\u88c5\u65f6\u95f4\uff1a2023-07-26 17:10:50"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    sget-object p1, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u6253\u5305\u65f6\u95f4\uff1a2023-07-26 17:10:50"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/high16 v0, 0x400000

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    return-void

    .line 160
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/yanhua/femv2/activity/SplashActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-onCreate"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    const p1, 0x7f0c0055

    .line 171
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->setContentView(I)V

    const p1, 0x7f090244

    .line 173
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingLayout:Landroid/widget/LinearLayout;

    const p1, 0x7f09026c

    .line 174
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->msgTextView:Landroid/widget/TextView;

    const p1, 0x7f0902d9

    .line 175
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->loadingProgressBar:Landroid/widget/ProgressBar;

    const p1, 0x7f0902a8

    .line 176
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->percentTextView:Landroid/widget/TextView;

    const p1, 0x7f09023e

    .line 177
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->fileSizeOrIndexTextView:Landroid/widget/TextView;

    .line 179
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 180
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const/4 v0, 0x0

    const-string v1, "is_login_from_member"

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 181
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->getScreenInfo()V

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "agreement_accepted"

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->amagreen:Z

    .line 185
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->requstPermission()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 190
    invoke-super {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onDestroy()V

    return-void
.end method

.method public onLanguageBtn(Landroid/view/View;)V
    .locals 0

    .line 693
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startLanguageSetting()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 293
    invoke-super {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 294
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    .line 295
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->startInMain()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3

    .line 1088
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "FIRST_IN"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1090
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isShowamagreenDialog:Z

    .line 1091
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SplashActivity;->showAgreementDialog()V

    .line 1093
    :cond_0
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public progress(JIIILjava/lang/String;)V
    .locals 7

    .line 546
    new-instance p6, Lcom/yanhua/femv2/activity/SplashActivity$8;

    move-object v0, p6

    move-object v1, p0

    move v2, p3

    move-wide v3, p1

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/activity/SplashActivity$8;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;IJII)V

    invoke-virtual {p0, p6}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refreshFileList(Ljava/lang/String;)Z
    .locals 4

    .line 973
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 977
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 981
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_3

    .line 982
    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".png"

    .line 983
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public startDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    .line 509
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isLoadFile:Z

    .line 510
    new-instance p1, Lcom/yanhua/femv2/activity/SplashActivity$6;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$6;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startUnzip(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    .line 526
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/SplashActivity;->isLoadFile:Z

    .line 527
    new-instance p1, Lcom/yanhua/femv2/activity/SplashActivity$7;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$7;-><init>(Lcom/yanhua/femv2/activity/SplashActivity;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
