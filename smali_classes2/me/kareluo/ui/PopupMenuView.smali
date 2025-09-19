.class public Lme/kareluo/ui/PopupMenuView;
.super Lme/kareluo/ui/PopupView;
.source "PopupMenuView.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# instance fields
.field private mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

.field private mOnOptionMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

.field private mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

.field private mPopLayout:Lme/kareluo/ui/PopLayout;

.field private mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lme/kareluo/ui/PopupMenuView;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 36
    invoke-direct {p0, p1}, Lme/kareluo/ui/PopupView;-><init>(Landroid/content/Context;)V

    .line 37
    new-instance v0, Lme/kareluo/ui/OptionMenuView;

    invoke-direct {v0, p1, p2}, Lme/kareluo/ui/OptionMenuView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    .line 38
    iget-object p2, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {p2, p0}, Lme/kareluo/ui/OptionMenuView;->setOnOptionMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    .line 39
    new-instance p2, Lme/kareluo/ui/PopLayout;

    invoke-direct {p2, p1}, Lme/kareluo/ui/PopLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    .line 40
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {p1}, Lme/kareluo/ui/OptionMenuView;->getOrientation()I

    move-result p1

    invoke-direct {p0, p1}, Lme/kareluo/ui/PopupMenuView;->getScrollView(I)Landroid/view/ViewGroup;

    move-result-object p1

    .line 41
    iget-object p2, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 42
    iget-object p2, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    invoke-virtual {p2, p1}, Lme/kareluo/ui/PopLayout;->addView(Landroid/view/View;)V

    .line 43
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupMenuView;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/view/Menu;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lme/kareluo/ui/PopupMenuView;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {p0, p2, p3}, Lme/kareluo/ui/PopupMenuView;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method private getScrollView(I)Landroid/view/ViewGroup;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 137
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

    if-nez p1, :cond_0

    .line 138
    new-instance p1, Lme/kareluo/ui/PopHorizontalScrollView;

    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Lme/kareluo/ui/PopHorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

    .line 139
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

    invoke-virtual {p1, v0}, Lme/kareluo/ui/PopHorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 140
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

    invoke-virtual {p1, v0}, Lme/kareluo/ui/PopHorizontalScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 142
    :cond_0
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mHorizontalScrollView:Lme/kareluo/ui/PopHorizontalScrollView;

    return-object p1

    .line 144
    :cond_1
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;

    if-nez p1, :cond_2

    .line 145
    new-instance p1, Lme/kareluo/ui/PopVerticalScrollView;

    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Lme/kareluo/ui/PopVerticalScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;

    .line 146
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;

    invoke-virtual {p1, v0}, Lme/kareluo/ui/PopVerticalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 147
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;

    invoke-virtual {p1, v0}, Lme/kareluo/ui/PopVerticalScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 149
    :cond_2
    iget-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mVerticalScrollView:Lme/kareluo/ui/PopVerticalScrollView;

    return-object p1
.end method


# virtual methods
.method public getMenuItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lme/kareluo/ui/OptionMenu;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0}, Lme/kareluo/ui/OptionMenuView;->getOptionMenus()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMenuView()Lme/kareluo/ui/OptionMenuView;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 83
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    return-object v0
.end method

.method public getOrientation()I
    .locals 1

    .line 71
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0}, Lme/kareluo/ui/OptionMenuView;->getOrientation()I

    move-result v0

    return v0
.end method

.method public getPopLayout()Lme/kareluo/ui/PopLayout;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 77
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    return-object v0
.end method

.method public inflate(ILandroid/view/Menu;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0, p1, p2}, Lme/kareluo/ui/OptionMenuView;->inflate(ILandroid/view/Menu;)V

    .line 53
    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->measureContentView()V

    return-void
.end method

.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 1

    .line 126
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOnOptionMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

    if-eqz v0, :cond_0

    .line 127
    invoke-interface {v0, p1, p2}, Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;->onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 128
    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->dismiss()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setMenuItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lme/kareluo/ui/OptionMenu;",
            ">;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0, p1}, Lme/kareluo/ui/OptionMenuView;->setOptionMenus(Ljava/util/List;)V

    .line 58
    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->measureContentView()V

    return-void
.end method

.method public setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lme/kareluo/ui/PopupMenuView;->mOnOptionMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    .line 66
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0, p1}, Lme/kareluo/ui/OptionMenuView;->setOrientation(I)V

    .line 67
    invoke-virtual {p0}, Lme/kareluo/ui/PopupMenuView;->measureContentView()V

    return-void
.end method

.method public show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mOptionMenuView:Lme/kareluo/ui/OptionMenuView;

    invoke-virtual {v0}, Lme/kareluo/ui/OptionMenuView;->notifyMenusChange()V

    .line 93
    invoke-super {p0, p1, p2, p3}, Lme/kareluo/ui/PopupView;->show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V

    return-void
.end method

.method public showAtBottom(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 2

    .line 119
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setSiteMode(I)V

    .line 120
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    iget v1, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, p3

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setOffset(I)V

    .line 121
    invoke-super {p0, p1, p2, p3, p4}, Lme/kareluo/ui/PopupView;->showAtBottom(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void
.end method

.method public showAtLeft(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 2

    .line 105
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setSiteMode(I)V

    .line 106
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    iget v1, p2, Landroid/graphics/Point;->y:I

    neg-int v1, v1

    sub-int/2addr v1, p4

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setOffset(I)V

    .line 107
    invoke-super {p0, p1, p2, p3, p4}, Lme/kareluo/ui/PopupView;->showAtLeft(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void
.end method

.method public showAtRight(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 2

    .line 112
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setSiteMode(I)V

    .line 113
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    iget v1, p2, Landroid/graphics/Point;->y:I

    neg-int v1, v1

    sub-int/2addr v1, p4

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setOffset(I)V

    .line 114
    invoke-super {p0, p1, p2, p3, p4}, Lme/kareluo/ui/PopupView;->showAtRight(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void
.end method

.method public showAtTop(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 2

    .line 98
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setSiteMode(I)V

    .line 99
    iget-object v0, p0, Lme/kareluo/ui/PopupMenuView;->mPopLayout:Lme/kareluo/ui/PopLayout;

    iget v1, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, p3

    invoke-virtual {v0, v1}, Lme/kareluo/ui/PopLayout;->setOffset(I)V

    .line 100
    invoke-super {p0, p1, p2, p3, p4}, Lme/kareluo/ui/PopupView;->showAtTop(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void
.end method
