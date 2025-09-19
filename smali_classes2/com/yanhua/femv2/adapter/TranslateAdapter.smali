.class public Lcom/yanhua/femv2/adapter/TranslateAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "TranslateAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field isMultiselect:Z

.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->isMultiselect:Z

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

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

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TranslateInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    if-nez p2, :cond_0

    .line 69
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00cb

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 70
    new-instance p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;

    invoke-direct {p3, v0}, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/TranslateAdapter$1;)V

    .line 71
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v0, 0x7f0901c0

    .line 72
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->iconImg:Landroid/widget/ImageView;

    const v0, 0x7f090286

    .line 73
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->nickNameTv:Landroid/widget/TextView;

    const v0, 0x7f090465

    .line 74
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->stateTv:Landroid/widget/TextView;

    const v0, 0x7f0900c0

    .line 75
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;

    .line 79
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/TranslateInfo;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getNickName()Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getUserName()Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck()Z

    move-result v2

    .line 83
    iget-object v3, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v3

    .line 84
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getIcon()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/yanhua/femv2/utils/URLUtil;->getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v3, 0x7f0e005f

    .line 85
    invoke-virtual {p1, v3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 86
    invoke-virtual {p1, v3}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object v3, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->iconImg:Landroid/widget/ImageView;

    .line 87
    invoke-virtual {p1, v3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 89
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->nickNameTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->stateTv:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 92
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/TranslateAdapter;->isMultiselect()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 93
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 94
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setFocusable(Z)V

    .line 95
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setClickable(Z)V

    goto :goto_1

    .line 97
    :cond_1
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 98
    iget-object p1, p3, Lcom/yanhua/femv2/adapter/TranslateAdapter$ViewHolder;->check:Landroid/widget/CheckBox;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setFocusable(Z)V

    :goto_1
    return-object p2
.end method

.method public isMultiselect()Z
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->isMultiselect:Z

    return v0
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

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setMultiselect(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/yanhua/femv2/adapter/TranslateAdapter;->isMultiselect:Z

    return-void
.end method
