.class public Lcom/yanhua/femv2/adapter/LoadingFileAdapter;
.super Landroid/widget/BaseAdapter;
.source "LoadingFileAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mContext:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/io/File;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    :goto_0
    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->getItem(I)Ljava/io/File;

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

    .line 63
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00d8

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 64
    new-instance p3, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;

    invoke-direct {p3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;-><init>()V

    const v0, 0x7f090242

    .line 65
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {p3, v0}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->access$002(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    const v0, 0x7f090159

    .line 66
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->access$102(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 67
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 69
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;

    .line 70
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->getItem(I)Ljava/io/File;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    invoke-static {p3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->access$000(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;)Landroid/widget/ImageView;

    move-result-object v0

    const v1, 0x7f0e0026

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 74
    :cond_1
    invoke-static {p3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->access$000(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;)Landroid/widget/ImageView;

    move-result-object v0

    const v1, 0x7f0e005c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 76
    :goto_0
    invoke-static {p3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->access$100(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->mFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
