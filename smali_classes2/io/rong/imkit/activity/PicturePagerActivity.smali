.class public Lio/rong/imkit/activity/PicturePagerActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "PicturePagerActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;,
        Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;
    }
.end annotation


# static fields
.field private static final IMAGE_MESSAGE_COUNT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "PicturePagerActivity"


# instance fields
.field private isFirstTime:Z

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurrentImageMessage:Lio/rong/message/ImageMessage;

.field private mCurrentIndex:I

.field private mCurrentMessageId:I

.field private mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

.field private mImageAdapter:Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

.field private mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private mTargetId:Ljava/lang/String;

.field private mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mTargetId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentIndex:I

    .line 65
    iput-boolean v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->isFirstTime:Z

    .line 67
    new-instance v0, Lio/rong/imkit/activity/PicturePagerActivity$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/activity/PicturePagerActivity$1;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;)V

    iput-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/activity/PicturePagerActivity;)I
    .locals 0

    .line 54
    iget p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentIndex:I

    return p0
.end method

.method static synthetic access$002(Lio/rong/imkit/activity/PicturePagerActivity;I)I
    .locals 0

    .line 54
    iput p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentIndex:I

    return p1
.end method

.method static synthetic access$100(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/plugin/image/HackyViewPager;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mImageAdapter:Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/activity/PicturePagerActivity;ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/activity/PicturePagerActivity;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    return-void
.end method

.method static synthetic access$600(Lio/rong/imkit/activity/PicturePagerActivity;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->isFirstTime:Z

    return p0
.end method

.method static synthetic access$602(Lio/rong/imkit/activity/PicturePagerActivity;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->isFirstTime:Z

    return p1
.end method

.method static synthetic access$700(Lio/rong/imkit/activity/PicturePagerActivity;)I
    .locals 0

    .line 54
    iget p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentMessageId:I

    return p0
.end method

.method static synthetic access$800(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/message/ImageMessage;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentImageMessage:Lio/rong/message/ImageMessage;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imageloader/core/imageaware/ImageAware;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    return-object p0
.end method

.method static synthetic access$902(Lio/rong/imkit/activity/PicturePagerActivity;Lio/rong/imageloader/core/imageaware/ImageAware;)Lio/rong/imageloader/core/imageaware/ImageAware;
    .locals 0

    .line 54
    iput-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    return-object p1
.end method

.method private getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
    .locals 9

    .line 112
    iget-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mTargetId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mTargetId:Ljava/lang/String;

    const/16 v6, 0xa

    new-instance v8, Lio/rong/imkit/activity/PicturePagerActivity$2;

    invoke-direct {v8, p0, p2}, Lio/rong/imkit/activity/PicturePagerActivity$2;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;Lio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    const-string v4, "RC:ImgMsg"

    move v5, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v8}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;IILio/rong/imlib/RongCommonDefine$GetMessageDirection;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 94
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 95
    sget p1, Lio/rong/imkit/R$layout;->rc_fr_photo:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/PicturePagerActivity;->setContentView(I)V

    .line 96
    invoke-virtual {p0}, Lio/rong/imkit/activity/PicturePagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "message"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    .line 97
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/ImageMessage;

    iput-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentImageMessage:Lio/rong/message/ImageMessage;

    .line 98
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 99
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    iput v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentMessageId:I

    .line 100
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mTargetId:Ljava/lang/String;

    .line 102
    sget p1, Lio/rong/imkit/R$id;->viewpager:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/PicturePagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/HackyViewPager;

    iput-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    .line 103
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    iget-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/HackyViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 104
    new-instance p1, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;Lio/rong/imkit/activity/PicturePagerActivity$1;)V

    iput-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mImageAdapter:Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->isFirstTime:Z

    .line 107
    iget p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentMessageId:I

    sget-object v0, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-direct {p0, p1, v0}, Lio/rong/imkit/activity/PicturePagerActivity;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    .line 108
    iget p1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentMessageId:I

    sget-object v0, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->BEHIND:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-direct {p0, p1, v0}, Lio/rong/imkit/activity/PicturePagerActivity;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 169
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onDestroy()V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 186
    iget-object v0, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mImageAdapter:Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    iget v1, p0, Lio/rong/imkit/activity/PicturePagerActivity;->mCurrentIndex:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;->getImageInfo(I)Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 188
    invoke-virtual {v0}, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;->getThumbUri()Landroid/net/Uri;

    move-result-object v2

    .line 189
    invoke-virtual {v0}, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;->getLargeImageUri()Landroid/net/Uri;

    move-result-object v0

    .line 190
    invoke-virtual {p0, p1, v2, v0}, Lio/rong/imkit/activity/PicturePagerActivity;->onPictureLongClick(Landroid/view/View;Landroid/net/Uri;Landroid/net/Uri;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    if-eqz v0, :cond_3

    .line 194
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "http"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "https"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 197
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    .line 195
    :cond_2
    :goto_0
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imageloader/core/ImageLoader;->getDiskCache()Lio/rong/imageloader/cache/disc/DiskCache;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lio/rong/imageloader/cache/disc/DiskCache;->get(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :goto_1
    new-array v0, v1, [Ljava/lang/String;

    .line 201
    sget v3, Lio/rong/imkit/R$string;->rc_save_picture:I

    invoke-virtual {p0, v3}, Lio/rong/imkit/activity/PicturePagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, p1

    .line 202
    invoke-static {p0, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/activity/PicturePagerActivity$3;

    invoke-direct {v0, p0, v2}, Lio/rong/imkit/activity/PicturePagerActivity$3;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;Ljava/io/File;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    goto :goto_2

    :cond_3
    return p1

    :cond_4
    :goto_2
    return v1
.end method

.method protected onPause()V
    .locals 0

    .line 161
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onPause()V

    return-void
.end method

.method public onPictureLongClick(Landroid/view/View;Landroid/net/Uri;Landroid/net/Uri;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
