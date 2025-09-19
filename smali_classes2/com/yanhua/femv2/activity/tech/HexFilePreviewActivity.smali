.class public Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;
.super Lio/rong/imkit/RongBaseActivity;
.source "HexFilePreviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;
    }
.end annotation


# static fields
.field private static final DELETED:I = 0x3

.field private static final DOWNLOADED:I = 0x1

.field private static final DOWNLOADING:I = 0x2

.field private static final DOWNLOAD_CANCEL:I = 0x5

.field private static final DOWNLOAD_ERROR:I = 0x4

.field private static final DOWNLOAD_SUCCESS:I = 0x6

.field private static final NOT_DOWNLOAD:I = 0x0

.field private static final ON_CANCEL_CALLBACK:I = 0x66

.field private static final ON_ERROR_CALLBACK:I = 0x67

.field private static final ON_PROGRESS_CALLBACK:I = 0x65

.field private static final ON_SUCCESS_CALLBACK:I = 0x64

.field public static final REQUEST_CODE_ASK_PERMISSION_READ:I = 0x3e9

.field public static final REQUEST_CODE_ASK_PERMISSION_WRITE:I = 0x3e8


# instance fields
.field private mCancel:Landroid/view/View;

.field private mDownloadProgressTextView:Landroid/widget/TextView;

.field private mDownloadProgressView:Landroid/widget/LinearLayout;

.field private mFileButton:Landroid/widget/Button;

.field private mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

.field private mFileDownloadProgressBar:Landroid/widget/ProgressBar;

.field private mFileMessage:Lio/rong/message/FileMessage;

.field private mFileName:Ljava/lang/String;

.field private mFileNameView:Landroid/widget/TextView;

.field private mFileSize:J

.field private mFileSizeView:Landroid/widget/TextView;

.field private mFileTypeImage:Landroid/widget/ImageView;

.field private mMessage:Lio/rong/imlib/model/Message;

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


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/rong/imkit/RongBaseActivity;-><init>()V

    return-void
.end method

.method private downloadFile()V
    .locals 6

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 151
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-static {p0, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 153
    invoke-static {p0, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;)Z

    goto :goto_0

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 156
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    const v2, 0x7f1002a8

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-wide/16 v4, 0x0

    .line 159
    invoke-static {v4, v5}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v1, 0x1

    iget-wide v4, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSize:J

    .line 160
    invoke-static {v4, v5}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 158
    invoke-virtual {p0, v2, v3}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 157
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    const/4 v2, 0x0

    check-cast v2, Lio/rong/imlib/IRongCallback$IDownloadMediaMessageCallback;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->downloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/IRongCallback$IDownloadMediaMessageCallback;)V

    :goto_0
    return-void
.end method

.method private getFileDownloadInfo()V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 168
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 169
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x1

    iput v1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x3

    iput v1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    goto :goto_0

    .line 175
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x0

    iput v1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    .line 178
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->refreshDownloadState()V

    return-void
.end method

.method private initData()V
    .locals 3

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mToasts:Ljava/util/List;

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileName:Ljava/lang/String;

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileTypeImage:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileName:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/imkit/utils/FileTypeUtils;->fileTypeImageId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 86
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileNameView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSize:J

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    iget-wide v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSize:J

    invoke-static {v1, v2}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    new-instance v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;-><init>(Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mCancel:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method private initView()V
    .locals 4

    const v0, 0x7f0902f2

    .line 96
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileTypeImage:Landroid/widget/ImageView;

    const v0, 0x7f090305

    .line 97
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileNameView:Landroid/widget/TextView;

    const v0, 0x7f090306

    .line 98
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSizeView:Landroid/widget/TextView;

    const v0, 0x7f0902f0

    .line 99
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    const v1, 0x7f10025c

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0902f7

    .line 101
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    const v0, 0x7f090316

    .line 102
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mCancel:Landroid/view/View;

    const v0, 0x7f0902fb

    .line 103
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f0902fc

    .line 104
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    const v0, 0x7f090309

    .line 105
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f1002a6

    .line 106
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v0, v1, :cond_2

    .line 108
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mProgress:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 v3, 0x64

    if-ne v0, v3, :cond_1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mProgress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private openFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 144
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "FILENAME"

    .line 145
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "FILESAVEPATH"

    .line 146
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 147
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private refreshDownloadState()V
    .locals 8

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    const v1, 0x7f10025c

    const v2, 0x7f1002b6

    const/16 v3, 0x8

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 218
    :pswitch_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 220
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f1002bc

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 212
    :pswitch_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 213
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 214
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f1002b9

    .line 215
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 204
    :pswitch_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 205
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 206
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f1002ba

    .line 207
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 208
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 209
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mToasts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 201
    :pswitch_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 190
    :pswitch_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 192
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadProgressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    iget v1, v1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 193
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    long-to-double v0, v0

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    iget v2, v2, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->progress:I

    int-to-double v2, v2

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v5

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-long v0, v0

    .line 195
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mDownloadProgressTextView:Landroid/widget/TextView;

    const v3, 0x7f1002a8

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    .line 197
    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    const/4 v0, 0x1

    iget-wide v6, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileSize:J

    .line 198
    invoke-static {v6, v7}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v0

    .line 195
    invoke-virtual {p0, v3, v5}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 187
    :pswitch_5
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 184
    :pswitch_6
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 294
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileButton:Landroid/widget/Button;

    if-ne p1, v0, :cond_0

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    iget p1, p1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 135
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileName:Ljava/lang/String;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {v0}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->openFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 131
    :pswitch_1
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->downloadFile()V

    goto :goto_0

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mCancel:Landroid/view/View;

    if-ne p1, v0, :cond_1

    .line 138
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    const/4 v1, 0x0

    check-cast v1, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00fa

    .line 73
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->setContentView(I)V

    .line 74
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "FileMessage"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/message/FileMessage;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    .line 75
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Message"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    .line 76
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Progress"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mProgress:I

    .line 77
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->initView()V

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->initData()V

    .line 79
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getFileDownloadInfo()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 267
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 270
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mToasts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 272
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 273
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Toast;

    .line 274
    invoke-virtual {v1}, Landroid/widget/Toast;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 277
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 280
    :cond_0
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onDestroy()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$FileMessageEvent;)V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 228
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getCallBackType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 250
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v0, 0x4

    iput v0, p1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    .line 251
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->refreshDownloadState()V

    goto :goto_0

    .line 246
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v0, 0x5

    iput v0, p1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    .line 247
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->refreshDownloadState()V

    goto :goto_0

    .line 241
    :pswitch_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x2

    iput v1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    .line 242
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result p1

    iput p1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->progress:I

    .line 243
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->refreshDownloadState()V

    goto :goto_0

    .line 230
    :pswitch_3
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/FileMessage;

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileMessage:Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/message/FileMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 236
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->mFileDownloadInfo:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;

    const/4 v1, 0x6

    iput v1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->state:I

    .line 237
    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->path:Ljava/lang/String;

    .line 238
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->refreshDownloadState()V

    nop

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onResume()V
    .locals 0

    .line 258
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onResume()V

    .line 259
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;->getFileDownloadInfo()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 263
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onStop()V

    return-void
.end method
