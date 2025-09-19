.class public Lcom/yanhua/femv2/adapter/GroupMemberAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "GroupMemberAdapter.java"

# interfaces
.implements Landroid/widget/SectionIndexer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private selectedFriendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation
.end field

.field viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->selectedFriendList:Ljava/util/List;

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/adapter/GroupMemberAdapter;)Ljava/util/List;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->selectedFriendList:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getPositionForSection(I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 127
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 128
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getCapWords()Ljava/lang/String;

    move-result-object v2

    .line 129
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, p1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getSectionForPosition(I)I
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getCapWords()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    return p1
.end method

.method public getSections()[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSelectedFriends()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->selectedFriendList:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    .line 85
    new-instance p2, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    .line 86
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00bb

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 87
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    const v0, 0x7f0901c0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 88
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    const v0, 0x7f090286

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    .line 89
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    const v0, 0x7f0900b3

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->tvLetter:Landroid/widget/TextView;

    .line 90
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    const v0, 0x7f090406

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->select_chechbox:Landroid/widget/CheckBox;

    .line 91
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    .line 95
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 96
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 97
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object p3

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p3

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    .line 101
    invoke-virtual {v0, p3}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p3

    const v0, 0x7f0e005f

    .line 102
    invoke-virtual {p3, v0}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p3

    .line 103
    invoke-virtual {p3, v0}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p3

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 104
    invoke-virtual {p3, v0}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 105
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;->select_chechbox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/GroupMemberAdapter;Lcom/yanhua/femv2/model/tech/UserInfo;)V

    invoke-virtual {p3, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
