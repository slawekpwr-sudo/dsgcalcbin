.class public Lcom/yanhua/femv2/adapter/BrandListAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "BrandListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 29
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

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

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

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
    .locals 2

    if-nez p2, :cond_0

    .line 66
    new-instance p2, Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/BrandListAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    .line 67
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0069

    invoke-virtual {p2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    const v1, 0x7f0901c0

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 70
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result p3

    invoke-direct {v0, v1, p3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    .line 74
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result p3

    invoke-direct {v0, v1, p3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 77
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->context:Landroid/content/Context;

    invoke-static {p3}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p3

    .line 78
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p3, 0x7f0e0054

    .line 79
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p3, 0x7f0e0047

    .line 80
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/BrandListAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 81
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BrandListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
