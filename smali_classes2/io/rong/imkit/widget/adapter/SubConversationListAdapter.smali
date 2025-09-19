.class public Lio/rong/imkit/widget/adapter/SubConversationListAdapter;
.super Lio/rong/imkit/widget/adapter/ConversationListAdapter;
.source "SubConversationListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field mContext:Landroid/content/Context;

.field mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;-><init>(Landroid/content/Context;)V

    .line 49
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    .line 50
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method protected bindView(Landroid/view/View;ILio/rong/imkit/model/UIConversation;)V
    .locals 7

    .line 78
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;

    .line 81
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->getConversationTemplate(Ljava/lang/String;)Lio/rong/imkit/widget/provider/IContainerItemProvider$ConversationProvider;

    move-result-object v0

    .line 83
    iget-object v1, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/ProviderContainerView;->inflate(Lio/rong/imkit/widget/provider/IContainerItemProvider;)Landroid/view/View;

    move-result-object v1

    .line 85
    invoke-interface {v0, v1, p2, p3}, Lio/rong/imkit/widget/provider/IContainerItemProvider;->bindView(Landroid/view/View;ILjava/lang/Object;)V

    .line 88
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 89
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    iget-object v0, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$color;->rc_conversation_top_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 91
    :cond_0
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    iget-object v0, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$color;->rc_text_color_primary_inverse:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 93
    :goto_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/rong/imkit/RongContext;->getConversationProviderTag(Ljava/lang/String;)Lio/rong/imkit/model/ConversationProviderTag;

    move-result-object p2

    .line 96
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_1

    .line 97
    sget v0, Lio/rong/imkit/R$drawable;->rc_default_group_portrait:I

    goto :goto_1

    .line 98
    :cond_1
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_2

    .line 99
    sget v0, Lio/rong/imkit/R$drawable;->rc_default_discussion_portrait:I

    goto :goto_1

    .line 101
    :cond_2
    sget v0, Lio/rong/imkit/R$drawable;->rc_default_portrait:I

    .line 104
    :goto_1
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x63

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-ne v1, v2, :cond_7

    .line 105
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 107
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 108
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_2

    .line 110
    :cond_3
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p2, v4, v0}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    .line 113
    :goto_2
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-lez p2, :cond_6

    .line 114
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftUnReadView:Landroid/view/View;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->setUnReadViewLayoutParams(Landroid/view/View;Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    .line 116
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object p2

    sget-object v0, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {p2, v0}, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 117
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 118
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-le p2, v3, :cond_4

    .line 119
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    iget-object p3, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lio/rong/imkit/R$string;->rc_message_unread_count:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 121
    :cond_4
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    :goto_3
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_unread_count_bg:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_4

    .line 125
    :cond_5
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 126
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_unread_remind_without_count:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_4

    .line 129
    :cond_6
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 130
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 132
    :goto_4
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_8

    .line 133
    :cond_7
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    .line 134
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 136
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 137
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getIconUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    goto :goto_5

    .line 139
    :cond_8
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p2, v4, v0}, Lio/rong/imkit/widget/AsyncImageView;->setAvatar(Ljava/lang/String;I)V

    .line 142
    :goto_5
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-lez p2, :cond_b

    .line 143
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 144
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 145
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightUnReadView:Landroid/view/View;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->setUnReadViewLayoutParams(Landroid/view/View;Lio/rong/imkit/model/UIConversation$UnreadRemindType;)V

    .line 146
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadType()Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    move-result-object p2

    sget-object v0, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->REMIND_WITH_COUNTING:Lio/rong/imkit/model/UIConversation$UnreadRemindType;

    invoke-virtual {p2, v0}, Lio/rong/imkit/model/UIConversation$UnreadRemindType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 147
    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p2

    if-le p2, v3, :cond_9

    .line 148
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    iget-object p3, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lio/rong/imkit/R$string;->rc_message_unread_count:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 150
    :cond_9
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/model/UIConversation;->getUnReadMessageCount()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :goto_6
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_unread_count_bg:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_7

    .line 154
    :cond_a
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_unread_remind_without_count:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 158
    :cond_b
    :goto_7
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    .line 159
    :cond_c
    invoke-interface {p2}, Lio/rong/imkit/model/ConversationProviderTag;->portraitPosition()I

    move-result p2

    const/4 p3, 0x3

    if-ne p2, p3, :cond_d

    .line 160
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    invoke-virtual {p2, v6}, Landroid/view/View;->setVisibility(I)V

    .line 161
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    return-void

    .line 163
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "the portrait position is wrong!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 19
    check-cast p3, Lio/rong/imkit/model/UIConversation;

    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIConversation;)V

    return-void
.end method

.method public getItemId(I)J
    .locals 2

    .line 26
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIConversation;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 29
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method protected newView(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 55
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Lio/rong/imkit/R$layout;->rc_item_conversation:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 57
    new-instance p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;-><init>(Lio/rong/imkit/widget/adapter/SubConversationListAdapter;)V

    .line 58
    sget p3, Lio/rong/imkit/R$id;->rc_item_conversation:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->layout:Landroid/view/View;

    .line 59
    sget p3, Lio/rong/imkit/R$id;->rc_item1:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageLayout:Landroid/view/View;

    .line 60
    sget p3, Lio/rong/imkit/R$id;->rc_item2:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageLayout:Landroid/view/View;

    .line 61
    sget p3, Lio/rong/imkit/R$id;->rc_unread_view_left:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftUnReadView:Landroid/view/View;

    .line 62
    sget p3, Lio/rong/imkit/R$id;->rc_unread_view_right:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightUnReadView:Landroid/view/View;

    .line 63
    sget p3, Lio/rong/imkit/R$id;->rc_left:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->leftImageView:Lio/rong/imkit/widget/AsyncImageView;

    .line 64
    sget p3, Lio/rong/imkit/R$id;->rc_right:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->rightImageView:Lio/rong/imkit/widget/AsyncImageView;

    .line 65
    sget p3, Lio/rong/imkit/R$id;->rc_content:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/ProviderContainerView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->contentView:Lio/rong/imkit/widget/ProviderContainerView;

    .line 66
    sget p3, Lio/rong/imkit/R$id;->rc_unread_message:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCount:Landroid/widget/TextView;

    .line 67
    sget p3, Lio/rong/imkit/R$id;->rc_unread_message_right:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountRight:Landroid/widget/TextView;

    .line 68
    sget p3, Lio/rong/imkit/R$id;->rc_unread_message_icon:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountIcon:Landroid/widget/ImageView;

    .line 69
    sget p3, Lio/rong/imkit/R$id;->rc_unread_message_icon_right:I

    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/SubConversationListAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/SubConversationListAdapter$ViewHolder;->unReadMsgCountRightIcon:Landroid/widget/ImageView;

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method
