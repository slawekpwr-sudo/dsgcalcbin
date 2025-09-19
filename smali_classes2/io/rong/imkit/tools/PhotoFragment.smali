.class public Lio/rong/imkit/tools/PhotoFragment;
.super Lio/rong/imkit/fragment/BaseFragment;
.source "PhotoFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/tools/PhotoFragment$ImageInfo;,
        Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;,
        Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;
    }
.end annotation


# static fields
.field private static final IMAGE_MESSAGE_COUNT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "PhotoFragment"


# instance fields
.field private isFirstTime:Z

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurrentImageMessage:Lio/rong/message/ImageMessage;

.field private mCurrentIndex:I

.field private mCurrentMessageId:I

.field private mDownloadListener:Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;

.field private mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

.field private mImageAdapter:Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;

.field private mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private mTargetId:Ljava/lang/String;

.field private mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/fragment/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mTargetId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentIndex:I

    .line 58
    iput-boolean v0, p0, Lio/rong/imkit/tools/PhotoFragment;->isFirstTime:Z

    .line 59
    new-instance v0, Lio/rong/imkit/tools/PhotoFragment$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/tools/PhotoFragment$1;-><init>(Lio/rong/imkit/tools/PhotoFragment;)V

    iput-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/tools/PhotoFragment;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentIndex:I

    return p0
.end method

.method static synthetic access$002(Lio/rong/imkit/tools/PhotoFragment;I)I
    .locals 0

    .line 46
    iput p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentIndex:I

    return p1
.end method

.method static synthetic access$100(Lio/rong/imkit/tools/PhotoFragment;)Lio/rong/imkit/plugin/image/HackyViewPager;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    return-object p0
.end method

.method static synthetic access$1100(Lio/rong/imkit/tools/PhotoFragment;)Lio/rong/imageloader/core/imageaware/ImageAware;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    return-object p0
.end method

.method static synthetic access$1102(Lio/rong/imkit/tools/PhotoFragment;Lio/rong/imageloader/core/imageaware/ImageAware;)Lio/rong/imageloader/core/imageaware/ImageAware;
    .locals 0

    .line 46
    iput-object p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mDownloadingImageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    return-object p1
.end method

.method static synthetic access$200(Lio/rong/imkit/tools/PhotoFragment;)Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mDownloadListener:Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/tools/PhotoFragment;)Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mImageAdapter:Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/tools/PhotoFragment;ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/tools/PhotoFragment;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    return-void
.end method

.method static synthetic access$700(Lio/rong/imkit/tools/PhotoFragment;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lio/rong/imkit/tools/PhotoFragment;->isFirstTime:Z

    return p0
.end method

.method static synthetic access$702(Lio/rong/imkit/tools/PhotoFragment;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lio/rong/imkit/tools/PhotoFragment;->isFirstTime:Z

    return p1
.end method

.method static synthetic access$800(Lio/rong/imkit/tools/PhotoFragment;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentMessageId:I

    return p0
.end method

.method static synthetic access$900(Lio/rong/imkit/tools/PhotoFragment;)Lio/rong/message/ImageMessage;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentImageMessage:Lio/rong/message/ImageMessage;

    return-object p0
.end method

.method private getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
    .locals 9

    .line 119
    iget-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mTargetId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/tools/PhotoFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/tools/PhotoFragment;->mTargetId:Ljava/lang/String;

    const/16 v6, 0xa

    new-instance v8, Lio/rong/imkit/tools/PhotoFragment$2;

    invoke-direct {v8, p0, p2}, Lio/rong/imkit/tools/PhotoFragment$2;-><init>(Lio/rong/imkit/tools/PhotoFragment;Lio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    const-string v4, "RC:ImgMsg"

    move v5, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v8}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;IILio/rong/imlib/RongCommonDefine$GetMessageDirection;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public initPhoto(Lio/rong/imlib/model/Message;Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 100
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/ImageMessage;

    iput-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentImageMessage:Lio/rong/message/ImageMessage;

    .line 101
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 102
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    iput v0, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentMessageId:I

    .line 103
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mTargetId:Ljava/lang/String;

    .line 104
    iput-object p2, p0, Lio/rong/imkit/tools/PhotoFragment;->mDownloadListener:Lio/rong/imkit/tools/PhotoFragment$PhotoDownloadListener;

    .line 105
    iget p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentMessageId:I

    if-gez p1, :cond_1

    const-string p1, "PhotoFragment"

    const-string p2, "The value of messageId is wrong!"

    .line 106
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 110
    :cond_1
    new-instance p1, Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;-><init>(Lio/rong/imkit/tools/PhotoFragment;Lio/rong/imkit/tools/PhotoFragment$1;)V

    iput-object p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mImageAdapter:Lio/rong/imkit/tools/PhotoFragment$ImageAdapter;

    const/4 p1, 0x1

    .line 111
    iput-boolean p1, p0, Lio/rong/imkit/tools/PhotoFragment;->isFirstTime:Z

    .line 112
    iget-object p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    iget-object p2, p0, Lio/rong/imkit/tools/PhotoFragment;->mPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, p2}, Lio/rong/imkit/plugin/image/HackyViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 114
    iget p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentMessageId:I

    sget-object p2, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-direct {p0, p1, p2}, Lio/rong/imkit/tools/PhotoFragment;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    .line 115
    iget p1, p0, Lio/rong/imkit/tools/PhotoFragment;->mCurrentMessageId:I

    sget-object p2, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->BEHIND:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-direct {p0, p1, p2}, Lio/rong/imkit/tools/PhotoFragment;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 87
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 92
    sget p3, Lio/rong/imkit/R$layout;->rc_fr_photo:I

    const/4 v0, 0x1

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 93
    sget p2, Lio/rong/imkit/R$id;->viewpager:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/plugin/image/HackyViewPager;

    iput-object p2, p0, Lio/rong/imkit/tools/PhotoFragment;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 189
    invoke-super {p0}, Lio/rong/imkit/fragment/BaseFragment;->onDestroy()V

    return-void
.end method

.method public onRestoreUI()V
    .locals 0

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 194
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/BaseFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 168
    invoke-super {p0, p1, p2}, Lio/rong/imkit/fragment/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method
