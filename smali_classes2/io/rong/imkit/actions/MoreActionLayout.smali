.class public Lio/rong/imkit/actions/MoreActionLayout;
.super Landroid/view/ViewGroup;
.source "MoreActionLayout.java"


# instance fields
.field private clickActions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/actions/IClickActions;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private fragment:Landroid/support/v4/app/Fragment;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 25
    iput-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 30
    iput-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/actions/MoreActionLayout;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/rong/imkit/actions/MoreActionLayout;->fragment:Landroid/support/v4/app/Fragment;

    return-object p0
.end method


# virtual methods
.method public addActions(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/actions/IClickActions;",
            ">;)V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout;->clickActions:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 68
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 69
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 70
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/actions/IClickActions;

    .line 71
    new-instance v2, Lio/rong/imkit/actions/ClickImageView;

    iget-object v3, p0, Lio/rong/imkit/actions/MoreActionLayout;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lio/rong/imkit/actions/ClickImageView;-><init>(Landroid/content/Context;)V

    .line 72
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/actions/IClickActions;

    iget-object v4, p0, Lio/rong/imkit/actions/MoreActionLayout;->context:Landroid/content/Context;

    invoke-interface {v3, v4}, Lio/rong/imkit/actions/IClickActions;->obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imkit/actions/ClickImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 73
    new-instance v3, Lio/rong/imkit/actions/MoreActionLayout$1;

    invoke-direct {v3, p0, v1}, Lio/rong/imkit/actions/MoreActionLayout$1;-><init>(Lio/rong/imkit/actions/MoreActionLayout;Lio/rong/imkit/actions/IClickActions;)V

    invoke-virtual {v2, v3}, Lio/rong/imkit/actions/ClickImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    invoke-virtual {p0, v2, v0}, Lio/rong/imkit/actions/MoreActionLayout;->addView(Landroid/view/View;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->invalidate()V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getMeasuredWidth()I

    move-result p1

    .line 51
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getMeasuredHeight()I

    move-result p2

    .line 53
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result p3

    const/4 p4, 0x0

    if-lez p3, :cond_0

    .line 54
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result p3

    div-int/2addr p1, p3

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 p3, 0x0

    .line 56
    :goto_1
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result p5

    if-ge p3, p5, :cond_1

    .line 57
    invoke-virtual {p0, p3}, Lio/rong/imkit/actions/MoreActionLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    mul-int v0, p3, p1

    add-int/lit8 p3, p3, 0x1

    mul-int v1, p3, p1

    .line 58
    invoke-virtual {p5, v0, p4, v1, p2}, Landroid/view/View;->layout(IIII)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 35
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 36
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 38
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 39
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result v0

    div-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 41
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    .line 42
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 43
    invoke-virtual {p0, v1}, Lio/rong/imkit/actions/MoreActionLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 44
    invoke-virtual {v2, v0, p2}, Landroid/view/View;->measure(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public refreshView(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 86
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 87
    invoke-virtual {p0, v0}, Lio/rong/imkit/actions/MoreActionLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/actions/ClickImageView;

    .line 88
    invoke-virtual {v1, p1}, Lio/rong/imkit/actions/ClickImageView;->setEnable(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setFragment(Landroid/support/v4/app/Fragment;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout;->fragment:Landroid/support/v4/app/Fragment;

    return-void
.end method
