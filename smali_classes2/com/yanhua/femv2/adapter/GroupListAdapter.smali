.class public Lcom/yanhua/femv2/adapter/GroupListAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "GroupListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mObjects:Ljava/util/List;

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

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    .line 63
    new-instance p2, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/GroupListAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    .line 64
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00b7

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 65
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    const v0, 0x7f0901c0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 66
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    const v0, 0x7f090286

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;->groupName:Landroid/widget/TextView;

    .line 67
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    .line 71
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 72
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/GroupListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 73
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getName()Ljava/lang/String;

    move-result-object p3

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;->groupName:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->context:Landroid/content/Context;

    invoke-static {p3}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p3

    .line 76
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/GroupListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getAvatar()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/URLUtil;->getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p3, 0x7f0e005f

    .line 77
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 78
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/GroupListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 79
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;)V"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
