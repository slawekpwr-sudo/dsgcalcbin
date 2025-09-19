.class public Lcom/yanhua/femv2/presenter/BrandAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "BrandAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private allBrands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private selectedIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/presenter/BrandAdapter;)Ljava/util/List;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->allBrands:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getSelectedIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 64
    new-instance p2, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/presenter/BrandAdapter$1;)V

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0068

    invoke-virtual {v0, v1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f09008c

    .line 66
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;->imgView:Landroid/widget/ImageView;

    const v0, 0x7f090406

    .line 67
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p2, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;

    .line 71
    :goto_0
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->allBrands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 73
    iget-object v1, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v1

    .line 74
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getLogo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0054

    .line 75
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f0e0047

    .line 76
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    iget-object v1, p3, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;->imgView:Landroid/widget/ImageView;

    .line 77
    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->allBrands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 79
    iget-object v0, p3, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    new-instance v1, Lcom/yanhua/femv2/presenter/BrandAdapter$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/presenter/BrandAdapter$1;-><init>(Lcom/yanhua/femv2/presenter/BrandAdapter;Lcom/yanhua/femv2/model/tech/TechInfo$Brand;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 91
    iget-object p3, p3, Lcom/yanhua/femv2/presenter/BrandAdapter$ViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-object p2
.end method

.method public setData(Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;)V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->allBrands:Ljava/util/List;

    .line 34
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 35
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/BrandAdapter;->selectedIds:Ljava/util/List;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/presenter/BrandAdapter;->notifyDataSetChanged()V

    return-void
.end method
