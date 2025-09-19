.class public Lcom/yanhua/femv2/adapter/ImageItemAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "ImageItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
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

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TranslateInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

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

    .line 58
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00c6

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 59
    new-instance p3, Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;

    invoke-direct {p3}, Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;-><init>()V

    .line 60
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v0, 0x7f0901cb

    .line 61
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;

    .line 65
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object p1

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    .line 67
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getIcon()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/yanhua/femv2/utils/URLUtil;->getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v0, 0x7f0e005f

    .line 68
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 69
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/ImageItemAdapter$ViewHolder;->icon:Landroid/widget/ImageView;

    .line 70
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TranslateInfo;",
            ">;)V"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 32
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ImageItemAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
