.class public Lcom/yanhua/femv2/adapter/FriendListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "FriendListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private filterListMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private inflater:Landroid/view/LayoutInflater;

.field private isSelectOnly:Z

.field private listMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private listView:Landroid/widget/ExpandableListView;

.field private sectionKeyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private totalCount:I

.field viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->isSelectOnly:Z

    .line 35
    iput v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    .line 42
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    .line 43
    iput-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    .line 44
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->context:Landroid/content/Context;

    .line 45
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private showData()V
    .locals 3

    .line 110
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->notifyDataSetInvalidated()V

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listView:Landroid/widget/ExpandableListView;

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getGroupCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 114
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    .line 115
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public filterData(Ljava/lang/String;)I
    .locals 7

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 87
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 89
    iget p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    goto :goto_2

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 92
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 93
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 94
    iget-object v3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 95
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 97
    invoke-virtual {v5}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 98
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 100
    :cond_2
    iget-object v3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_3
    move p1, v1

    .line 105
    :goto_2
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->showData()V

    return p1
.end method

.method public getChild(II)Ljava/lang/Object;
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    return-object v1

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_3

    .line 156
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_2

    goto :goto_0

    .line 158
    :cond_2
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public getChildId(II)J
    .locals 0

    mul-int/lit16 p1, p1, 0x3e8

    add-int/2addr p1, p2

    int-to-long p1, p1

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    if-nez p4, :cond_0

    .line 192
    new-instance p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    const/4 p4, 0x0

    invoke-direct {p3, p4}, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/FriendListAdapter$1;)V

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    .line 193
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p5, 0x7f0c00b7

    invoke-virtual {p3, p5, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    .line 194
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    const p5, 0x7f0901c0

    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/ImageView;

    iput-object p5, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 195
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    const p5, 0x7f090286

    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    .line 196
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    const p5, 0x7f090465

    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->state_tv:Landroid/widget/TextView;

    .line 197
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    invoke-virtual {p4, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 199
    :cond_0
    invoke-virtual {p4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    .line 201
    :goto_0
    iget-boolean p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->isSelectOnly:Z

    if-eqz p3, :cond_1

    .line 202
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    const p5, 0x800013

    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setGravity(I)V

    .line 203
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    const/4 p5, -0x1

    iput p5, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 204
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->state_tv:Landroid/widget/TextView;

    const/16 p5, 0x8

    invoke-virtual {p3, p5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 206
    :cond_1
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    invoke-virtual {p4, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 207
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 208
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object p2

    .line 209
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAccount()Ljava/lang/String;

    move-result-object p3

    .line 210
    iget-object p5, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p5, p5, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-boolean p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->isSelectOnly:Z

    if-nez p2, :cond_2

    .line 212
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p2, p2, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->state_tv:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    :cond_2
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p2

    .line 215
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p3

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p2, 0x7f0e005f

    .line 216
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 217
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;

    iget-object p2, p2, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 218
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 138
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 139
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 178
    instance-of p2, p3, Landroid/widget/TextView;

    if-nez p2, :cond_0

    .line 179
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00ba

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 182
    :cond_0
    :try_start_0
    move-object p2, p3

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 184
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p3
.end method

.method public getListView()Landroid/widget/ExpandableListView;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listView:Landroid/widget/ExpandableListView;

    return-object v0
.end method

.method public getTotalCount()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    return v0
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public isSelectOnly()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->isSelectOnly:Z

    return v0
.end method

.method public setData(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    if-eqz p1, :cond_0

    .line 59
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 60
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 61
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 63
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->sectionKeyList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iget v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v2, v1

    iput v2, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->totalCount:I

    goto :goto_0

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterListMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 71
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->showData()V

    return-void
.end method

.method public setListView(Landroid/widget/ExpandableListView;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->listView:Landroid/widget/ExpandableListView;

    return-void
.end method

.method public setSelectOnly(Z)V
    .locals 0

    .line 124
    iput-boolean p1, p0, Lcom/yanhua/femv2/adapter/FriendListAdapter;->isSelectOnly:Z

    return-void
.end method
