.class public Lcom/yanhua/femv2/adapter/DeviceAdapter;
.super Landroid/widget/BaseAdapter;
.source "DeviceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;
    }
.end annotation


# instance fields
.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->mContext:Landroid/content/Context;

    .line 28
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 29
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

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
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/device/mode/DeviceInfo;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/DeviceInfo;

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

    .line 72
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00c2

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 74
    new-instance p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;

    invoke-direct {p3}, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;-><init>()V

    const v0, 0x7f09011f

    .line 75
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;->txtIp:Landroid/widget/TextView;

    const v0, 0x7f0900c1

    .line 76
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;->mCheck:Landroid/widget/CheckBox;

    .line 77
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 79
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;

    .line 80
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    .line 81
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;->txtIp:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->isCheck()Z

    move-result p1

    .line 83
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/DeviceAdapter$Holder;->mCheck:Landroid/widget/CheckBox;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-object p2
.end method

.method public removeDevice(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 4

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 39
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 40
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 41
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 42
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;)V"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
