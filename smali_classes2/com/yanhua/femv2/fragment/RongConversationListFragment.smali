.class public Lcom/yanhua/femv2/fragment/RongConversationListFragment;
.super Lio/rong/imkit/fragment/UriFragment;
.source "RongConversationListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
.implements Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;
    }
.end annotation


# static fields
.field public static final ARG_IS_ROOT_KEY:Ljava/lang/String; = "arg_is_root_key"

.field public static final ARG_IS_SALE_KEY:Ljava/lang/String; = "arg_is_sale_key"

.field private static final SALE_INDEX:I = 0x0

.field public static final SERVICE_TYPE_KEY:Ljava/lang/String; = "service_type_key"

.field private static final TECH_INDEX:I = 0x1


# instance fields
.field private TAG:Ljava/lang/String;

.field private headerNetWorkImage:Landroid/widget/ImageView;

.field private headerNetWorkText:Landroid/widget/TextView;

.field private headerNetWorkView:Landroid/view/View;

.field private isRootList:Z

.field private isSaleList:Z

.field private isShowWithoutConnected:Z

.field private isUnreadCountSyning:Ljava/lang/Boolean;

.field private isUser:Z

.field private leftOfflineMsg:I

.field private mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

.field private mConversationsConfig:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;",
            ">;"
        }
    .end annotation
.end field

.field private mList:Landroid/widget/ListView;

.field private mThis:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field private netWorkBar:Landroid/view/View;

.field private privateUnreadCount:I

.field private saleConversationList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private techConversationList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private techUnreadMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private unreadMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 103
    invoke-direct {p0}, Lio/rong/imkit/fragment/UriFragment;-><init>()V

    const-string v0, "ConversationListFragment"

    .line 104
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 122
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isShowWithoutConnected:Z

    .line 123
    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->leftOfflineMsg:I

    const/4 v1, 0x1

    .line 125
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    .line 127
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleList:Z

    .line 129
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    .line 131
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->unreadMap:Ljava/util/Map;

    .line 132
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techUnreadMap:Ljava/util/Map;

    .line 135
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUnreadCountSyning:Ljava/lang/Boolean;

    .line 136
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/util/List;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->makeUiConversationList(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/util/List;)Lio/rong/imkit/model/UIConversation;
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->makeUIConversation(Ljava/util/List;)Lio/rong/imkit/model/UIConversation;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)I
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Z
    .locals 0

    .line 103
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Z
    .locals 0

    .line 103
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/Boolean;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUnreadCountSyning:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUnreadCountSyning:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)Z
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleTarget(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)Z
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isTechTarget(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)I
    .locals 0

    .line 103
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->privateUnreadCount:I

    return p0
.end method

.method static synthetic access$1902(Lcom/yanhua/femv2/fragment/RongConversationListFragment;I)I
    .locals 0

    .line 103
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->privateUnreadCount:I

    return p1
.end method

.method static synthetic access$1912(Lcom/yanhua/femv2/fragment/RongConversationListFragment;I)I
    .locals 1

    .line 103
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->privateUnreadCount:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->privateUnreadCount:I

    return v0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/String;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    return-object p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Z)Z
    .locals 0

    .line 103
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isShowWithoutConnected:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)I
    .locals 0

    .line 103
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->leftOfflineMsg:I

    return p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/view/View;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/TextView;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ImageView;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    return-object p0
.end method

.method private buildMultiDialog(Lio/rong/imkit/model/UIConversation;)V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 1339
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1340
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    const v3, 0x7f1002dd

    invoke-virtual {v1, v3}, Lio/rong/imkit/RongContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    goto :goto_0

    .line 1342
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    const v3, 0x7f1002df

    invoke-virtual {v1, v3}, Lio/rong/imkit/RongContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    :goto_0
    const/4 v1, 0x1

    .line 1345
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v2

    const v3, 0x7f1002de

    invoke-virtual {v2, v3}, Lio/rong/imkit/RongContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1346
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 1367
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method

.method private buildSingleDialog(Lio/rong/imkit/model/UIConversation;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 1371
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    const v2, 0x7f1002de

    invoke-virtual {v1, v2}, Lio/rong/imkit/RongContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 1372
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$16;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$16;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 1394
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method

.method private getConfigConversationTypes()[Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 3

    .line 1523
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v1, 0x0

    .line 1525
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1526
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;

    iget-object v2, v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 1

    .line 287
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    return-void
.end method

.method private getPosition(Lio/rong/imkit/model/UIConversation;)I
    .locals 8

    .line 1473
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    .line 1475
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    if-nez v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1478
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1479
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v3

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gtz v7, :cond_2

    goto :goto_1

    .line 1485
    :cond_1
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    .line 1486
    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v3

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gtz v7, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method private inflateHeaderView()V
    .locals 3

    .line 270
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f0c014a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->netWorkBar:Landroid/view/View;

    .line 271
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->netWorkBar:Landroid/view/View;

    const v1, 0x7f090367

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkView:Landroid/view/View;

    .line 272
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->netWorkBar:Landroid/view/View;

    const v1, 0x7f090353

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkImage:Landroid/widget/ImageView;

    .line 273
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->netWorkBar:Landroid/view/View;

    const v1, 0x7f0903a8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkText:Landroid/widget/TextView;

    .line 274
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onAddHeaderView()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 275
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 276
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 278
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 279
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 280
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private isCanExe(I)Z
    .locals 5

    .line 1543
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1545
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    const v2, 0x5f5e100

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    if-ge p1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    .line 1546
    :cond_2
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleList:Z

    const v4, 0xbebc200

    if-eqz v0, :cond_3

    if-le p1, v2, :cond_1

    if-ge p1, v4, :cond_1

    goto :goto_0

    :cond_3
    if-le p1, v4, :cond_1

    :goto_0
    return v1
.end method

.method private isCanExe(Ljava/lang/String;)Z
    .locals 0

    .line 1539
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(I)Z

    move-result p1

    return p1
.end method

.method private isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1498
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1499
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;

    iget-object v2, v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private isSaleTarget(I)Z
    .locals 1

    const v0, 0x5f5e100

    if-le p1, v0, :cond_0

    const v0, 0xbebc200

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isSaleTarget(Ljava/lang/String;)Z
    .locals 0

    .line 1552
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleTarget(I)Z

    move-result p1

    return p1
.end method

.method private isTechTarget(I)Z
    .locals 1

    const v0, 0xbebc200

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isTechTarget(Ljava/lang/String;)Z
    .locals 0

    .line 1561
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isTechTarget(I)Z

    move-result p1

    return p1
.end method

.method private makeUIConversation(Ljava/util/List;)Lio/rong/imkit/model/UIConversation;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)",
            "Lio/rong/imkit/model/UIConversation;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1447
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Conversation;

    .line 1450
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1451
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imlib/model/Conversation;

    .line 1452
    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->isTop()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1453
    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->isTop()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v5

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-lez v9, :cond_2

    goto :goto_1

    .line 1456
    :cond_0
    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->isTop()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v5

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-lez v9, :cond_2

    :cond_1
    :goto_1
    move-object v1, v4

    .line 1460
    :cond_2
    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->getMentionedCount()I

    move-result v5

    if-lez v5, :cond_3

    const/4 v3, 0x1

    .line 1450
    :cond_3
    invoke-virtual {v4}, Lio/rong/imlib/model/Conversation;->getUnreadMessageCount()I

    move-result v4

    add-int/2addr v2, v4

    goto :goto_0

    .line 1465
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v4

    invoke-static {p1, v1, v4}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object p1

    .line 1466
    invoke-virtual {p1, v2}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 1467
    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIConversation;->setTop(Z)V

    .line 1468
    invoke-virtual {p1, v3}, Lio/rong/imkit/model/UIConversation;->setMentionedFlag(Z)V

    return-object p1
.end method

.method private makeUiConversationList(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)V"
        }
    .end annotation

    .line 1398
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1400
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1401
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/model/Conversation;

    .line 1402
    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    .line 1403
    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 1404
    invoke-direct {p0, v2, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->resetPrivateGroupMember(Ljava/lang/String;Z)V

    .line 1405
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->resetPrivateGroupUnreadCount(Ljava/lang/String;)V

    .line 1406
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 1408
    :cond_0
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1412
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_1

    .line 1414
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 1415
    invoke-virtual {v1, v0, v2}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Conversation;Z)V

    goto :goto_0

    .line 1417
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0, v2}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v0

    .line 1418
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;)V

    .line 1419
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    goto :goto_0

    .line 1422
    :cond_2
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_3

    .line 1425
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0, v3}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v0

    .line 1426
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result v1

    .line 1427
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 1428
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    goto :goto_0

    .line 1430
    :cond_3
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIConversation;

    .line 1431
    invoke-virtual {v2}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_4

    .line 1432
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 1433
    invoke-virtual {v2, v0, v3}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Conversation;Z)V

    .line 1434
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result v0

    .line 1435
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1437
    :cond_4
    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getUnreadMessageCount()I

    move-result v0

    invoke-virtual {v2, v0}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method public static newInstance(ZZ)Lcom/yanhua/femv2/fragment/RongConversationListFragment;
    .locals 3

    .line 139
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;-><init>()V

    .line 140
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "arg_is_root_key"

    .line 141
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string p0, "arg_is_sale_key"

    .line 142
    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 143
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 3

    .line 1201
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1203
    :cond_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1206
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result p2

    if-ltz p2, :cond_2

    .line 1208
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$14;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$14;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imlib/model/Conversation$ConversationType;)V

    const/4 v1, 0x1

    new-array v1, v1, [Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2, v0, v1}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_0

    .line 1230
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_2

    .line 1232
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 1233
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 1234
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    :cond_2
    :goto_0
    return-void
.end method

.method private resetPrivateGroupMember(Ljava/lang/String;Z)V
    .locals 5

    .line 1569
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const v0, 0xbebc200

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    const v4, 0x5f5e100

    if-eqz p2, :cond_8

    .line 1572
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 1574
    :cond_1
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-eqz p2, :cond_10

    .line 1575
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleTarget(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isTechTarget(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, -0x1

    :goto_0
    if-gez v1, :cond_4

    return-void

    .line 1578
    :cond_4
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-nez v1, :cond_5

    const v0, 0x5f5e100

    :cond_5
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItemByTargetId(Ljava/lang/String;)Lio/rong/imkit/model/UIConversation;

    move-result-object p2

    if-nez p2, :cond_6

    return-void

    .line 1581
    :cond_6
    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1582
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    div-int/2addr v2, v4

    mul-int v2, v2, v4

    if-ne v0, v2, :cond_10

    if-nez v1, :cond_7

    .line 1587
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1588
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_1

    .line 1590
    :cond_7
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1591
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_1
    int-to-long v0, p1

    .line 1593
    invoke-virtual {p2, v0, v1}, Lio/rong/imkit/model/UIConversation;->setUIConversationTime(J)V

    .line 1594
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    goto/16 :goto_4

    .line 1598
    :cond_8
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_10

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_4

    .line 1600
    :cond_9
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-eqz p2, :cond_10

    .line 1601
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleTarget(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a

    const/4 v1, 0x0

    goto :goto_2

    :cond_a
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isTechTarget(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_b

    goto :goto_2

    :cond_b
    const/4 v1, -0x1

    :goto_2
    if-gez v1, :cond_c

    return-void

    .line 1604
    :cond_c
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-nez v1, :cond_d

    const v0, 0x5f5e100

    :cond_d
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItemByTargetId(Ljava/lang/String;)Lio/rong/imkit/model/UIConversation;

    move-result-object p2

    if-nez p2, :cond_e

    return-void

    .line 1607
    :cond_e
    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1608
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    div-int/2addr v2, v4

    mul-int v2, v2, v4

    if-ne v0, v2, :cond_10

    if-nez v1, :cond_f

    .line 1613
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1614
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->saleConversationList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_3

    .line 1616
    :cond_f
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1617
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->techConversationList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_3
    int-to-long v0, p1

    .line 1619
    invoke-virtual {p2, v0, v1}, Lio/rong/imkit/model/UIConversation;->setUIConversationTime(J)V

    .line 1620
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    :cond_10
    :goto_4
    return-void
.end method

.method private resetPrivateGroupUnreadCount(Ljava/lang/String;)V
    .locals 2

    .line 1627
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private selectNextUnReadItem(II)Z
    .locals 1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 363
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 364
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_1
    if-ltz p1, :cond_2

    if-ge p1, p2, :cond_2

    .line 371
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setSelection(I)V

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private setNotificationBarVisibility(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V
    .locals 4

    .line 379
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 380
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v0, "rc_is_show_warning_notification is disabled."

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 383
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->NETWORK_UNAVAILABLE:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_1

    .line 384
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f100367

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 385
    :cond_1
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->KICKED_OFFLINE_BY_OTHER_CLIENT:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 386
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f100369

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 387
    :cond_2
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 388
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkView:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 389
    :cond_3
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->DISCONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 390
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f100362

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 391
    :cond_4
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTING:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 392
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f10035e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_5
    :goto_0
    if-eqz v0, :cond_8

    .line 395
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkView:Landroid/view/View;

    if-eqz p1, :cond_8

    .line 396
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-ne p1, v2, :cond_6

    .line 397
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$3;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$3;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 412
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTING:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 414
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkImage:Landroid/widget/ImageView;

    const v0, 0x7f0801c0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 416
    :cond_7
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->headerNetWorkImage:Landroid/widget/ImageView;

    const v0, 0x7f0801c1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_8
    :goto_1
    return-void
.end method

.method private syncUnreadCount()V
    .locals 14

    .line 608
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_2

    .line 609
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 610
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 612
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v1

    if-ge v9, v1, :cond_2

    .line 613
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v9}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    .line 614
    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v10

    .line 615
    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v11

    .line 616
    invoke-direct {p0, v11}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 619
    :cond_0
    invoke-virtual {p0, v10}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 620
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v10}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v4

    .line 621
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v11

    new-instance v12, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;

    move-object v1, v12

    move-object v2, p0

    move v5, v0

    move v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;III)V

    const/4 v1, 0x1

    new-array v1, v1, [Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v10, v1, v8

    invoke-virtual {v11, v12, v1}, Lio/rong/imlib/RongIMClient;->getUnreadCount(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_1

    .line 635
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v10, v11}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v4

    .line 636
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v12

    new-instance v13, Lcom/yanhua/femv2/fragment/RongConversationListFragment$5;

    move-object v1, v13

    move-object v2, p0

    move v5, v0

    move v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$5;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;III)V

    invoke-virtual {v12, v10, v11, v13}, Lio/rong/imlib/RongIMClient;->getUnreadCount(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public focusUnreadItem()V
    .locals 5

    .line 340
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 341
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v1

    sub-int v2, v1, v0

    add-int/lit8 v2, v2, 0x1

    .line 343
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    add-int/lit8 v2, v3, -0x1

    const/4 v4, 0x0

    if-ge v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 352
    :goto_0
    invoke-direct {p0, v0, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->selectNextUnReadItem(II)Z

    move-result v0

    if-nez v0, :cond_1

    .line 353
    invoke-direct {p0, v4, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->selectNextUnReadItem(II)Z

    :cond_1
    return-void
.end method

.method public getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Lio/rong/imkit/fragment/IHistoryDataResultCallback<",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;>;)V"
        }
    .end annotation

    .line 310
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$2;

    invoke-direct {v1, p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$2;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    invoke-virtual {v0, v1, p1}, Lio/rong/imlib/RongIMClient;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    return-void
.end method

.method public getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z
    .locals 3

    .line 1508
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1512
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 1516
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;

    .line 1517
    iget-object v2, v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1519
    iget-boolean p1, v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->isGathered:Z

    return p1
.end method

.method protected initFragment(Landroid/net/Uri;)V
    .locals 9

    .line 164
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initFragment "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x8

    new-array v0, v0, [Lio/rong/imlib/model/Conversation$ConversationType;

    .line 165
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x3

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x4

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x5

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x6

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x7

    aput-object v1, v0, v4

    .line 167
    array-length v1, v0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x0

    if-ge v4, v1, :cond_1

    .line 171
    aget-object v6, v0, v4

    .line 172
    invoke-virtual {v6}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 173
    new-instance v7, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;

    invoke-direct {v7, p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;)V

    .line 174
    iput-object v6, v7, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 175
    invoke-virtual {v6}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "true"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iput-boolean v5, v7, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->isGathered:Z

    .line 176
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 180
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "type"

    .line 181
    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 183
    array-length v1, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_3

    .line 186
    aget-object v6, v0, v4

    .line 187
    invoke-virtual {v6}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 188
    new-instance p1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;

    invoke-direct {p1, p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;)V

    .line 189
    iput-object v6, p1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 190
    iput-boolean v2, p1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->isGathered:Z

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 197
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->clear()V

    .line 198
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 200
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    goto :goto_3

    .line 202
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v0, "\u83b7\u53d6\u7528\u6237\u767b\u5f55\u4fe1\u606f\u5931\u8d25."

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    :goto_3
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isUser:Z

    if-nez p1, :cond_5

    const-string p1, "salesmen_extra_flag"

    .line 206
    invoke-static {p1}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object v0

    const v1, 0x5f5e100

    .line 207
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v1, v4, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 209
    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setMessageDirection(Lio/rong/imlib/model/Message$MessageDirection;)V

    .line 211
    new-instance v1, Lio/rong/imlib/model/Message$ReceivedStatus;

    invoke-direct {v1, v2}, Lio/rong/imlib/model/Message$ReceivedStatus;-><init>(I)V

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setReceivedStatus(Lio/rong/imlib/model/Message$ReceivedStatus;)V

    const/4 v1, -0x1

    .line 212
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/rong/imlib/model/Message;->setSenderUserId(Ljava/lang/String;)V

    .line 213
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v0, v2}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Message;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v0

    .line 214
    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setExtra(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v0, v2}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 216
    sget-object p1, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setUnreadType(Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    const-wide/16 v4, 0x0

    .line 217
    invoke-virtual {v0, v4, v5}, Lio/rong/imkit/model/UIConversation;->setUIConversationTime(J)V

    const-string p1, "technician_extra_flag"

    .line 219
    invoke-static {p1}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object v6

    const v7, 0xbebc200

    .line 220
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v7, v8, v6}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v6

    .line 222
    sget-object v7, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/Message;->setMessageDirection(Lio/rong/imlib/model/Message$MessageDirection;)V

    .line 223
    new-instance v7, Lio/rong/imlib/model/Message$ReceivedStatus;

    invoke-direct {v7, v3}, Lio/rong/imlib/model/Message$ReceivedStatus;-><init>(I)V

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/Message;->setReceivedStatus(Lio/rong/imlib/model/Message$ReceivedStatus;)V

    .line 224
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lio/rong/imlib/model/Message;->setSenderUserId(Ljava/lang/String;)V

    .line 225
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v6, v2}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Message;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v1

    .line 226
    invoke-virtual {v1, p1}, Lio/rong/imkit/model/UIConversation;->setExtra(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0, v2}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 228
    sget-object p1, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setUnreadType(Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    .line 229
    invoke-virtual {v0, v4, v5}, Lio/rong/imkit/model/UIConversation;->setUIConversationTime(J)V

    .line 231
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 232
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, v1, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 235
    :cond_5
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->DISCONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 236
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v0, "RongCloud haven\'t been connected yet, so the conversation list display blank !!!"

    invoke-static {p1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iput-boolean v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isShowWithoutConnected:Z

    goto :goto_4

    .line 239
    :cond_6
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConfigConversationTypes()[Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;)V

    :goto_4
    return-void
.end method

.method protected onAddHeaderView()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 429
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 430
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->netWorkBar:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 148
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/UriFragment;->onCreate(Landroid/os/Bundle;)V

    .line 149
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "arg_is_root_key"

    .line 151
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    const-string v0, "arg_is_sale_key"

    .line 152
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isSaleList:Z

    .line 155
    :cond_0
    iput-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mThis:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    .line 156
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    .line 157
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mConversationsConfig:Ljava/util/List;

    .line 158
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 159
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 160
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/manager/InternalModuleManager;->onLoaded()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c0121

    const/4 v0, 0x0

    .line 244
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09031d

    .line 245
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f09033e

    .line 246
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 247
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1002e0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x7f090369

    .line 248
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ListView;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    .line 249
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 250
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->inflateHeaderView()V

    .line 251
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 252
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 253
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-nez p2, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-boolean p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    invoke-virtual {p0, p2, p3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onResolveAdapter(Landroid/content/Context;Z)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    .line 257
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p2, p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->setOnPortraitItemClick(Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;)V

    .line 258
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 1533
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mThis:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 1534
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mThis:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 1535
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onDestroy()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$AudioListenedEvent;)V
    .locals 5

    .line 490
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$AudioListenedEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 491
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 492
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 493
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 496
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 498
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 499
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_2

    .line 501
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 502
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v3

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getLatestMessageId()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 503
    invoke-virtual {v1, p1, v2}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Message;Z)V

    .line 504
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v0, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ClearConversationEvent;)V
    .locals 2

    .line 1064
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "ClearConversationEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ClearConversationEvent;->getTypes()Ljava/util/List;

    move-result-object p1

    .line 1067
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 1068
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_0

    .line 1069
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1073
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 1074
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConnectEvent;)V
    .locals 2

    .line 815
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConnectEvent :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isShowWithoutConnected:Z

    if-eqz p1, :cond_0

    .line 817
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConfigConversationTypes()[Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;)V

    const/4 p1, 0x0

    .line 818
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isShowWithoutConnected:Z

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationNotificationEvent;)V
    .locals 4

    .line 1135
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationNotificationEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationNotificationEvent;->getTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 1137
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 1138
    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getNotificationStatus()Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationNotificationEvent;->getStatus()Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1139
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationNotificationEvent;->getStatus()Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/rong/imkit/model/UIConversation;->setNotificationStatus(Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;)V

    .line 1140
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v0, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    .line 1143
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationRemoveEvent;)V
    .locals 2

    .line 1058
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "ConversationRemoveEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1059
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationRemoveEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 1060
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationRemoveEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationTopEvent;)V
    .locals 4

    .line 1034
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "ConversationTopEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1035
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationTopEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 1036
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationTopEvent;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 1037
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 1039
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2

    .line 1040
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1041
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 1042
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v2

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationTopEvent;->isTop()Z

    move-result p1

    if-eq v2, p1, :cond_2

    .line 1043
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setTop(Z)V

    .line 1044
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 1045
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result p1

    .line 1046
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    if-ne p1, v1, :cond_1

    .line 1048
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0, p1, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 1050
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationUnreadEvent;)V
    .locals 5

    .line 1014
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "ConversationUnreadEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1015
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationUnreadEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 1016
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationUnreadEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    .line 1017
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1019
    :cond_0
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v1

    :goto_0
    if-ltz v1, :cond_2

    .line 1021
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    .line 1022
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v3

    .line 1023
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 1024
    invoke-virtual {v4, v0, p1}, Lio/rong/imkit/model/UIConversation;->clearUnRead(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    if-lt v1, v2, :cond_2

    if-gt v1, v3, :cond_2

    .line 1026
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v1, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    .line 1030
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$CreateDiscussionEvent;)V
    .locals 4

    .line 823
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "createDiscussionEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$CreateDiscussionEvent;->getDiscussionId()Ljava/lang/String;

    move-result-object v0

    .line 825
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 827
    :cond_0
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 828
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v3, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;

    invoke-direct {v3, p0, v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;Lio/rong/imkit/model/Event$CreateDiscussionEvent;)V

    invoke-virtual {v1, v2, v0, v3}, Lio/rong/imlib/RongIMClient;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$DraftEvent;)V
    .locals 6

    .line 862
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$DraftEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 863
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$DraftEvent;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 864
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 866
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Draft : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 868
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    .line 869
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    if-eqz v2, :cond_1

    invoke-virtual {v3, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v3

    goto :goto_0

    :cond_1
    invoke-virtual {v3, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v3

    .line 870
    :goto_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    new-instance v5, Lcom/yanhua/femv2/fragment/RongConversationListFragment$11;

    invoke-direct {v5, p0, v3, p1, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$11;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;ILio/rong/imkit/model/Event$DraftEvent;Z)V

    invoke-virtual {v4, v0, v1, v5}, Lio/rong/imlib/RongIMClient;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageDeleteEvent;)V
    .locals 6

    .line 1078
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "MessageDeleteEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1082
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageDeleteEvent;->getMessageIds()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getLatestMessageId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1083
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationGatherState()Z

    move-result v3

    .line 1084
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v4

    .line 1085
    invoke-direct {p0, v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v3, :cond_1

    .line 1088
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$12;

    invoke-direct {v0, p0, v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$12;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V

    const/4 v3, 0x1

    new-array v3, v3, [Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    .line 1105
    invoke-virtual {v4, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    aput-object v2, v3, v1

    .line 1088
    invoke-virtual {p1, v0, v3}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_2

    .line 1107
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$13;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$13;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageLeftEvent;)V
    .locals 0

    .line 602
    iget p1, p1, Lio/rong/imkit/model/Event$MessageLeftEvent;->left:I

    if-nez p1, :cond_0

    .line 603
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->syncUnreadCount()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageRecallEvent;)V
    .locals 7

    .line 655
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "MessageRecallEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 659
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    .line 660
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->getMessageId()I

    move-result v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getLatestMessageId()I

    move-result v5

    if-ne v4, v5, :cond_2

    .line 661
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getConversationGatherState()Z

    move-result v4

    .line 662
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v5, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v5}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v5

    .line 663
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v4, :cond_1

    .line 666
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$6;

    invoke-direct {v0, p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$6;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v2, v2, [Lio/rong/imlib/model/Conversation$ConversationType;

    .line 683
    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    aput-object v3, v2, v1

    .line 666
    invoke-virtual {p1, v0, v2}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_2

    .line 685
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$7;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$7;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessagesClearEvent;)V
    .locals 4

    .line 1149
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "MessagesClearEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 1151
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    .line 1152
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1154
    :cond_0
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result p1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    :goto_0
    if-ltz p1, :cond_2

    .line 1156
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 1157
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->clearLastMessage()V

    .line 1158
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0, p1, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;)V
    .locals 6

    .line 1164
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1165
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 1166
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 1167
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 1169
    :cond_0
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1170
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    .line 1171
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v3

    .line 1172
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1173
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v5, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_2

    .line 1175
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 1176
    sget-object v5, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p1, v5}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 1177
    invoke-virtual {v1, p1, v4}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Message;Z)V

    if-lt v0, v2, :cond_2

    if-gt v0, v3, :cond_2

    .line 1179
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v0, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageEvent;)V
    .locals 14

    .line 536
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->leftOfflineMsg:I

    .line 537
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 538
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 539
    iget-boolean v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    if-eqz v2, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const v3, 0x5f5e100

    if-le v2, v3, :cond_0

    .line 540
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->resetPrivateGroupUnreadCount(Ljava/lang/String;)V

    .line 542
    :cond_0
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 545
    :cond_1
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    .line 546
    invoke-virtual {p0, v2, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->shouldFilterConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 547
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v3

    .line 548
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v4

    .line 549
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v6

    invoke-virtual {p0, v5, v6}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->shouldUpdateConversation(Lio/rong/imlib/model/Message;I)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 550
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    const-string v6, " "

    if-lez v5, :cond_7

    .line 551
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 554
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v7, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v7

    goto :goto_0

    .line 556
    :cond_2
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v7, v2, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v7

    :goto_0
    if-gez v7, :cond_3

    .line 562
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3, v0, v5}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Message;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v3

    .line 563
    invoke-direct {p0, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result v4

    .line 564
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v5, v3, v4}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 565
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    .line 566
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2

    .line 568
    :cond_3
    iget-object v8, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v8, v7}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/rong/imkit/model/UIConversation;

    .line 569
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v9

    invoke-virtual {v9}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v9

    invoke-virtual {v8}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v11

    cmp-long v13, v9, v11

    if-lez v13, :cond_5

    .line 570
    invoke-virtual {v8, v0, v5}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Message;Z)V

    .line 571
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v5, v7}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 572
    invoke-direct {p0, v8}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result v5

    if-ne v5, v7, :cond_4

    .line 574
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v7, v8, v5}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    if-lt v5, v3, :cond_6

    if-gt v5, v4, :cond_6

    .line 576
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v7

    sub-int v7, v5, v7

    iget-object v9, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v9}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v9

    add-int/2addr v7, v9

    invoke-virtual {v4, v7}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3, v5, v4, v7}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    .line 579
    :cond_4
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v7, v8, v5}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    if-lt v5, v3, :cond_6

    if-gt v5, v4, :cond_6

    .line 581
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 585
    :cond_5
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ignore update message "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_1
    move-object v3, v8

    .line 589
    :goto_2
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "conversation unread count : "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    :cond_7
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v3

    if-nez v3, :cond_8

    .line 593
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->syncUnreadCount()V

    .line 596
    :cond_8
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OnReceiveMessageEvent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;)V
    .locals 2

    .line 1002
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "PublicServiceFollowableEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;->isFollow()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1004
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 1007
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$QuitDiscussionEvent;)V
    .locals 2

    .line 1187
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "QuitDiscussionEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$QuitDiscussionEvent;->getDiscussionId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$QuitGroupEvent;)V
    .locals 2

    .line 1192
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "QuitGroupEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1193
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$QuitGroupEvent;->getGroupId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptEvent;)V
    .locals 6

    .line 471
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 472
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 473
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 476
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v1

    .line 477
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-nez v0, :cond_1

    if-ltz v1, :cond_1

    .line 479
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 480
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/ReadReceiptMessage;

    .line 481
    invoke-virtual {p1}, Lio/rong/message/ReadReceiptMessage;->getLastMessageSendTime()J

    move-result-wide v2

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-ltz p1, :cond_1

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationSenderId()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 482
    sget-object p1, Lio/rong/imlib/model/Message$SentStatus;->READ:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 483
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v1, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;)V
    .locals 7

    .line 710
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "RemoteMessageRecallEvent"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 714
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    .line 715
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 716
    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationGatherState()Z

    move-result v4

    .line 717
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v5, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v5}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v5

    .line 718
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v4, :cond_1

    .line 721
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;

    invoke-direct {v0, p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V

    const/4 v3, 0x1

    new-array v3, v3, [Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    .line 740
    invoke-virtual {v4, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    aput-object v2, v3, v1

    .line 721
    invoke-virtual {p1, v0, v3}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_2

    .line 742
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$SyncReadStatusEvent;)V
    .locals 5

    .line 444
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$SyncReadStatusEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 445
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$SyncReadStatusEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    .line 446
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 449
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SyncReadStatusEvent "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    .line 451
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v2

    .line 453
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 454
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v3

    goto :goto_0

    .line 456
    :cond_1
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v3

    :goto_0
    if-ltz v3, :cond_2

    .line 460
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 461
    invoke-virtual {v4, v0, p1}, Lio/rong/imkit/model/UIConversation;->clearUnRead(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    if-lt v3, v1, :cond_2

    if-gt v3, v2, :cond_2

    .line 463
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    sub-int v1, v3, v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v3, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    .line 467
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/GroupUserInfo;)V
    .locals 8

    .line 945
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GroupUserInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 947
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    .line 948
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v1

    .line 949
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 952
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 953
    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getConversationSenderId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 954
    invoke-virtual {v4, p1}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imkit/model/GroupUserInfo;)V

    if-lt v3, v2, :cond_0

    if-gt v3, v1, :cond_0

    .line 956
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v6

    sub-int v6, v3, v6

    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v7}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4, v3, v5, v6}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V
    .locals 3

    .line 810
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ConnectionStatus, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->setNotificationBarVisibility(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Discussion;)V
    .locals 8

    .line 921
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Discussion: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Discussion;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Discussion;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 923
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v0

    .line 924
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    .line 926
    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 927
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v2

    goto :goto_0

    .line 929
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imlib/model/Discussion;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v2

    :goto_0
    if-ltz v2, :cond_2

    const/4 v3, 0x0

    :goto_1
    if-ne v3, v2, :cond_2

    .line 934
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 935
    invoke-virtual {v4, p1}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Discussion;)V

    if-lt v3, v1, :cond_1

    if-gt v3, v0, :cond_1

    .line 937
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v6

    sub-int v6, v3, v6

    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v7}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4, v3, v5, v6}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Group;)V
    .locals 8

    .line 901
    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 903
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Group: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    .line 905
    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 906
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v1

    .line 907
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    .line 910
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 911
    invoke-virtual {v4, p1}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Group;)V

    if-lt v3, v2, :cond_1

    if-gt v3, v1, :cond_1

    .line 913
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    sub-int v6, v3, v2

    invoke-virtual {v5}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4, v3, v5, v6}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Message;)V
    .locals 8

    .line 769
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    .line 770
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    .line 771
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isCanExe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 773
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->shouldFilterConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 775
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    .line 776
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isConfigured(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v3

    if-lez v3, :cond_6

    if-eqz v2, :cond_1

    .line 777
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    :goto_0
    if-gez v0, :cond_2

    .line 780
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1, v2}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Message;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object p1

    .line 781
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result v0

    .line 782
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, p1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 783
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    .line 784
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    goto/16 :goto_1

    .line 786
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 787
    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide v3

    .line 788
    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getLatestMessageId()I

    move-result v5

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v6

    if-ne v5, v6, :cond_3

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v6, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v6, :cond_3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v5

    sget-object v6, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v5, v6, :cond_3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v5

    sget-object v6, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v5, v6, :cond_3

    .line 789
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/RongIMClient;->getDeltaTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 792
    :cond_3
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_4

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getLatestMessageId()I

    move-result v3

    if-gez v3, :cond_6

    .line 793
    :cond_4
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 794
    invoke-virtual {v1, p1, v2}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Message;Z)V

    .line 795
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getPosition(Lio/rong/imkit/model/UIConversation;)I

    move-result p1

    .line 796
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v2, v1, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    if-ne v0, p1, :cond_5

    .line 798
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0, p1, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    .line 800
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    :cond_6
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 6

    .line 985
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v1, "PublicServiceProfile"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    .line 987
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 990
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIConversation;

    .line 991
    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    if-nez v1, :cond_0

    .line 992
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lio/rong/imkit/model/UIConversation;->setUIConversationTitle(Ljava/lang/String;)V

    .line 993
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIConversation;->setIconUrl(Landroid/net/Uri;)V

    .line 994
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    sub-int v1, v2, v1

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1, v2, v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/UserInfo;)V
    .locals 8

    .line 965
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UserInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 966
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    .line 967
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLastVisiblePosition()I

    move-result v1

    .line 968
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    .line 970
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 971
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIConversation;

    .line 972
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imkit/model/UIConversation;->hasNickname(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 973
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    const-string v5, "has nick name"

    invoke-static {v4, v5}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 975
    :cond_0
    invoke-virtual {v4, p1}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/UserInfo;)V

    if-lt v3, v2, :cond_1

    if-gt v3, v1, :cond_1

    .line 977
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    sub-int v6, v3, v2

    invoke-virtual {v5}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v4, v3, v5, v6}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onFinishLoadConversationList(I)V
    .locals 0

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1277
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result p1

    sub-int/2addr p3, p1

    if-ltz p3, :cond_4

    .line 1278
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result p1

    if-ge p3, p1, :cond_4

    .line 1279
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIConversation;

    .line 1280
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    .line 1281
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 1282
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p1, p2, p3}, Lio/rong/imkit/RongIM;->startSubConversationList(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_0

    .line 1284
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p4

    invoke-virtual {p4}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object p4

    if-eqz p4, :cond_1

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p4

    invoke-virtual {p4}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object p4

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p5

    invoke-interface {p4, p5, p2, p1}, Lio/rong/imkit/RongIM$ConversationListBehaviorListener;->onConversationClick(Landroid/content/Context;Landroid/view/View;Lio/rong/imkit/model/UIConversation;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    :cond_1
    const p2, 0x5f5e100

    .line 1288
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    const-string p5, "arg_is_sale_key"

    if-ne p2, p4, :cond_2

    .line 1290
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p2, 0x1

    .line 1291
    invoke-virtual {p1, p5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1292
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_2
    const p2, 0xbebc200

    .line 1295
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    const/4 v0, 0x0

    if-ne p2, p4, :cond_3

    .line 1297
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/activity/tech/ConversationServiceListActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1298
    invoke-virtual {p1, p5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1299
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 1302
    :cond_3
    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 1303
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getUIConversationTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p4, p3, p5, p1}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 1310
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result p1

    sub-int/2addr p3, p1

    if-ltz p3, :cond_4

    .line 1311
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result p1

    if-ge p3, p1, :cond_4

    .line 1312
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIConversation;

    .line 1313
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    .line 1314
    iget-boolean p4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->isRootList:Z

    const/4 p5, 0x1

    if-eqz p4, :cond_1

    const p4, 0x5f5e100

    if-eq p4, p3, :cond_0

    const p4, 0xbebc200

    if-ne p4, p3, :cond_1

    :cond_0
    return p5

    .line 1318
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 1319
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object p3

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    invoke-interface {p3, p4, p2, p1}, Lio/rong/imkit/RongIM$ConversationListBehaviorListener;->onConversationLongClick(Landroid/content/Context;Landroid/view/View;Lio/rong/imkit/model/UIConversation;)Z

    move-result p2

    if-eqz p2, :cond_2

    return p5

    .line 1325
    :cond_2
    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 1326
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->buildMultiDialog(Lio/rong/imkit/model/UIConversation;)V

    return p5

    .line 1329
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->buildSingleDialog(Lio/rong/imkit/model/UIConversation;)V

    return p5

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public onMainThread(Lcom/yanhua/femv2/model/tech/PrivateGroupEvent;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 1197
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/PrivateGroupEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->resetPrivateGroupMember(Ljava/lang/String;Z)V

    return-void
.end method

.method public onPortraitItemClick(Landroid/view/View;Lio/rong/imkit/model/UIConversation;)V
    .locals 3

    .line 1241
    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 1242
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1243
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lio/rong/imkit/RongIM;->startSubConversationList(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;)V

    goto :goto_0

    .line 1245
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1246
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, p1, v2}, Lio/rong/imkit/RongIM$ConversationListBehaviorListener;->onConversationPortraitClick(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 1252
    invoke-virtual {p2, v0}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 1253
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getUIConversationTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p1, v2, p2}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onPortraitItemLongClick(Landroid/view/View;Lio/rong/imkit/model/UIConversation;)Z
    .locals 4

    .line 1259
    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 1260
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1261
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getConversationListBehaviorListener()Lio/rong/imkit/RongIM$ConversationListBehaviorListener;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {p2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, p1, v3}, Lio/rong/imkit/RongIM$ConversationListBehaviorListener;->onConversationPortraitLongClick(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 1267
    :cond_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1268
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->buildMultiDialog(Lio/rong/imkit/model/UIConversation;)V

    return v1

    .line 1271
    :cond_1
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->buildSingleDialog(Lio/rong/imkit/model/UIConversation;)V

    return v1
.end method

.method public onResolveAdapter(Landroid/content/Context;Z)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;
    .locals 1

    .line 439
    new-instance v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-direct {v0, p1, p2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    .line 440
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    return-object p1
.end method

.method public onResume()V
    .locals 3

    .line 263
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onResume()V

    .line 264
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongIM;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lio/rong/push/RongPushClient;->clearAllNotifications(Landroid/content/Context;)V

    .line 266
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->setNotificationBarVisibility(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V

    return-void
.end method

.method public onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    return-void
.end method

.method public onUnreadCountChanged()V
    .locals 0

    return-void
.end method

.method public shouldFilterConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public shouldUpdateConversation(Lio/rong/imlib/model/Message;I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public updateListItem(Lio/rong/imkit/model/UIConversation;)V
    .locals 4

    .line 529
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 531
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mAdapter:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->mList:Landroid/widget/ListView;

    invoke-virtual {v0, p1, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_0
    return-void
.end method
