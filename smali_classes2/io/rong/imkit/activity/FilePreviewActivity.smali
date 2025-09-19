.class public Lio/rong/imkit/activity/FilePreviewActivity;
.super Lio/rong/imkit/RongBaseActivity;
.source "FilePreviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;,
        Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;,
        Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;
    }
.end annotation


# static fields
.field private static final APK_FILE:Ljava/lang/String; = ".apk"

.field public static final DELETED:I = 0x3

.field public static final DOWNLOADED:I = 0x1

.field public static final DOWNLOADING:I = 0x2

.field public static final DOWNLOAD_CANCEL:I = 0x5

.field public static final DOWNLOAD_ERROR:I = 0x4

.field public static final DOWNLOAD_PAUSE:I = 0x7

.field public static final DOWNLOAD_SUCCESS:I = 0x6

.field public static final NOT_DOWNLOAD:I = 0x0

.field public static final ON_CANCEL_CALLBACK:I = 0x66

.field public static final ON_ERROR_CALLBACK:I = 0x67

.field public static final ON_PROGRESS_CALLBACK:I = 0x65

.field public static final ON_SUCCESS_CALLBACK:I = 0x64

.field public static final REQUEST_CODE_PERMISSION:I = 0x68

.field private static final TXT_FILE:Ljava/lang/String; = ".txt"


# instance fields
.field private MAX_PROGRESS:I

.field private contentContainer:Landroid/widget/FrameLayout;

.field private downloadedFileLength:J

.field private info:Lio/rong/imlib/model/FileInfo;

.field protected mCancel:Landroid/view/View;

.field protected mDownloadProgressTextView:Landroid/widget/TextView;

.field private mDownloadProgressView:Landroid/widget/LinearLayout;

.field private mFileButton:Landroid/widget/Button;

.field protected mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

.field private mFileDownloadProgressBar:Landroid/widget/ProgressBar;

.field protected mFileMessage:Lio/rong/message/FileMessage;

.field private mFileName:Ljava/lang/String;

.field private mFileNameView:Landroid/widget/TextView;

.field private mFileSize:J

.field private mFileSizeView:Landroid/widget/TextView;

.field private mFileTypeImage:Landroid/widget/ImageView;

.field protected mMessage:Lio/rong/imlib/model/Message;

.field private mProgress:I

.field private mToasts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/Toast;",
            ">;"
        }
    .end annotation
.end field

.field private pausedPath:Ljava/lang/String;

.field private supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/RongBaseActivity;-><init>()V

    .line 84
    sget-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    const/16 v0, 0x2710

    .line 87
    iput v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->MAX_PROGRESS:I

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/activity/FilePreviewActivity;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    return-object p0
.end method

.method static synthetic access$002(Lio/rong/imkit/activity/FilePreviewActivity;Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;
    .locals 0

    .line 46
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    return-object p1
.end method

.method static synthetic access$100(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->setViewStatus()V

    return-void
.end method

.method static synthetic access$1000(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->setViewStatusForResumeTransfer()V

    return-void
.end method

.method static synthetic access$1100(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfoForResumeTransfer()V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfo()V

    return-void
.end method

.method static synthetic access$300(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfoInSubThread()V

    return-void
.end method

.method static synthetic access$400(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->downloadFile()V

    return-void
.end method

.method static synthetic access$500(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->titleContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->titleContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->titleContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$802(Lio/rong/imkit/activity/FilePreviewActivity;Lio/rong/imlib/model/FileInfo;)Lio/rong/imlib/model/FileInfo;
    .locals 0

    .line 46
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    return-object p1
.end method

.method static synthetic access$900(Lio/rong/imkit/activity/FilePreviewActivity;)Lio/rong/imlib/model/FileInfo;
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileInfo()Lio/rong/imlib/model/FileInfo;

    move-result-object p0

    return-object p0
.end method

.method private downloadFile()V
    .locals 12

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 328
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-static {p0, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x68

    .line 330
    invoke-static {p0, v0, v1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)Z

    return-void

    .line 333
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x2

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 334
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v2, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    const/4 v3, 0x1

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-ne v0, v2, :cond_2

    .line 335
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v6, Lio/rong/imkit/R$string;->rc_cancel:I

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 336
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mCancel:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 337
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 338
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 339
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileInfo()Lio/rong/imlib/model/FileInfo;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    .line 340
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    if-eqz v0, :cond_1

    .line 341
    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v6

    iput-wide v6, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    goto :goto_0

    .line 343
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v6

    long-to-double v6, v6

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v8, v0

    const-wide v10, 0x40c3880000000000L    # 10000.0

    div-double/2addr v8, v10

    mul-double v6, v6, v8

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    double-to-long v6, v6

    iput-wide v6, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    .line 345
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    sget v2, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_tv:I

    new-array v1, v1, [Ljava/lang/Object;

    iget-wide v6, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    invoke-static {v6, v7}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v5

    iget-wide v4, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v4, v5}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    invoke-virtual {p0, v2, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 347
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 348
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 349
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    sget v2, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_tv:I

    new-array v1, v1, [Ljava/lang/Object;

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v5

    iget-wide v4, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v4, v5}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    invoke-virtual {p0, v2, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    :goto_1
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->downloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/IRongCallback$IDownloadMediaMessageCallback;)V

    return-void
.end method

.method private getFileDownloadInfo()V
    .locals 3

    .line 355
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 356
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 358
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 360
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x1

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 362
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x3

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 366
    :cond_1
    iget v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mProgress:I

    if-lez v0, :cond_2

    const/16 v1, 0x64

    if-ge v0, v1, :cond_2

    .line 367
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v2, 0x2

    iput v2, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 368
    iput v0, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    goto :goto_0

    .line 370
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x0

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 373
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    return-void
.end method

.method private getFileDownloadInfoForResumeTransfer()V
    .locals 6

    .line 377
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x7

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 378
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 380
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 381
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    const/4 v5, 0x3

    if-nez v0, :cond_1

    .line 382
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v2, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto/16 :goto_0

    .line 385
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v5, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto/16 :goto_0

    .line 388
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 389
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->isStop()Z

    move-result v0

    if-ne v0, v2, :cond_2

    .line 390
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v3, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 392
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->isDownLoading()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 393
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-virtual {v0, v2}, Lio/rong/imlib/RongIMClient;->isFileDownloading(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 394
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 396
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v3, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 400
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->pausedPath:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/common/FileUtils;->removeFile(Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v5, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 406
    :cond_5
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    if-eqz v0, :cond_8

    .line 407
    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->isStop()Z

    move-result v0

    if-ne v0, v2, :cond_6

    .line 408
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v3, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 410
    :cond_6
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->isDownLoading()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 411
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-virtual {v0, v2}, Lio/rong/imlib/RongIMClient;->isFileDownloading(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 412
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 414
    :cond_7
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v3, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 418
    :cond_8
    iget v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mProgress:I

    if-lez v0, :cond_9

    const/16 v2, 0x2710

    if-ge v0, v2, :cond_9

    .line 419
    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v1, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 420
    iput v0, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    goto :goto_0

    .line 422
    :cond_9
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x0

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 426
    :cond_a
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    return-void
.end method

.method private getFileDownloadInfoInSubThread()V
    .locals 2

    .line 569
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/rong/imkit/activity/FilePreviewActivity$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/activity/FilePreviewActivity$3;-><init>(Lio/rong/imkit/activity/FilePreviewActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 581
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private getFileInfo()Lio/rong/imlib/model/FileInfo;
    .locals 3

    const/4 v0, 0x0

    .line 587
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->pausedPath:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/common/FileUtils;->getStringFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 588
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 589
    invoke-direct {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileInfoFromJsonString(Ljava/lang/String;)Lio/rong/imlib/model/FileInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 592
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method private getFileInfoFromJsonString(Ljava/lang/String;)Lio/rong/imlib/model/FileInfo;
    .locals 4

    .line 653
    new-instance v0, Lio/rong/imlib/model/FileInfo;

    invoke-direct {v0}, Lio/rong/imlib/model/FileInfo;-><init>()V

    .line 655
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "filename"

    .line 656
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setFileName(Ljava/lang/String;)V

    const-string p1, "url"

    .line 657
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setUrl(Ljava/lang/String;)V

    const-string p1, "length"

    .line 658
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/model/FileInfo;->setLength(J)V

    const-string p1, "finish"

    .line 659
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/model/FileInfo;->setFinished(J)V

    const-string p1, "isStop"

    const/4 v2, 0x0

    .line 660
    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setStop(Z)V

    const-string p1, "isDownLoading"

    .line 661
    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 663
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private getFileMessageStatus()V
    .locals 3

    .line 104
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getFileUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 106
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    invoke-static {p0, v1}, Lio/rong/common/FileUtils;->getTempFilePath(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->pausedPath:Ljava/lang/String;

    .line 108
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    new-instance v2, Lio/rong/imkit/activity/FilePreviewActivity$1;

    invoke-direct {v2, p0}, Lio/rong/imkit/activity/FilePreviewActivity$1;-><init>(Lio/rong/imkit/activity/FilePreviewActivity;)V

    invoke-virtual {v1, v0, v2}, Lio/rong/imkit/RongIM;->supportResumeBrokenTransfer(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    .line 127
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->setViewStatus()V

    .line 128
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfo()V

    :goto_0
    return-void
.end method

.method private initData()V
    .locals 3

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mToasts:Ljava/util/List;

    .line 141
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileName:Ljava/lang/String;

    .line 142
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileTypeImage:Landroid/widget/ImageView;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileName:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/imkit/utils/FileTypeUtils;->fileTypeImageId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 143
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileNameView:Landroid/widget/TextView;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    .line 145
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    new-instance v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    invoke-direct {v0, p0}, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;-><init>(Lio/rong/imkit/activity/FilePreviewActivity;)V

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    .line 147
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mCancel:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 153
    sget v0, Lio/rong/imkit/R$id;->rc_ac_ll_content_container:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->contentContainer:Landroid/widget/FrameLayout;

    .line 154
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_ac_file_preview_content:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 155
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->contentContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 156
    sget v0, Lio/rong/imkit/R$id;->rc_ac_iv_file_type_image:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileTypeImage:Landroid/widget/ImageView;

    .line 157
    sget v0, Lio/rong/imkit/R$id;->rc_ac_tv_file_name:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileNameView:Landroid/widget/TextView;

    .line 158
    sget v0, Lio/rong/imkit/R$id;->rc_ac_tv_file_size:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    .line 159
    sget v0, Lio/rong/imkit/R$id;->rc_ac_btn_download_button:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    .line 160
    sget v0, Lio/rong/imkit/R$id;->rc_ac_ll_progress_view:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    .line 161
    sget v0, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mCancel:Landroid/view/View;

    .line 162
    sget v0, Lio/rong/imkit/R$id;->rc_ac_pb_download_progress:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    .line 163
    sget v0, Lio/rong/imkit/R$id;->rc_ac_tv_download_progress:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    .line 164
    sget v0, Lio/rong/imkit/R$id;->rc_action_bar_title:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 165
    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_preview:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 166
    new-instance v0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;

    invoke-direct {v0, p0}, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;-><init>(Lio/rong/imkit/activity/FilePreviewActivity;)V

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->onCreateActionbar(Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;)V

    return-void
.end method

.method private setViewStatus()V
    .locals 4

    .line 170
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v0, v1, :cond_2

    .line 171
    iget v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mProgress:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_0

    .line 172
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 173
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 v3, 0x64

    if-ne v0, v3, :cond_1

    .line 175
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 178
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 179
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 180
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mProgress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setViewStatusForResumeTransfer()V
    .locals 2

    .line 186
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->MAX_PROGRESS:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 187
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 188
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 189
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mCancel:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private startToDownload()V
    .locals 3

    .line 248
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->resetMediaMessageLocalPath()V

    .line 249
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->NETWORK_UNAVAILABLE:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    if-ne v0, v1, :cond_0

    .line 250
    sget v0, Lio/rong/imkit/R$string;->rc_notice_network_unavailable:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 253
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SET:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne v0, v1, :cond_1

    .line 254
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getFileUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 255
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    new-instance v2, Lio/rong/imkit/activity/FilePreviewActivity$2;

    invoke-direct {v2, p0}, Lio/rong/imkit/activity/FilePreviewActivity$2;-><init>(Lio/rong/imkit/activity/FilePreviewActivity;)V

    invoke-virtual {v1, v0, v2}, Lio/rong/imkit/RongIM;->supportResumeBrokenTransfer(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    .line 274
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 278
    :cond_2
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->downloadFile()V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public getMessage()Lio/rong/imlib/model/Message;
    .locals 1

    .line 622
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 194
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_3

    .line 195
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget p1, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x7

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    .line 226
    :pswitch_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object p1

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->NETWORK_UNAVAILABLE:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    if-ne p1, v1, :cond_0

    .line 227
    sget p1, Lio/rong/imkit/R$string;->rc_notice_network_unavailable:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 230
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne p1, v1, :cond_4

    .line 231
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v0, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 232
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->downloadFile()V

    .line 233
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_cancel:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 212
    :pswitch_1
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v4, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne p1, v4, :cond_4

    .line 213
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v3, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 214
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v3, v1}, Lio/rong/imkit/RongIM;->pauseDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 215
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileInfo()Lio/rong/imlib/model/FileInfo;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    .line 216
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    if-eqz p1, :cond_1

    .line 217
    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v3

    iput-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    goto :goto_0

    .line 219
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v3

    long-to-double v3, v3

    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget p1, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v5, p1

    const-wide v7, 0x40c3880000000000L    # 10000.0

    div-double/2addr v5, v7

    mul-double v3, v3, v5

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    double-to-long v3, v3

    iput-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    .line 221
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_pause:I

    new-array v0, v0, [Ljava/lang/Object;

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x1

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-virtual {p0, v1, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_download_resume:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 204
    :pswitch_2
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object p1

    .line 205
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 207
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 209
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileName:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->openFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 200
    :pswitch_3
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->startToDownload()V

    goto :goto_1

    .line 238
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mCancel:Landroid/view/View;

    if-ne p1, v0, :cond_4

    .line 239
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget p1, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_4

    .line 240
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iput v0, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 241
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    .line 242
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    :cond_4
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 92
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    sget p1, Lio/rong/imkit/R$layout;->rc_ac_file_download:I

    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->setContentView(I)V

    .line 94
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "FileMessage"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/message/FileMessage;

    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    .line 95
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Message"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    .line 96
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Progress"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mProgress:I

    .line 98
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->initView()V

    .line 99
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->initData()V

    .line 100
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileMessageStatus()V

    return-void
.end method

.method protected onCreateActionbar(Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;)V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 604
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 606
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mToasts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Toast;

    .line 607
    invoke-virtual {v1}, Landroid/widget/Toast;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 610
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 612
    :cond_0
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onDestroy()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$FileMessageEvent;)V
    .locals 3

    .line 512
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 513
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getCallBackType()I

    move-result v0

    const/16 v1, 0x64

    const/4 v2, 0x5

    if-eq v0, v1, :cond_2

    const/16 v1, 0x65

    if-eq v0, v1, :cond_1

    const/16 p1, 0x67

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 534
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget p1, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    if-eq p1, v2, :cond_4

    .line 535
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v0, 0x4

    iput v0, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 536
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    goto :goto_0

    .line 526
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_4

    .line 528
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x2

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 529
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result p1

    iput p1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    .line 530
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    goto :goto_0

    .line 515
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    if-eq v0, v2, :cond_4

    .line 516
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 518
    :cond_3
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/FileMessage;

    .line 519
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/message/FileMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 520
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x6

    iput v1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 521
    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->path:Ljava/lang/String;

    .line 522
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    nop

    :cond_4
    :goto_0
    return-void
.end method

.method protected onRestart()V
    .locals 1

    .line 563
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onRestart()V

    .line 564
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    invoke-static {p0, v0}, Lio/rong/common/FileUtils;->getTempFilePath(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->pausedPath:Ljava/lang/String;

    .line 565
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfoInSubThread()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 558
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 599
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onStop()V

    return-void
.end method

.method public openFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 293
    invoke-virtual {p0, p2}, Lio/rong/imkit/activity/FilePreviewActivity;->openInsidePreview(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 294
    invoke-static {p1, p2}, Lio/rong/imkit/utils/FileTypeUtils;->getOpenFileIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 297
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 298
    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 300
    :cond_0
    sget p1, Lio/rong/imkit/R$string;->rc_ac_file_preview_can_not_open_file:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 303
    :catch_0
    sget p1, Lio/rong/imkit/R$string;->rc_ac_file_preview_can_not_open_file:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected openInsidePreview(Ljava/lang/String;)Z
    .locals 4

    const-string v0, ".txt"

    .line 309
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 310
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 311
    invoke-virtual {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "url"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 313
    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_0
    const-string v0, ".apk"

    .line 315
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 316
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 317
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 318
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 319
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 320
    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected refreshDownloadState()V
    .locals 15

    .line 430
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const-wide/16 v1, 0x2710

    const-wide v3, 0x40c3880000000000L    # 10000.0

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    const/4 v7, 0x1

    const/4 v8, 0x2

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    const/16 v11, 0x8

    const/4 v12, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 496
    :pswitch_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 497
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    if-eqz v0, :cond_0

    .line 498
    iget-object v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v4

    mul-long v4, v4, v1

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v0

    div-long/2addr v4, v0

    long-to-int v0, v4

    iput v0, v3, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    .line 499
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    goto :goto_0

    .line 501
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    long-to-double v0, v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v2, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    mul-double v0, v0, v2

    add-double/2addr v0, v9

    double-to-long v0, v0

    iput-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    .line 503
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 504
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_pause:I

    new-array v2, v8, [Ljava/lang/Object;

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v12

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-virtual {p0, v1, v2}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_download_resume:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 454
    :pswitch_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 455
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 456
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_open_file_btn:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 457
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_downloaded:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget-object v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_2

    .line 484
    :pswitch_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 485
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v12}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 486
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 487
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_begin_download:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 488
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 489
    sget v0, Lio/rong/imkit/R$string;->rc_ac_file_preview_download_cancel:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_2

    .line 461
    :pswitch_3
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v5, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne v0, v5, :cond_2

    .line 462
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 463
    invoke-direct {p0}, Lio/rong/imkit/activity/FilePreviewActivity;->getFileInfo()Lio/rong/imlib/model/FileInfo;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    .line 464
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    if-eqz v0, :cond_1

    .line 465
    iget-object v5, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v13

    mul-long v13, v13, v1

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v0

    div-long/2addr v13, v0

    long-to-int v0, v13

    iput v0, v5, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    .line 467
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 468
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    long-to-double v0, v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v2, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v5, v2

    div-double/2addr v5, v3

    mul-double v0, v0, v5

    add-double/2addr v0, v9

    double-to-long v0, v0

    .line 469
    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    sget v3, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_pause:I

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v12

    iget-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v7

    invoke-virtual {p0, v3, v4}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_download_resume:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 472
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 473
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 474
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_begin_download:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 477
    :goto_1
    sget v0, Lio/rong/imkit/R$string;->rc_ac_file_preview_download_error:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 478
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_3

    .line 479
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 481
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mToasts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 492
    :pswitch_4
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_begin_download:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 435
    :pswitch_5
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->supportResumeTransfer:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    sget-object v1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne v0, v1, :cond_4

    .line 436
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 437
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 438
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    long-to-double v0, v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v2, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v5, v2

    div-double/2addr v5, v3

    mul-double v0, v0, v5

    add-double/2addr v0, v9

    double-to-long v0, v0

    iput-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    .line 439
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_tv:I

    new-array v2, v8, [Ljava/lang/Object;

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->downloadedFileLength:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v12

    iget-wide v3, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v3, v4}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-virtual {p0, v1, v2}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 441
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_cancel:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 443
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v11}, Landroid/widget/Button;->setVisibility(I)V

    .line 444
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 445
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 446
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    long-to-double v0, v0

    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v2, v2, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    mul-double v0, v0, v2

    add-double/2addr v0, v9

    double-to-long v0, v0

    .line 447
    iget-object v2, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    sget v3, Lio/rong/imkit/R$string;->rc_ac_file_download_progress_tv:I

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v12

    iget-wide v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileSize:J

    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v7

    invoke-virtual {p0, v3, v4}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 451
    :pswitch_6
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_download_open_file_btn:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 432
    :pswitch_7
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileButton:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_ac_file_preview_begin_download:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected resetMediaMessageLocalPath()V
    .locals 2

    .line 284
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/FileMessage;

    .line 285
    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 286
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/FileMessage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/message/FileMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 287
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0, v1}, Lio/rong/message/FileMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 288
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public setContentView(I)V
    .locals 2

    .line 134
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->contentContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 135
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 136
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity;->contentContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method
