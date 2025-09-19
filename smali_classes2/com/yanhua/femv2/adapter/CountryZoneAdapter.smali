.class public Lcom/yanhua/femv2/adapter/CountryZoneAdapter;
.super Landroid/widget/BaseAdapter;
.source "CountryZoneAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;,
        Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private dataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private isChina:Z

.field private mContext:Landroid/content/Context;

.field private sectionInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;",
            ">;"
        }
    .end annotation
.end field

.field private sections:[Ljava/lang/String;

.field private showList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->mContext:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    .line 34
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    .line 35
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->showList:Ljava/util/List;

    .line 36
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->initData()V

    .line 37
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result p1

    const/4 p2, 0x1

    if-ne p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->isChina:Z

    return-void
.end method

.method private getPositionForSection(I)I
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->getStartIndex()I

    move-result p1

    return p1
.end method

.method private getSectionForPosition(I)I
    .locals 6

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 141
    iget-object v4, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->getStartIndex()I

    move-result v4

    if-gt v4, p1, :cond_0

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    .line 142
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->getStartIndex()I

    move-result v4

    iget-object v5, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    .line 143
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    invoke-virtual {v5}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->getSecLen()I

    move-result v5

    add-int/2addr v4, v5

    if-ge p1, v4, :cond_0

    .line 144
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->getSection()I

    move-result p1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private getSections(Ljava/util/Map;)[Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 116
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 119
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 120
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 121
    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object p1
.end method

.method private initData()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getSections(Ljava/util/Map;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->initSectionMapInfo()V

    .line 95
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->initShowList()V

    return-void
.end method

.method private initSectionMapInfo()V
    .locals 14

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v10, v0, v2

    .line 109
    iget-object v11, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sectionInfoMap:Ljava/util/Map;

    new-instance v12, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;

    iget-object v3, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    .line 110
    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v13, v8, 0x1

    move-object v3, v12

    move-object v4, p0

    move-object v5, v10

    move v6, v9

    invoke-direct/range {v3 .. v8}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;-><init>(Lcom/yanhua/femv2/adapter/CountryZoneAdapter;Ljava/lang/String;III)V

    .line 109
    invoke-interface {v11, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v3, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v9, v3

    add-int/lit8 v2, v2, 0x1

    move v8, v13

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initShowList()V
    .locals 6

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->showList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 101
    iget-object v4, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->showList:Ljava/util/List;

    iget-object v5, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v4, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->showList:Ljava/util/List;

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
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->showList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/16 p3, 0x8

    if-nez p2, :cond_0

    .line 59
    new-instance p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/CountryZoneAdapter$1;)V

    .line 60
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0070

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900fe

    .line 62
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->maxDesc:Landroid/widget/TextView;

    const v1, 0x7f0900ff

    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->minDesc:Landroid/widget/TextView;

    const v1, 0x7f090403

    .line 64
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->sectionText:Landroid/widget/TextView;

    .line 65
    iget-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->sectionText:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 66
    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;

    .line 69
    iget-object v1, v0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->sectionText:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v3, v0

    move-object v0, p2

    move-object p2, v3

    .line 71
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    .line 73
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getSectionForPosition(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getPositionForSection(I)I

    move-result v1

    if-ne p1, v1, :cond_1

    .line 74
    iget-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->sectionText:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 75
    :cond_1
    iget-boolean v1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->isChina:Z

    if-eqz v1, :cond_2

    invoke-virtual {p3}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryCn()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-virtual {p3}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryEn()Ljava/lang/String;

    move-result-object v1

    .line 76
    :goto_1
    iget-boolean v2, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->isChina:Z

    if-eqz v2, :cond_3

    invoke-virtual {p3}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryEn()Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_3
    invoke-virtual {p3}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryCn()Ljava/lang/String;

    move-result-object p3

    .line 77
    :goto_2
    iget-object v2, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->maxDesc:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v1, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->minDesc:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-object p2, p2, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$ViewHolder;->sectionText:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->sections:[Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->getSectionForPosition(I)I

    move-result p1

    aget-object p1, p3, p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public resetData(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->dataMap:Ljava/util/Map;

    .line 86
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->initData()V

    .line 87
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->notifyDataSetChanged()V

    return-void
.end method
