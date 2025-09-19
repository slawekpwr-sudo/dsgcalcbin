.class public Lio/rong/imkit/menu/InputSubMenu;
.super Ljava/lang/Object;
.source "InputSubMenu.java"


# instance fields
.field container:Landroid/view/ViewGroup;

.field mInflater:Landroid/view/LayoutInflater;

.field mOnClickListener:Lio/rong/imkit/menu/ISubMenuItemClickListener;

.field mPopupWindow:Landroid/widget/PopupWindow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mInflater:Landroid/view/LayoutInflater;

    .line 25
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Lio/rong/imkit/R$layout;->rc_ext_sub_menu_container:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    .line 26
    new-instance p1, Landroid/widget/PopupWindow;

    iget-object v0, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 27
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    invoke-direct {p0, p1, p2}, Lio/rong/imkit/menu/InputSubMenu;->setupSubMenus(Landroid/view/ViewGroup;Ljava/util/List;)V

    return-void
.end method

.method private setupSubMenus(Landroid/view/ViewGroup;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 57
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 58
    iget-object v2, p0, Lio/rong/imkit/menu/InputSubMenu;->mInflater:Landroid/view/LayoutInflater;

    sget v3, Lio/rong/imkit/R$layout;->rc_ext_sub_menu_item:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 59
    sget v3, Lio/rong/imkit/R$id;->rc_sub_menu_title:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 60
    sget v4, Lio/rong/imkit/R$id;->rc_sub_menu_divider_line:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 61
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 62
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_0

    .line 64
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 66
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 67
    new-instance v3, Lio/rong/imkit/menu/InputSubMenu$1;

    invoke-direct {v3, p0}, Lio/rong/imkit/menu/InputSubMenu$1;-><init>(Lio/rong/imkit/menu/InputSubMenu;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public setOnItemClickListener(Lio/rong/imkit/menu/ISubMenuItemClickListener;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mOnClickListener:Lio/rong/imkit/menu/ISubMenuItemClickListener;

    return-void
.end method

.method public showAtLocation(Landroid/view/View;)V
    .locals 6

    .line 31
    iget-object v0, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 32
    iget-object v0, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/view/ViewGroup;->measure(II)V

    const/4 v0, 0x2

    new-array v2, v0, [I

    .line 35
    iget-object v3, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v3

    .line 36
    iget-object v4, p0, Lio/rong/imkit/menu/InputSubMenu;->container:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v4

    .line 37
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 38
    aget v1, v2, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int/2addr v5, v3

    div-int/2addr v5, v0

    add-int/2addr v1, v5

    .line 40
    invoke-static {}, Lio/rong/imkit/utilities/RongUtils;->getScreenWidth()I

    move-result v0

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v5}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v5

    sub-int/2addr v0, v5

    add-int v5, v1, v3

    if-le v5, v0, :cond_0

    sub-int v1, v0, v3

    :cond_0
    const/4 v0, 0x1

    .line 44
    aget v2, v2, v0

    sub-int/2addr v2, v4

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v3

    sub-int/2addr v2, v3

    .line 46
    iget-object v3, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    const v4, 0x800033

    invoke-virtual {v3, p1, v4, v1, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 47
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 48
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 49
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->update()V

    return-void
.end method
