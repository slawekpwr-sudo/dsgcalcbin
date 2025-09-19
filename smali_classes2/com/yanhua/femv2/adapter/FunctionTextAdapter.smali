.class public Lcom/yanhua/femv2/adapter/FunctionTextAdapter;
.super Landroid/widget/BaseAdapter;
.source "FunctionTextAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field RelationPath:Ljava/lang/String;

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

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mContext:Landroid/content/Context;

    .line 27
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    .line 28
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 34
    iput-object p3, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->title:Ljava/lang/String;

    .line 35
    iput-object p4, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->RelationPath:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;Ljava/lang/String;)I
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->getnewPosition(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)Landroid/content/Context;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private getnewPosition(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    .line 112
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 113
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 114
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\n"

    const-string v3, "\n"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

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

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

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
    .locals 4

    .line 59
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 62
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;

    goto :goto_0

    .line 64
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00b9

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 68
    new-instance p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)V

    const v0, 0x7f090481

    .line 70
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    const v0, 0x7f09023a

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->helpLayout:Landroid/widget/LinearLayout;

    .line 72
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 73
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->helpLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;

    invoke-direct {v1, p0, p3}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    if-eqz p1, :cond_2

    .line 87
    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 88
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    const-string v3, "\\n"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 90
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getHelp()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 91
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->helpLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    const/16 p1, 0x8

    :goto_1
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    return-object p2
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

    .line 38
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->mDataList:Ljava/util/List;

    .line 39
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->notifyDataSetChanged()V

    return-void
.end method
