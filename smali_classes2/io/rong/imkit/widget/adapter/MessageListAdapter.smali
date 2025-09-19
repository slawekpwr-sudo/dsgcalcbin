.class public Lio/rong/imkit/widget/adapter/MessageListAdapter;
.super Lio/rong/imkit/widget/adapter/BaseAdapter;
.source "MessageListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;,
        Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;,
        Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;,
        Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/adapter/BaseAdapter<",
        "Lio/rong/imkit/model/UIMessage;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MessageListAdapter"

.field private static readReceiptRequestInterval:J = 0x78L


# instance fields
.field evaForRobot:Z

.field private isShowCheckbox:Z

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mOnItemHandlerListener:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

.field private maxMessageSelectedCount:I

.field private messageCheckedChanged:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

.field robotMode:Z

.field private selectedCountDidExceed:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;

.field protected timeGone:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "MessageListAdapter"

    .line 90
    invoke-direct {p0}, Lio/rong/imkit/widget/adapter/BaseAdapter;-><init>()V

    const/4 v1, 0x0

    .line 63
    iput-boolean v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->evaForRobot:Z

    const/4 v2, 0x1

    .line 64
    iput-boolean v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->robotMode:Z

    .line 65
    iput-boolean v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->timeGone:Z

    const/4 v1, -0x1

    .line 68
    iput v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->maxMessageSelectedCount:I

    .line 91
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mContext:Landroid/content/Context;

    .line 92
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 94
    :try_start_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 95
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lio/rong/imkit/R$integer;->rc_read_receipt_request_interval:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-long v1, p1

    sput-wide v1, Lio/rong/imkit/widget/adapter/MessageListAdapter;->readReceiptRequestInterval:J

    goto :goto_0

    :cond_0
    const-string p1, "SDK isn\'t init, use default readReceiptRequestInterval. Please refer to http://support.rongcloud.cn/kb/Mjc2 about how to init."

    .line 97
    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v1, "rc_read_receipt_request_interval not configure in rc_config.xml"

    .line 100
    invoke-static {v0, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-virtual {p1}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/adapter/MessageListAdapter;)I
    .locals 0

    .line 57
    iget p0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->maxMessageSelectedCount:I

    return p0
.end method

.method static synthetic access$100(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->selectedCountDidExceed:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->messageCheckedChanged:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Landroid/content/Context;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;
    .locals 0

    .line 57
    iget-object p0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mOnItemHandlerListener:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

    return-object p0
.end method

.method private bindViewClickEvent(Landroid/view/View;Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 8

    .line 249
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    .line 250
    new-instance v1, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;

    invoke-direct {v1, p0, p4, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;)V

    .line 270
    new-instance v2, Lio/rong/imkit/widget/adapter/MessageListAdapter$2;

    invoke-direct {v2, p0, p4, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter$2;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;)V

    .line 292
    new-instance v3, Lio/rong/imkit/widget/adapter/MessageListAdapter$3;

    invoke-direct {v3, p0, p4, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter$3;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;I)V

    .line 315
    new-instance v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;

    invoke-direct {v4, p0, p4, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter$4;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;I)V

    .line 342
    new-instance v5, Lio/rong/imkit/widget/adapter/MessageListAdapter$5;

    invoke-direct {v5, p0, p4}, Lio/rong/imkit/widget/adapter/MessageListAdapter$5;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;)V

    .line 360
    new-instance v6, Lio/rong/imkit/widget/adapter/MessageListAdapter$6;

    invoke-direct {v6, p0, p4}, Lio/rong/imkit/widget/adapter/MessageListAdapter$6;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;)V

    .line 417
    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v7

    invoke-virtual {p0, v7}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->allowShowCheckButton(Lio/rong/imlib/model/Message;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 418
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 419
    invoke-virtual {p2, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 420
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/AsyncImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/AsyncImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 423
    :cond_0
    invoke-virtual {p2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    invoke-virtual {p2, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 425
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v5}, Lio/rong/imkit/widget/AsyncImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v5}, Lio/rong/imkit/widget/AsyncImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 427
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v6}, Lio/rong/imkit/widget/AsyncImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 428
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p1, v6}, Lio/rong/imkit/widget/AsyncImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 431
    :goto_0
    iget-object p1, v0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    new-instance p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$7;

    invoke-direct {p2, p0, p3, p4}, Lio/rong/imkit/widget/adapter/MessageListAdapter$7;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;ILio/rong/imkit/model/UIMessage;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public allowReadReceiptRequest(Lio/rong/imlib/model/Message;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 842
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 843
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    instance-of p1, p1, Lio/rong/message/TextMessage;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected allowShowCheckButton(Lio/rong/imlib/model/Message;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 855
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 857
    instance-of v0, p1, Lio/rong/message/InformationNotificationMessage;

    if-nez v0, :cond_0

    instance-of v0, p1, Lio/rong/message/GroupNotificationMessage;

    if-nez v0, :cond_0

    instance-of v0, p1, Lio/rong/message/RecallNotificationMessage;

    if-nez v0, :cond_0

    instance-of v0, p1, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    if-nez v0, :cond_0

    instance-of p1, p1, Lio/rong/imlib/location/message/RealTimeLocationJoinMessage;

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method protected bindView(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 17

    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p3

    if-nez v3, :cond_0

    return-void

    .line 447
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    const-string v5, "MessageListAdapter"

    if-nez v4, :cond_1

    const-string v0, "view holder is null !"

    .line 452
    invoke-static {v5, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 455
    :cond_1
    invoke-virtual {v1, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getNeedEvaluate(Lio/rong/imkit/model/UIMessage;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 456
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEvaluateProvider()Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;

    move-result-object v0

    .line 457
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Lio/rong/imkit/RongContext;->getMessageProviderTag(Ljava/lang/Class;)Lio/rong/imkit/model/ProviderTag;

    move-result-object v6

    goto :goto_1

    .line 458
    :cond_2
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 459
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v6}, Lio/rong/imkit/RongContext;->getMessageTemplate(Ljava/lang/Class;)Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    move-result-object v0

    if-nez v0, :cond_3

    .line 461
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    const-class v6, Lio/rong/imlib/model/UnknownMessage;

    invoke-virtual {v0, v6}, Lio/rong/imkit/RongContext;->getMessageTemplate(Ljava/lang/Class;)Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    move-result-object v0

    .line 462
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v6

    const-class v7, Lio/rong/imlib/model/UnknownMessage;

    invoke-virtual {v6, v7}, Lio/rong/imkit/RongContext;->getMessageProviderTag(Ljava/lang/Class;)Lio/rong/imkit/model/ProviderTag;

    move-result-object v6

    goto :goto_0

    .line 464
    :cond_3
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Lio/rong/imkit/RongContext;->getMessageProviderTag(Ljava/lang/Class;)Lio/rong/imkit/model/ProviderTag;

    move-result-object v6

    :goto_0
    if-nez v0, :cond_4

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getObjectName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " message provider not found !"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 475
    :cond_4
    :goto_1
    iget-object v7, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v7, v0}, Lio/rong/imkit/widget/ProviderContainerView;->inflate(Lio/rong/imkit/widget/provider/IContainerItemProvider;)Landroid/view/View;

    move-result-object v7

    .line 476
    invoke-interface {v0, v7, v2, v3}, Lio/rong/imkit/widget/provider/IContainerItemProvider;->bindView(Landroid/view/View;ILjava/lang/Object;)V

    if-nez v6, :cond_5

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can not find ProviderTag for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getObjectName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 483
    :cond_5
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->hide()Z

    move-result v0

    const/4 v8, 0x0

    const/16 v9, 0x8

    if-eqz v0, :cond_6

    .line 484
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/ProviderContainerView;->setVisibility(I)V

    .line 485
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 486
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 487
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 488
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 489
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layoutItem:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 490
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layoutItem:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v8, v8, v8, v8}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    goto :goto_2

    .line 492
    :cond_6
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0, v8}, Lio/rong/imkit/widget/ProviderContainerView;->setVisibility(I)V

    .line 493
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layoutItem:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v8}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 494
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layoutItem:Landroid/widget/RelativeLayout;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v10}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    .line 495
    invoke-static {v12}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v13

    .line 496
    invoke-static {v10}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v10

    .line 497
    invoke-static {v12}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v12

    .line 494
    invoke-virtual {v0, v11, v13, v10, v12}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 500
    :goto_2
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v10, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    const/16 v11, 0x11

    const/4 v12, 0x1

    if-ne v0, v10, :cond_16

    .line 502
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showPortrait()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 503
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v8}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 504
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    goto :goto_3

    .line 506
    :cond_7
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 507
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 510
    :goto_3
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->centerInHorizontal()Z

    move-result v0

    if-nez v0, :cond_8

    .line 511
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layout:Landroid/view/ViewGroup;

    const/4 v10, 0x5

    invoke-virtual {v1, v0, v10}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setGravity(Landroid/view/View;I)V

    .line 512
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/ProviderContainerView;->containerViewRight()V

    .line 513
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_4

    .line 515
    :cond_8
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layout:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0, v11}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setGravity(Landroid/view/View;I)V

    .line 516
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/ProviderContainerView;->containerViewCenter()V

    .line 517
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 518
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0, v8}, Lio/rong/imkit/widget/ProviderContainerView;->setBackgroundColor(I)V

    .line 524
    :goto_4
    :try_start_0
    iget-object v0, v1, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v10, Lio/rong/imkit/R$bool;->rc_read_receipt:I

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    const-string v10, "rc_read_receipt not configure in rc_config.xml"

    .line 526
    invoke-static {v5, v10}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    const/4 v0, 0x0

    .line 530
    :goto_5
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v10, :cond_a

    .line 531
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showProgress()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 532
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_6

    .line 534
    :cond_9
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 536
    :goto_6
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 537
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_7

    .line 538
    :cond_a
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v10, :cond_b

    .line 539
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 540
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 541
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 542
    :cond_b
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v10, :cond_c

    .line 543
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 544
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 545
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    :cond_c
    if-eqz v0, :cond_e

    .line 546
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->READ:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v10, :cond_e

    .line 547
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 548
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 549
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v5, v10}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showReadState()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 550
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 552
    :cond_d
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 555
    :cond_e
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 556
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 557
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 560
    :goto_7
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 561
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v0, :cond_15

    .line 562
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    invoke-virtual {v0, v5}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 563
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 564
    :cond_f
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->allowReadReceiptRequest(Lio/rong/imlib/model/Message;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 565
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getUId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    add-int/lit8 v0, v2, 0x1

    .line 567
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v5

    if-ge v0, v5, :cond_11

    .line 568
    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v5}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v5, v10, :cond_10

    const/4 v0, 0x0

    goto :goto_9

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_11
    const/4 v0, 0x1

    .line 574
    :goto_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/RongIMClient;->getDeltaTime()J

    move-result-wide v13

    sub-long/2addr v10, v13

    .line 576
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v13

    sub-long/2addr v10, v13

    sget-wide v13, Lio/rong/imkit/widget/adapter/MessageListAdapter;->readReceiptRequestInterval:J

    const-wide/16 v15, 0x3e8

    mul-long v13, v13, v15

    cmp-long v5, v10, v13

    if-gez v5, :cond_13

    if-eqz v0, :cond_13

    .line 578
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/ReadReceiptInfo;->isReadReceiptMessage()Z

    move-result v0

    if-nez v0, :cond_13

    .line 579
    :cond_12
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 582
    :cond_13
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->allowReadReceiptRequest(Lio/rong/imlib/model/Message;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 583
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 584
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/ReadReceiptInfo;->isReadReceiptMessage()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 585
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/ReadReceiptInfo;->getRespondUserIdList()Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 586
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v10, Lio/rong/imkit/R$string;->rc_read_receipt_status:I

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v10, v12, [Ljava/lang/Object;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v11

    invoke-virtual {v11}, Lio/rong/imlib/model/ReadReceiptInfo;->getRespondUserIdList()Ljava/util/HashMap;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/HashMap;->size()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v8

    invoke-static {v5, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 588
    :cond_14
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v10, Lio/rong/imkit/R$string;->rc_read_receipt_status:I

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v10, v12, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v8

    invoke-static {v5, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 590
    :goto_a
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 594
    :cond_15
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 596
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    new-instance v5, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;

    invoke-direct {v5, v1, v3, v4, v7}, Lio/rong/imkit/widget/adapter/MessageListAdapter$8;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    new-instance v5, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;

    invoke-direct {v5, v1, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter$9;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 630
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showWarning()Z

    move-result v0

    if-nez v0, :cond_24

    .line 631
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_e

    .line 636
    :cond_16
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showPortrait()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 637
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 638
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v8}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    goto :goto_b

    .line 640
    :cond_17
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 641
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v9}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 644
    :goto_b
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->centerInHorizontal()Z

    move-result v0

    if-nez v0, :cond_18

    .line 645
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layout:Landroid/view/ViewGroup;

    const/4 v5, 0x3

    invoke-virtual {v1, v0, v5}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setGravity(Landroid/view/View;I)V

    .line 646
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/ProviderContainerView;->containerViewLeft()V

    .line 647
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_c

    .line 650
    :cond_18
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layout:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0, v11}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setGravity(Landroid/view/View;I)V

    .line 651
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/ProviderContainerView;->containerViewCenter()V

    .line 652
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 653
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v0, v8}, Lio/rong/imkit/widget/ProviderContainerView;->setBackgroundColor(I)V

    .line 656
    :goto_c
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 657
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 658
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 659
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 660
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 662
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 664
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v5, :cond_23

    .line 665
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->showSummaryWithName()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 666
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v5, :cond_23

    .line 667
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v5, :cond_19

    goto/16 :goto_d

    .line 671
    :cond_19
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    .line 672
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v5, v10}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 673
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v5, v10}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    if-nez v0, :cond_1a

    .line 676
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    if-eqz v5, :cond_1a

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v5

    if-eqz v5, :cond_1a

    .line 677
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_1a
    if-eqz v0, :cond_1b

    .line 681
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    .line 683
    :cond_1b
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    .line 685
    :cond_1c
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    sget-object v10, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v5, v10, :cond_20

    .line 686
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v5

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;

    move-result-object v5

    if-eqz v5, :cond_1d

    .line 688
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v5}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    :cond_1d
    if-nez v0, :cond_1e

    .line 691
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_1e
    if-nez v0, :cond_1f

    .line 694
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 696
    :cond_1f
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    :cond_20
    if-nez v0, :cond_21

    .line 700
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_21
    if-nez v0, :cond_22

    .line 703
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 705
    :cond_22
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 669
    :cond_23
    :goto_d
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 710
    :cond_24
    :goto_e
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AsyncImageView;->getVisibility()I

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_2f

    .line 711
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    .line 713
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_27

    .line 714
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v10

    if-eqz v10, :cond_27

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_27

    if-eqz v0, :cond_25

    .line 716
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    goto :goto_f

    :cond_25
    move-object v0, v5

    .line 718
    :goto_f
    iget-object v10, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_26
    invoke-virtual {v10, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 719
    :cond_27
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_28

    .line 720
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    .line 721
    :cond_28
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    if-eqz v0, :cond_2a

    .line 723
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    .line 724
    iget-object v10, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_29
    invoke-virtual {v10, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 728
    :cond_2a
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    invoke-static {v0, v10}, Lio/rong/imkit/model/ConversationKey;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/model/ConversationKey;

    move-result-object v0

    .line 729
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v10

    invoke-virtual {v0}, Lio/rong/imkit/model/ConversationKey;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lio/rong/imkit/RongContext;->getPublicServiceInfoFromCache(Ljava/lang/String;)Lio/rong/imlib/model/PublicServiceProfile;

    move-result-object v0

    .line 730
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    .line 732
    iget-object v10, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_2b
    invoke-virtual {v10, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 734
    :cond_2c
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3a

    if-nez v0, :cond_2d

    .line 736
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_2d
    if-eqz v0, :cond_2e

    .line 739
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v10

    if-eqz v10, :cond_2e

    .line 740
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 742
    :cond_2e
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 745
    :cond_2f
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AsyncImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3a

    .line 746
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    .line 748
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_32

    .line 749
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_32

    if-nez v0, :cond_30

    .line 750
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v10

    if-eqz v10, :cond_30

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v10

    invoke-virtual {v10}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v10

    if-eqz v10, :cond_30

    .line 751
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_30
    if-eqz v0, :cond_3a

    .line 755
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    .line 756
    iget-object v10, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_31
    sget v0, Lio/rong/imkit/R$drawable;->rc_cs_default_portrait:I

    invoke-virtual {v10, v5, v0}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto/16 :goto_10

    .line 758
    :cond_32
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_33

    .line 759
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_37

    .line 760
    :cond_33
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v10, v11}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_37

    if-eqz v0, :cond_35

    .line 762
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    .line 763
    iget-object v10, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_34
    invoke-virtual {v10, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_10

    .line 766
    :cond_35
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    invoke-static {v0, v10}, Lio/rong/imkit/model/ConversationKey;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/model/ConversationKey;

    move-result-object v0

    .line 767
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v10

    invoke-virtual {v0}, Lio/rong/imkit/model/ConversationKey;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lio/rong/imkit/RongContext;->getPublicServiceInfoFromCache(Ljava/lang/String;)Lio/rong/imlib/model/PublicServiceProfile;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 768
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v10

    if-eqz v10, :cond_36

    .line 769
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_10

    .line 771
    :cond_36
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_10

    .line 774
    :cond_37
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3a

    if-nez v0, :cond_38

    .line 776
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    :cond_38
    if-eqz v0, :cond_39

    .line 778
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v10

    if-eqz v10, :cond_39

    .line 779
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_10

    .line 781
    :cond_39
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v5, v8}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    :cond_3a
    :goto_10
    move-object/from16 v5, p1

    .line 786
    invoke-direct {v1, v5, v7, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->bindViewClickEvent(Landroid/view/View;Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V

    .line 787
    invoke-interface {v6}, Lio/rong/imkit/model/ProviderTag;->hide()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 788
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 792
    :cond_3b
    iget-boolean v0, v1, Lio/rong/imkit/widget/adapter/MessageListAdapter;->timeGone:Z

    if-nez v0, :cond_3e

    .line 793
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v5

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v5, v6, v0}, Lio/rong/imkit/utils/RongDateUtils;->getConversationFormatDate(JLandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 794
    iget-object v5, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v2, :cond_3c

    .line 796
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    :cond_3c
    add-int/lit8 v0, v2, -0x1

    .line 798
    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    .line 799
    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v5

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v10

    const/16 v0, 0xb4

    invoke-static {v5, v6, v10, v11, v0}, Lio/rong/imkit/utils/RongDateUtils;->isShowChatTime(JJI)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 800
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    .line 802
    :cond_3d
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 807
    :cond_3e
    :goto_11
    invoke-virtual/range {p0 .. p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->allowShowCheckButton(Lio/rong/imlib/model/Message;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 808
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual {v0, v8}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 809
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual {v0, v8}, Landroid/widget/CheckBox;->setFocusable(Z)V

    .line 810
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual {v0, v8}, Landroid/widget/CheckBox;->setClickable(Z)V

    .line 811
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual/range {p3 .. p3}, Lio/rong/imkit/model/UIMessage;->isChecked()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_12

    .line 813
    :cond_3f
    iget-object v0, v4, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual {v0, v9}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 814
    invoke-virtual {v3, v8}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    .line 816
    :goto_12
    iget-object v0, v1, Lio/rong/imkit/widget/adapter/MessageListAdapter;->messageCheckedChanged:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

    if-eqz v0, :cond_41

    .line 817
    invoke-virtual/range {p0 .. p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCheckedMessage()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_40

    goto :goto_13

    :cond_40
    const/4 v12, 0x0

    :goto_13
    invoke-interface {v0, v12}, Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;->onCheckedEnable(Z)V

    :cond_41
    return-void

    :cond_42
    const-string v0, "Message is null !"

    .line 471
    invoke-static {v5, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 57
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getCheckedMessage()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;"
        }
    .end annotation

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 225
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 226
    invoke-virtual {p0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 227
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 228
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method protected getItemHandlerListener()Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;
    .locals 1

    .line 118
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mOnItemHandlerListener:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .line 149
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIMessage;

    if-nez p1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 152
    :cond_0
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method protected getNeedEvaluate(Lio/rong/imkit/model/UIMessage;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 198
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 199
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    instance-of v1, v1, Lio/rong/message/TextMessage;

    const-string v2, ""

    if-eqz v1, :cond_1

    .line 200
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    check-cast v1, Lio/rong/message/TextMessage;

    invoke-virtual {v1}, Lio/rong/message/TextMessage;->getExtra()Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v0

    .line 204
    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "robotEva"

    .line 205
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v4, "sid"

    .line 206
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :catch_1
    :cond_1
    move-object v1, v2

    .line 210
    :goto_0
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v3, v4, :cond_2

    .line 211
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v3

    instance-of v3, v3, Lio/rong/message/TextMessage;

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->evaForRobot:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->robotMode:Z

    if-eqz v3, :cond_2

    .line 214
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 215
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 216
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getIsHistoryMessage()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v0
.end method

.method public getPositionBySendTime(J)I
    .locals 4

    const/4 v0, 0x0

    .line 156
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 157
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    .line 158
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-lez v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 162
    :cond_1
    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    return p1
.end method

.method public isShowCheckbox()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox:Z

    return v0
.end method

.method protected newView(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 167
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Lio/rong/imkit/R$layout;->rc_item_message:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 169
    new-instance p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;-><init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;)V

    .line 170
    sget p3, Lio/rong/imkit/R$id;->rc_left:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->leftIconView:Lio/rong/imkit/widget/AsyncImageView;

    .line 171
    sget p3, Lio/rong/imkit/R$id;->rc_right:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->rightIconView:Lio/rong/imkit/widget/AsyncImageView;

    .line 172
    sget p3, Lio/rong/imkit/R$id;->rc_title:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->nameView:Landroid/widget/TextView;

    .line 173
    sget p3, Lio/rong/imkit/R$id;->rc_content:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/ProviderContainerView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    .line 174
    sget p3, Lio/rong/imkit/R$id;->rc_layout:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layout:Landroid/view/ViewGroup;

    .line 175
    sget p3, Lio/rong/imkit/R$id;->rc_progress:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ProgressBar;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->progressBar:Landroid/widget/ProgressBar;

    .line 176
    sget p3, Lio/rong/imkit/R$id;->rc_warning:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->warning:Landroid/widget/ImageView;

    .line 177
    sget p3, Lio/rong/imkit/R$id;->rc_read_receipt:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceipt:Landroid/widget/TextView;

    .line 178
    sget p3, Lio/rong/imkit/R$id;->rc_read_receipt_request:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptRequest:Landroid/widget/TextView;

    .line 179
    sget p3, Lio/rong/imkit/R$id;->rc_read_receipt_status:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->readReceiptStatus:Landroid/widget/TextView;

    .line 180
    sget p3, Lio/rong/imkit/R$id;->message_check:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckBox;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    .line 182
    sget p3, Lio/rong/imkit/R$id;->rc_time:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    .line 183
    sget p3, Lio/rong/imkit/R$id;->rc_sent_status:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->sentStatus:Landroid/widget/TextView;

    .line 184
    sget p3, Lio/rong/imkit/R$id;->rc_layout_item_message:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/RelativeLayout;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->layoutItem:Landroid/widget/RelativeLayout;

    .line 185
    iget-object p3, p2, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getVisibility()I

    move-result p3

    const/16 v0, 0x8

    if-ne p3, v0, :cond_0

    const/4 p3, 0x1

    .line 186
    iput-boolean p3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->timeGone:Z

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 188
    iput-boolean p3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->timeGone:Z

    .line 190
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public setEvaluateForRobot(Z)V
    .locals 0

    .line 827
    iput-boolean p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->evaForRobot:Z

    return-void
.end method

.method protected setGravity(Landroid/view/View;I)V
    .locals 0

    .line 822
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 823
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void
.end method

.method public setMaxMessageSelectedCount(I)V
    .locals 0

    .line 106
    iput p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->maxMessageSelectedCount:I

    return-void
.end method

.method public setMessageCheckedChanged(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->messageCheckedChanged:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

    return-void
.end method

.method public setOnItemHandlerListener(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->mOnItemHandlerListener:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;

    return-void
.end method

.method public setRobotMode(Z)V
    .locals 0

    .line 831
    iput-boolean p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->robotMode:Z

    return-void
.end method

.method public setSelectedCountDidExceed(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->selectedCountDidExceed:Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;

    return-void
.end method

.method public setShowCheckbox(Z)V
    .locals 0

    .line 126
    iput-boolean p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox:Z

    return-void
.end method
