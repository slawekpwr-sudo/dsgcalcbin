.class public Lcom/yanhua/femv2/adapter/FunctionAdapter;
.super Landroid/widget/BaseAdapter;
.source "FunctionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private isHasInvalidate:Z

.field private mContext:Landroid/content/Context;

.field private mDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation
.end field

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->isHasInvalidate:Z

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    .line 31
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->checkInvalidateItem()V

    .line 32
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private checkInvalidateItem()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/lit8 v0, v0, 0x4

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    .line 115
    new-instance v0, Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;-><init>()V

    .line 116
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 117
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->isHasInvalidate:Z

    :cond_0
    return-void
.end method

.method private isInvalidateItem(I)Z
    .locals 2

    .line 122
    iget-boolean v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->isHasInvalidate:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->getCount()I

    move-result v0

    sub-int/2addr v0, v1

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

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

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-eqz p2, :cond_0

    .line 67
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;

    goto :goto_0

    .line 69
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00b8

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 70
    new-instance p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/FunctionAdapter;)V

    const v0, 0x7f0901c5

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f090481

    .line 72
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    .line 73
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 75
    :goto_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->isInvalidateItem(I)Z

    move-result v0

    const v1, 0x7f0900dc

    const/4 v2, 0x2

    const/16 v3, 0x8

    if-eqz v0, :cond_1

    .line 76
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v0, 0x4

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 78
    :cond_1
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 79
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 81
    check-cast v0, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 82
    iget-object v4, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "isn"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 84
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mContext:Landroid/content/Context;

    const v1, 0x7f0e003e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 87
    :cond_2
    :try_start_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->getImgPath()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 88
    new-instance v4, Ljava/io/FileInputStream;

    new-array v5, v2, [Ljava/lang/String;

    const-string v6, ".using"

    .line 89
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    const/4 v1, 0x1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->getImgPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v1

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 91
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    .line 93
    :cond_3
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FunctionAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p3

    .line 96
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    .line 101
    :cond_4
    :goto_1
    rem-int/lit8 p3, p1, 0x2

    const/16 v0, 0x20

    const/16 v1, 0x10

    if-nez p3, :cond_5

    .line 102
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v0

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v1

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v3

    invoke-virtual {p2, p3, v0, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_2

    .line 104
    :cond_5
    invoke-static {v1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v0

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v3

    invoke-virtual {p2, p3, v1, v0, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 105
    :goto_2
    div-int/2addr p1, v2

    rem-int/2addr p1, v2

    if-nez p1, :cond_6

    .line 106
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f060079

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_3

    .line 108
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f060078

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_3
    return-object p2
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 48
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->isInvalidateItem(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 50
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/BaseAdapter;->isEnabled(I)Z

    move-result p1

    return p1
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;)V"
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionAdapter;->mDataList:Ljava/util/List;

    .line 37
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->checkInvalidateItem()V

    .line 38
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->notifyDataSetChanged()V

    return-void
.end method
