.class public Lcom/yanhua/femv2/adapter/BindDevAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "BindDevAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field final ISMAINBIND:Ljava/lang/String;

.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const-string v0, "1"

    .line 19
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->ISMAINBIND:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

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
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/model/tech/BindDeviceInfo;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/BindDevAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/BindDeviceInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-nez p2, :cond_0

    .line 59
    new-instance p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/BindDevAdapter$1;)V

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00c0

    invoke-virtual {v0, v1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090119

    .line 61
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceIdtV:Landroid/widget/TextView;

    const v0, 0x7f090478

    .line 62
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->tagTv:Landroid/widget/TextView;

    const v0, 0x7f09011c

    .line 63
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceNameTv:Landroid/widget/TextView;

    .line 64
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;

    move-object v6, p3

    move-object p3, p2

    move-object p2, v6

    .line 68
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/BindDevAdapter;->getItem(I)Lcom/yanhua/femv2/model/tech/BindDeviceInfo;

    move-result-object p1

    .line 69
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getPrimary()Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getUserName()Ljava/lang/String;

    move-result-object v2

    .line 72
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    .line 73
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->getType()I

    move-result p1

    const-string v4, "1"

    .line 74
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v4, 0x8

    if-eqz v1, :cond_1

    .line 75
    iget-object v1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->tagTv:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 77
    :cond_1
    iget-object v1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->tagTv:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 80
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceIdtV:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceNameTv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->tagTv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 84
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceNameTv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 85
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->deviceIdtV:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object p1, p2, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;->tagTv:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    :goto_2
    return-object p3
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BindDeviceInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 31
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 32
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BindDevAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
