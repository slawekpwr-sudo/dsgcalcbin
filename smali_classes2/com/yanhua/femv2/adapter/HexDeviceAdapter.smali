.class public Lcom/yanhua/femv2/adapter/HexDeviceAdapter;
.super Landroid/widget/BaseAdapter;
.source "HexDeviceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;,
        Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;
    }
.end annotation


# instance fields
.field private cMuen:Ljava/lang/String;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;",
            "Lcom/yanhua/femv2/presenter/HexPresenter;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    const-string v0, ""

    .line 34
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->cMuen:Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mContext:Landroid/content/Context;

    .line 39
    iput-object p3, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    .line 40
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 41
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;)Lcom/yanhua/femv2/presenter/HexPresenter;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getDatas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public declared-synchronized getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    monitor-enter p0

    if-nez p2, :cond_0

    .line 73
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00bd

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 75
    new-instance p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;

    invoke-direct {p3}, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;-><init>()V

    const v0, 0x7f0904a8

    .line 77
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title0_tv:Landroid/widget/TextView;

    const v0, 0x7f0904a9

    .line 79
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title1_tv:Landroid/widget/TextView;

    const v0, 0x7f090199

    .line 80
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/NoScrollGridView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->gridView:Lcom/yanhua/femv2/ui/NoScrollGridView;

    .line 81
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 83
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;

    .line 85
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->getMuen1()Ljava/lang/String;

    move-result-object v1

    .line 86
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->getMuen2()Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->getMuens()Ljava/util/List;

    move-result-object v0

    .line 88
    iget-object v3, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title0_tv:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-nez p1, :cond_1

    .line 90
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title0_tv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 92
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mContext:Landroid/content/Context;

    const v5, 0x7f100231

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 93
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title0_tv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 96
    :cond_2
    :goto_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 97
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title1_tv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_3

    .line 99
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 101
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 104
    :cond_3
    new-instance v0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;-><init>(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;Landroid/content/Context;)V

    .line 105
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->setData(Ljava/util/List;)V

    .line 106
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->gridView:Lcom/yanhua/femv2/ui/NoScrollGridView;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/NoScrollGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 107
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->gridView:Lcom/yanhua/femv2/ui/NoScrollGridView;

    new-instance p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;)V

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/ui/NoScrollGridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    goto :goto_2

    .line 118
    :cond_4
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title0_tv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->title1_tv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 120
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$Holder;->gridView:Lcom/yanhua/femv2/ui/NoScrollGridView;

    invoke-virtual {p1, v4}, Lcom/yanhua/femv2/ui/NoScrollGridView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    :goto_2
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
