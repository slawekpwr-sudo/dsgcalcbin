.class public Lcom/yanhua/action_sheet/MenuItemAdapter;
.super Landroid/widget/BaseAdapter;
.source "MenuItemAdapter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private listContainer:Landroid/view/LayoutInflater;

.field private menuItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/action_sheet/MenuItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/action_sheet/MenuItem;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->context:Landroid/content/Context;

    .line 27
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->listContainer:Landroid/view/LayoutInflater;

    .line 28
    iput-object p2, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    iget-object v0, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 54
    iget-object p2, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->listContainer:Landroid/view/LayoutInflater;

    sget p3, Lcom/yanhua/action_sheet/R$layout;->menu_item:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 57
    :cond_0
    iget-object p3, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/action_sheet/MenuItem;

    .line 59
    sget v0, Lcom/yanhua/action_sheet/R$id;->menu_item:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 60
    invoke-virtual {p3}, Lcom/yanhua/action_sheet/MenuItem;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 62
    sget p1, Lcom/yanhua/action_sheet/R$drawable;->bottom_menu_btn_selector:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    .line 64
    sget p1, Lcom/yanhua/action_sheet/R$drawable;->bottom_menu_top_btn_selector:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 65
    :cond_2
    iget-object v1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->menuItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    if-ge p1, v1, :cond_3

    .line 66
    sget p1, Lcom/yanhua/action_sheet/R$drawable;->bottom_menu_mid_btn_selector:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 68
    :cond_3
    sget p1, Lcom/yanhua/action_sheet/R$drawable;->bottom_menu_bottom_btn_selector:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 70
    :goto_0
    invoke-virtual {p3}, Lcom/yanhua/action_sheet/MenuItem;->getStyle()Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    move-result-object p1

    sget-object v1, Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;->COMMON:Lcom/yanhua/action_sheet/MenuItem$MenuItemStyle;

    if-ne p1, v1, :cond_4

    .line 71
    iget-object p1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->context:Landroid/content/Context;

    sget v1, Lcom/yanhua/action_sheet/R$color;->bottom_menu_btn_text_commom_color:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 73
    :cond_4
    iget-object p1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->context:Landroid/content/Context;

    sget v1, Lcom/yanhua/action_sheet/R$color;->bottom_menu_btn_text_stress_color:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 75
    :goto_1
    invoke-virtual {p3}, Lcom/yanhua/action_sheet/MenuItem;->getTextColor()I

    move-result p1

    if-eqz p1, :cond_5

    .line 76
    invoke-virtual {p3}, Lcom/yanhua/action_sheet/MenuItem;->getTextColor()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 78
    :cond_5
    iget-object p1, p0, Lcom/yanhua/action_sheet/MenuItemAdapter;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p3, Lcom/yanhua/action_sheet/R$color;->colorPrimary:I

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_2
    return-object p2
.end method
