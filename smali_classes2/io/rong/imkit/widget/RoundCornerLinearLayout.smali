.class public Lio/rong/imkit/widget/RoundCornerLinearLayout;
.super Landroid/widget/LinearLayout;
.source "RoundCornerLinearLayout.java"


# instance fields
.field private path:Landroid/graphics/Path;

.field private radius:F

.field private rect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    .line 15
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->rect:Landroid/graphics/RectF;

    const/high16 p1, 0x41700000    # 15.0f

    .line 16
    iput p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->radius:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    .line 15
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->rect:Landroid/graphics/RectF;

    const/high16 p1, 0x41700000    # 15.0f

    .line 16
    iput p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->radius:F

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 38
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 39
    iget-object v1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 40
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 41
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 28
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 29
    iget-object p3, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 30
    iget-object p3, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->rect:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 31
    iget-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    iget-object p2, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->rect:Landroid/graphics/RectF;

    iget p3, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->radius:F

    sget-object p4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3, p3, p4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 32
    iget-object p1, p0, Lio/rong/imkit/widget/RoundCornerLinearLayout;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method
