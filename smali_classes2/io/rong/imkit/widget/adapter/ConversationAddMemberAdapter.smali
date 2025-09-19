.class public Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;
.super Lio/rong/imkit/widget/adapter/BaseAdapter;
.source "ConversationAddMemberAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;,
        Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/adapter/BaseAdapter<",
        "Lio/rong/imlib/model/UserInfo;",
        ">;"
    }
.end annotation


# instance fields
.field isDeleteState:Ljava/lang/Boolean;

.field mCreatorId:Ljava/lang/String;

.field private mDeleteIconListener:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;

.field mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Lio/rong/imkit/widget/adapter/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 17
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState:Ljava/lang/Boolean;

    const/4 v1, 0x0

    .line 18
    iput-object v1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mCreatorId:Ljava/lang/String;

    .line 30
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 31
    iput-object v0, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;
    .locals 0

    .line 14
    iget-object p0, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mDeleteIconListener:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;

    return-object p0
.end method


# virtual methods
.method protected bindView(Landroid/view/View;ILio/rong/imlib/model/UserInfo;)V
    .locals 6

    .line 50
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;

    .line 52
    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongAddBtn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x4

    if-nez v0, :cond_4

    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v0

    const-string v5, "RongDelBtn"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    iget-object v0, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberIcon:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {v0, v3}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 64
    iget-object v0, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberDeIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 65
    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 66
    iget-object v0, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberIcon:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$drawable;->rc_default_portrait:I

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/AsyncImageView;->setResource(Ljava/lang/String;I)V

    .line 68
    :cond_1
    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 69
    iget-object v0, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberName:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 71
    :cond_2
    iget-object v0, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberName:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCreatorId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 74
    iget-object p3, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mDeleteIcon:Landroid/widget/ImageView;

    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 75
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mDeleteIcon:Landroid/widget/ImageView;

    new-instance p3, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$1;

    invoke-direct {p3, p0, p2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$1;-><init>(Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;I)V

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 84
    :cond_3
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mDeleteIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 53
    :cond_4
    :goto_1
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberIcon:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p2, v4}, Lio/rong/imkit/widget/AsyncImageView;->setVisibility(I)V

    .line 54
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberDeIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 55
    invoke-virtual {p3}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 56
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberDeIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_ic_setting_friends_add:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 58
    :cond_5
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberDeIcon:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_ic_setting_friends_delete:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 59
    :goto_2
    iget-object p2, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberName:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 60
    iget-object p1, p1, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mDeleteIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_3
    return-void
.end method

.method protected bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 14
    check-cast p3, Lio/rong/imlib/model/UserInfo;

    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->bindView(Landroid/view/View;ILio/rong/imlib/model/UserInfo;)V

    return-void
.end method

.method public getCreatorId()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mCreatorId:Ljava/lang/String;

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .line 90
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 93
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public isDeleteState()Z
    .locals 1

    .line 101
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method protected newView(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 36
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Lio/rong/imkit/R$layout;->rc_item_conversation_member:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 38
    new-instance p2, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;-><init>(Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;)V

    const p3, 0x1020006

    .line 39
    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberIcon:Lio/rong/imkit/widget/AsyncImageView;

    const p3, 0x1020014

    .line 40
    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberName:Landroid/widget/TextView;

    const p3, 0x1020007

    .line 41
    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mDeleteIcon:Landroid/widget/ImageView;

    const p3, 0x1020008

    .line 42
    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$ViewHolder;->mMemberDeIcon:Landroid/widget/ImageView;

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public setCreatorId(Ljava/lang/String;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mCreatorId:Ljava/lang/String;

    return-void
.end method

.method public setDeleteIconListener(Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->mDeleteIconListener:Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter$OnDeleteIconListener;

    return-void
.end method

.method public setDeleteState(Z)V
    .locals 0

    .line 97
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState:Ljava/lang/Boolean;

    return-void
.end method
