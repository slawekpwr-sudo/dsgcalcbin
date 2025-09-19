.class public Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;
.super Lio/rong/imkit/widget/provider/FileMessageItemProvider;
.source "FileMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lio/rong/message/FileMessage;
    showProgress = false
    showReadState = true
.end annotation


# static fields
.field static isFriend:Z


# instance fields
.field private final DOWNLOADED:I

.field private final UNDOWNLOAD:I

.field private groupInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation
.end field

.field private infos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mFriendListAddapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

.field private mFriendListDialog:Landroid/app/Dialog;

.field private mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupListAdapter;

.field private mLoadDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;-><init>()V

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->DOWNLOADED:I

    const/4 v0, 0x1

    .line 67
    iput v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->UNDOWNLOAD:I

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Ljava/util/List;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->groupInfoList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->groupInfoList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Lcom/yanhua/femv2/adapter/GroupListAdapter;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupListAdapter;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lcom/yanhua/femv2/adapter/GroupListAdapter;)Lcom/yanhua/femv2/adapter/GroupListAdapter;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mGroupListAdapter:Lcom/yanhua/femv2/adapter/GroupListAdapter;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->showLoadingDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->closeLoadingDialog()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/app/Dialog;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private closeLoadingDialog()V
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 605
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 606
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private getFileDownloadInfo(Lio/rong/message/FileMessage;)I
    .locals 2

    .line 340
    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 341
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lio/rong/message/FileMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 342
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    return v1
.end method

.method private showFriendListDialog(Lio/rong/message/FileMessage;)V
    .locals 7

    const/4 v0, 0x1

    .line 360
    sput-boolean v0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->isFriend:Z

    .line 361
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 362
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 363
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    .line 365
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    .line 367
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00b5

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f09019b

    .line 368
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090164

    .line 369
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/ui/SearchEditText;

    const v4, 0x7f090184

    .line 370
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ListView;

    .line 371
    new-instance v5, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$2;

    invoke-direct {v5, p0, v2, v4}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$2;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/view/View;Landroid/widget/ListView;)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->infos:Ljava/util/List;

    .line 388
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->infos:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 389
    new-instance v1, Lcom/yanhua/femv2/adapter/FriendListAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    invoke-direct {v1, v2, v5, v6}, Lcom/yanhua/femv2/adapter/FriendListAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListAddapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    .line 394
    :cond_1
    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$3;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)V

    invoke-virtual {v3, v1}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 410
    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$4;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lio/rong/message/FileMessage;)V

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 465
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 466
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    .line 467
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 468
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 469
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 470
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showFriendListDialogForward(Lio/rong/message/FileMessage;)V
    .locals 7

    const/4 v0, 0x1

    .line 477
    sput-boolean v0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->isFriend:Z

    .line 478
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 479
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 480
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    .line 482
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    .line 484
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00b5

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f090164

    .line 486
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/ui/SearchEditText;

    const v3, 0x7f09019b

    .line 487
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f090184

    .line 488
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ListView;

    .line 489
    new-instance v5, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;

    invoke-direct {v5, p0, v3, v4}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/view/View;Landroid/widget/ListView;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 503
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->infos:Ljava/util/List;

    .line 504
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->infos:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 505
    new-instance v1, Lcom/yanhua/femv2/adapter/FriendListAdapter;

    iget-object v3, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    invoke-direct {v1, v3, v5, v6}, Lcom/yanhua/femv2/adapter/FriendListAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListAddapter:Lcom/yanhua/femv2/adapter/FriendListAdapter;

    .line 510
    :cond_1
    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$6;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$6;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)V

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 526
    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lio/rong/message/FileMessage;)V

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 578
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 579
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    .line 580
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 581
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 582
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 583
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mFriendListDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showLoadingDialog(Ljava/lang/String;)V
    .locals 3

    .line 586
    invoke-direct {p0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->closeLoadingDialog()V

    .line 587
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    const v2, 0x7f1100cc

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    .line 588
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0097

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090243

    .line 589
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0901c3

    .line 590
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 591
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 592
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 593
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 594
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070381

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 595
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 596
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 597
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 598
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mLoadDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 599
    invoke-virtual {v1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 600
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void
.end method


# virtual methods
.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->mContext:Landroid/content/Context;

    .line 96
    invoke-super {p0, p1, p2}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;->newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 58
    check-cast p3, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->onItemClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 2

    .line 244
    invoke-virtual {p3}, Lio/rong/message/FileMessage;->getExtra()Ljava/lang/String;

    .line 246
    invoke-virtual {p3}, Lio/rong/message/FileMessage;->getType()Ljava/lang/String;

    move-result-object p2

    .line 247
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    const-string v0, "bin"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 249
    :cond_0
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 251
    :cond_1
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string v0, "FileMessage"

    .line 253
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 254
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p3

    const-string v0, "Message"

    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 255
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getProgress()I

    move-result p3

    const-string p4, "Progress"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 256
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public bridge synthetic onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 58
    check-cast p3, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 9

    .line 262
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongIM;->getDeltaTime()J

    move-result-wide p2

    .line 263
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p2

    const/4 p2, 0x0

    .line 268
    :try_start_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v2, 0x7f05000a

    invoke-virtual {p3, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p3
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 269
    :try_start_1
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a001b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    const/4 p3, 0x0

    :goto_0
    const-string v3, "FileMessageItemProvider"

    const-string v4, "rc_message_recall_interval not configure in rc_config.xml"

    .line 271
    invoke-static {v3, v4}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    invoke-virtual {v2}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    const/4 v2, -0x1

    .line 275
    :goto_1
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v3, v4}, Lio/rong/imlib/model/Message$SentStatus;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getProgress()I

    move-result v3

    const/16 v4, 0x64

    if-lt v3, v4, :cond_2

    .line 277
    :cond_0
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v3, v4}, Lio/rong/imlib/model/Message$SentStatus;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const v5, 0x7f100303

    const/4 v6, 0x2

    if-eqz v3, :cond_1

    if-eqz p3, :cond_1

    .line 278
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v7

    sub-long/2addr v0, v7

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long p3, v0, v2

    if-gtz p3, :cond_1

    .line 280
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object p3

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 281
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p3, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 282
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p3, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 283
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p3, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 284
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p3, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 285
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p3, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    new-array p3, v6, [Ljava/lang/String;

    .line 286
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, p2

    .line 287
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f100305

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p3, v4

    goto :goto_2

    :cond_1
    new-array p3, v6, [Ljava/lang/String;

    .line 289
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, p2

    .line 291
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f100567

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p3, v4

    .line 294
    :goto_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p3}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$1;

    invoke-direct {p3, p0, p4, p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lio/rong/imkit/model/UIMessage;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 316
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    :cond_2
    return-void
.end method
