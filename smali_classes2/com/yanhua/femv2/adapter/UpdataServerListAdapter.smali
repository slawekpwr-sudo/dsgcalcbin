.class public Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "UpdataServerListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field allServices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field

.field mContext:Landroid/content/Context;

.field selectedIds:Ljava/util/List;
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

    .line 25
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->allServices:Ljava/util/List;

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

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->allServices:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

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

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 62
    new-instance p2, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;)V

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0170

    invoke-virtual {v0, v1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090417

    .line 64
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;->serverName:Landroid/widget/TextView;

    const v0, 0x7f090406

    .line 65
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;->select_chechbox:Landroid/widget/CheckBox;

    .line 66
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;

    .line 70
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->allServices:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 71
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 72
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;->serverName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;->select_chechbox:Landroid/widget/CheckBox;

    new-instance v1, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;Lcom/yanhua/femv2/model/tech/TechInfo$Service;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 86
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$ViewHolder;->select_chechbox:Landroid/widget/CheckBox;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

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
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;)V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->allServices:Ljava/util/List;

    .line 31
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 32
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->notifyDataSetChanged()V

    return-void
.end method
