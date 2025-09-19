.class public Lio/rong/imkit/widget/SingleChoiceAdapter;
.super Landroid/widget/BaseAdapter;
.source "SingleChoiceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/BaseAdapter;"
    }
.end annotation


# instance fields
.field private mCheckBoxResourceID:I

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mSelectItem:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mCheckBoxResourceID:I

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mSelectItem:I

    .line 28
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/SingleChoiceAdapter;->init(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "TT;>;I)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mCheckBoxResourceID:I

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mSelectItem:I

    .line 33
    invoke-direct {p0, p1, p3}, Lio/rong/imkit/widget/SingleChoiceAdapter;->init(Landroid/content/Context;I)V

    if-eqz p2, :cond_0

    .line 35
    iput-object p2, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    :cond_0
    return-void
.end method

.method private init(Landroid/content/Context;I)V
    .locals 1

    .line 41
    iput-object p1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mContext:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 43
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 44
    iput p2, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mCheckBoxResourceID:I

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 67
    iget-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 68
    invoke-virtual {p0}, Lio/rong/imkit/widget/SingleChoiceAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 72
    iget-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getPosition(Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSelectItem()I
    .locals 1

    .line 63
    iget v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mSelectItem:I

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 92
    iget-object p2, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p3, Lio/rong/imkit/R$layout;->rc_cs_item_single_choice:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 94
    new-instance p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;

    invoke-direct {p3}, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;-><init>()V

    .line 95
    sget v0, Lio/rong/imkit/R$id;->rc_cs_tv_group_name:I

    .line 96
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mTextView:Landroid/widget/TextView;

    .line 97
    sget v0, Lio/rong/imkit/R$id;->rc_cs_group_checkBox:I

    .line 98
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mCheckBox:Landroid/widget/CheckBox;

    .line 99
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 101
    iget v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mCheckBoxResourceID:I

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mCheckBox:Landroid/widget/CheckBox;

    iget v1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mCheckBoxResourceID:I

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonDrawable(I)V

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;

    .line 109
    :cond_1
    :goto_0
    iget-object v0, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mCheckBox:Landroid/widget/CheckBox;

    iget v1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mSelectItem:I

    if-ne v1, p1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 111
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/SingleChoiceAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 112
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 113
    iget-object p3, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mTextView:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 115
    :cond_3
    iget-object p3, p3, Lio/rong/imkit/widget/SingleChoiceAdapter$ViewHolder;->mTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-object p2
.end method

.method public refreshData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 49
    iput-object p1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    const/4 p1, 0x0

    .line 50
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/SingleChoiceAdapter;->setSelectItem(I)V

    :cond_0
    return-void
.end method

.method public setSelectItem(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 55
    iget-object v0, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 56
    iput p1, p0, Lio/rong/imkit/widget/SingleChoiceAdapter;->mSelectItem:I

    .line 57
    invoke-virtual {p0}, Lio/rong/imkit/widget/SingleChoiceAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
