.class public Lcom/yanhua/femv2/adapter/RongConversationListAdapter;
.super Lio/rong/imkit/widget/adapter/BaseAdapter;
.source "RongConversationListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;,
        Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;,
        Lcom/yanhua/femv2/adapter/RongConversationListAdapter$OnPortraitItemClick;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/adapter/BaseAdapter<",
        "Lio/rong/imkit/model/UIConversation;",
        ">;"
    }
.end annotation


# static fields
.field public static final SALESMEN_EXTRA_FLAG:Ljava/lang/String; = "salesmen_extra_flag"

.field private static final TAG:Ljava/lang/String; = "ConversationListAdapter"

.field public static final TECHNICIAN_EXTRA_FLAG:Ljava/lang/String; = "technician_extra_flag"


# instance fields
.field private isRootList:Z

.field mContext:Landroid/content/Context;

.field mInflater:Landroid/view/LayoutInflater;

.field private mOnPortraitItemClick:Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lio/rong/imkit/widget/adapter/BaseAdapter;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    .line 46
    iput-boolean p2, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->isRootList:Z

    .line 47
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mOnPortraitItemClick:Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;

    return-object p0
.end method

.method private newCustomView()Landroid/view/View;
    .locals 3

    .line 317
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f0c0167

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 318
    new-instance v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)V

    const v2, 0x7f090362

    .line 319
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->layout:Landroid/view/View;

    const v2, 0x7f090359

    .line 320
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->leftImageLayout:Landroid/view/View;

    const v2, 0x7f09035a

    .line 321
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->rightImageLayout:Landroid/view/View;

    const v2, 0x7f0903b7

    .line 322
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->leftUnReadView:Landroid/view/View;

    const v2, 0x7f0903b8

    .line 323
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->rightUnReadView:Landroid/view/View;

    const v2, 0x7f090368

    .line 324
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/widget/AsyncImageView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    const v2, 0x7f09038f

    .line 325
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/widget/AsyncImageView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    const v2, 0x7f09031b

    .line 327
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->customTextView:Landroid/widget/TextView;

    const v2, 0x7f0903b1

    .line 328
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    const v2, 0x7f0903b6

    .line 329
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    const v2, 0x7f0903b3

    .line 330
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    const v2, 0x7f0903b4

    .line 331
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    const v2, 0x7f090258

    .line 332
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->memberCountTv:Landroid/widget/TextView;

    .line 333
    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method protected bindView(Landroid/view/View;ILio/rong/imkit/model/UIConversation;)V
    .locals 11

    .line 112
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;

    if-eqz p3, :cond_19

    .line 115
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->getConversationTemplate(Ljava/lang/String;)Lio/rong/imkit/widget/provider/IContainerItemProvider$ConversationProvider;

    move-result-object v0

    const-string v1, "technician_extra_flag"

    const-string v2, "salesmen_extra_flag"

    const/4 v3, 0x0

    if-nez v0, :cond_0

    const-string p2, "ConversationListAdapter"

    const-string v0, "provider is null"

    .line 117
    invoke-static {p2, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_a

    .line 119
    :cond_0
    instance-of v4, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    if-eqz v4, :cond_1

    .line 120
    move-object p2, p1

    check-cast p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    iget-object p2, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->customTextView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 122
    :cond_1
    iget-object v4, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v4, v0}, Lio/rong/imkit/widget/ProviderContainerView;->inflate(Lio/rong/imkit/widget/provider/IContainerItemProvider;)Landroid/view/View;

    move-result-object v4

    .line 123
    invoke-interface {v0, v4, p2, p3}, Lio/rong/imkit/widget/provider/IContainerItemProvider;->bindView(Landroid/view/View;ILjava/lang/Object;)V

    .line 126
    :goto_0
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 127
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0801ac

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 129
    :cond_2
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0801ab

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 132
    :goto_1
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/rong/imkit/RongContext;->getConversationProviderTag(Ljava/lang/String;)Lio/rong/imkit/model/ConversationProviderTag;

    move-result-object p2

    .line 134
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v4, 0x7f0e007b

    const v5, 0x7f0e0072

    if-eqz v0, :cond_4

    .line 136
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->customTextView:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    const v6, 0x7f1000ee

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    const v4, 0x7f0e0072

    goto :goto_2

    .line 137
    :cond_4
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 139
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->customTextView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    const v6, 0x7f1000ef

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 141
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    .line 142
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const v7, 0x5f5e100

    if-le v6, v7, :cond_6

    if-eqz v0, :cond_6

    .line 144
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v0

    if-eqz v0, :cond_6

    const v0, 0xbebc200

    if-le v6, v0, :cond_3

    goto :goto_2

    .line 151
    :cond_6
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v4}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const v4, 0x7f080136

    goto :goto_2

    .line 153
    :cond_7
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v4}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const v4, 0x7f080135

    goto :goto_2

    :cond_8
    const v4, 0x7f080137

    .line 161
    :goto_2
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result v0

    const/4 v5, 0x1

    const v6, 0x7f0801f4

    const v7, 0x7f100353

    const/16 v8, 0x63

    const/4 v9, 0x0

    const/16 v10, 0x8

    if-ne v0, v5, :cond_10

    .line 162
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 163
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    new-instance v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$1;

    invoke-direct {v0, p0, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    new-instance v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$2;

    invoke-direct {v0, p0, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$2;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 181
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_c

    .line 182
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_3

    .line 185
    :cond_9
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationGatherState()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 186
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_4

    .line 187
    :cond_a
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_b

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_b

    .line 188
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_4

    .line 190
    :cond_b
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_4

    .line 183
    :cond_c
    :goto_3
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    .line 194
    :goto_4
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-lez p2, :cond_f

    .line 195
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 196
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftUnReadView:Landroid/view/View;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->setUnReadViewLayoutParams(Landroid/view/View;Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    .line 197
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object p2

    sget-object v0, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {p2, v0}, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e

    .line 198
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-le p2, v8, :cond_d

    .line 199
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 201
    :cond_d
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    :goto_5
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 205
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_6

    .line 207
    :cond_e
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 208
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    const v0, 0x7f0801f8

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_6

    .line 211
    :cond_f
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 212
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 215
    :goto_6
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v10}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_a

    .line 216
    :cond_10
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result v0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_16

    .line 217
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 218
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    new-instance v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$3;

    invoke-direct {v0, p0, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$3;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    new-instance v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;

    invoke-direct {v0, p0, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$4;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 235
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationGatherState()Z

    move-result p2

    if-eqz p2, :cond_11

    .line 236
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_7

    .line 237
    :cond_11
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_12

    .line 238
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_7

    .line 240
    :cond_12
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9, v4}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    .line 243
    :goto_7
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-lez p2, :cond_15

    .line 244
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 245
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightUnReadView:Landroid/view/View;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->setUnReadViewLayoutParams(Landroid/view/View;Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    .line 246
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object p2

    sget-object v0, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {p2, v0}, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 247
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-le p2, v8, :cond_13

    .line 249
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 251
    :cond_13
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    :goto_8
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_9

    .line 256
    :cond_14
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 257
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    const v0, 0x7f0801f9

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_9

    .line 260
    :cond_15
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 261
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 264
    :goto_9
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p2, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_a

    .line 266
    :cond_16
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_18

    .line 270
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v10}, Landroid/view/View;->setVisibility(I)V

    .line 271
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p2, v10}, Landroid/view/View;->setVisibility(I)V

    .line 276
    :goto_a
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_17

    .line 277
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    .line 278
    :cond_17
    iget-object p2, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 279
    check-cast p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->memberCountTv:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUIConversationTime()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 267
    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "the portrait position is wrong!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    :goto_b
    return-void
.end method

.method protected bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 27
    check-cast p3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIConversation;)V

    return-void
.end method

.method public findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I
    .locals 2

    .line 51
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    :goto_0
    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_1

    .line 55
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 56
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    return v1
.end method

.method public findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v0

    :goto_0
    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_1

    .line 70
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    return v1
.end method

.method public getItemByTargetId(Ljava/lang/String;)Lio/rong/imkit/model/UIConversation;
    .locals 3

    const/4 v0, 0x0

    .line 285
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 286
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 287
    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 40
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIConversation;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    int-to-long v0, p1

    :goto_0
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 81
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 82
    iget-boolean v1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->isRootList:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object v1

    const-string v2, "salesmen_extra_flag"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 83
    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getExtra()Ljava/lang/String;

    move-result-object v0

    const-string v1, "technician_extra_flag"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p2, :cond_1

    .line 84
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;

    if-nez v0, :cond_2

    .line 85
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->newCustomView()Landroid/view/View;

    move-result-object p2

    .line 87
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/widget/adapter/BaseAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected newView(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 92
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const/4 p2, 0x0

    check-cast p2, Landroid/view/ViewGroup;

    const p3, 0x7f0c012f

    invoke-virtual {p1, p3, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 93
    new-instance p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)V

    const p3, 0x7f090362

    .line 94
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    const p3, 0x7f090359

    .line 95
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    const p3, 0x7f09035a

    .line 96
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    const p3, 0x7f0903b7

    .line 97
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftUnReadView:Landroid/view/View;

    const p3, 0x7f0903b8

    .line 98
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightUnReadView:Landroid/view/View;

    const p3, 0x7f090368

    .line 99
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    const p3, 0x7f09038f

    .line 100
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    const p3, 0x7f09031b

    .line 101
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/ProviderContainerView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    const p3, 0x7f0903b1

    .line 102
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    const p3, 0x7f0903b6

    .line 103
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    const p3, 0x7f0903b3

    .line 104
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    const p3, 0x7f0903b4

    .line 105
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    .line 106
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public setOnPortraitItemClick(Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mOnPortraitItemClick:Lio/rong/imkit/widget/adapter/ConversationListAdapter$OnPortraitItemClick;

    return-void
.end method

.method protected setUnReadViewLayoutParams(Landroid/view/View;Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V
    .locals 3

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 296
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 297
    sget-object v2, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    if-ne p2, v2, :cond_0

    .line 298
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f070115

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 299
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 300
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f070119

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 301
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f07011a

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    goto :goto_0

    .line 303
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07011d

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 304
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 305
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07011b

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 306
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f07011c

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 309
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
