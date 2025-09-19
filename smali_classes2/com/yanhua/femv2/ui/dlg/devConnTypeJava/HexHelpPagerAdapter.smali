.class public Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;
.super Landroid/support/v4/view/PagerAdapter;
.source "HexHelpPagerAdapter.java"


# instance fields
.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 56
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    return-object v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 9

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    goto/16 :goto_0

    .line 64
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getType()I

    move-result v0

    const/4 v3, -0x1

    if-nez v0, :cond_1

    .line 65
    new-instance v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;)V

    .line 66
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 67
    invoke-virtual {p1, v0, v3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-object v0

    .line 70
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getType()I

    move-result v0

    const/high16 v4, 0x41900000    # 18.0f

    const/16 v5, 0x14

    if-ne v2, v0, :cond_2

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 72
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {v0, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 75
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 76
    invoke-virtual {p1, v0, v3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-object v0

    :cond_2
    const/4 v0, 0x2

    .line 79
    iget-object v6, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v6, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getType()I

    move-result v6

    if-ne v0, v6, :cond_3

    .line 80
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 81
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v0, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 84
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 85
    invoke-virtual {p1, v0, v3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-object v0

    :cond_3
    const/4 v0, 0x4

    .line 88
    iget-object v6, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v6, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getType()I

    move-result v6

    if-ne v0, v6, :cond_4

    .line 89
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    new-instance v6, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;)V

    .line 92
    iget-object v7, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v7, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 93
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    iget-object v8, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    invoke-interface {v8, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-virtual {v7, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 97
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40c00000    # 6.0f

    const/4 v4, 0x0

    invoke-direct {p2, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 99
    invoke-virtual {v0, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p2, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 101
    invoke-virtual {v0, v7, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    invoke-virtual {p1, v0, v3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_4
    return-object v1

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_0
    return-object v1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->list:Ljava/util/List;

    .line 119
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->notifyDataSetChanged()V

    return-void
.end method
