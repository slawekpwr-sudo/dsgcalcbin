.class public Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;
.super Landroid/widget/BaseAdapter;
.source "UpdateResInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResItemAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;
    }
.end annotation


# instance fields
.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;",
            ">;)V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 136
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    .line 139
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->mContext:Landroid/content/Context;

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    if-eqz p3, :cond_0

    .line 142
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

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
            "Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;",
            ">;"
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 134
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->getItem(I)Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    .line 174
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00cc

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 176
    new-instance p3, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;)V

    const v0, 0x7f09050a

    .line 178
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;->strVer:Landroid/widget/TextView;

    .line 179
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 181
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;

    .line 182
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->getItem(I)Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;

    move-result-object p1

    .line 183
    iget-object p3, p3, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter$Holder;->strVer:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;->strVer:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItem;",
            ">;)V"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$ResItemAdapter;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
