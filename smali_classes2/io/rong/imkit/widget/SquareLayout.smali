.class public Lio/rong/imkit/widget/SquareLayout;
.super Landroid/widget/RelativeLayout;
.source "SquareLayout.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    const/4 v0, 0x0

    .line 15
    invoke-static {v0, p1}, Lio/rong/imkit/widget/SquareLayout;->getDefaultSize(II)I

    move-result p1

    invoke-static {v0, p2}, Lio/rong/imkit/widget/SquareLayout;->getDefaultSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/SquareLayout;->setMeasuredDimension(II)V

    .line 16
    invoke-virtual {p0}, Lio/rong/imkit/widget/SquareLayout;->getMeasuredWidth()I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 17
    invoke-super {p0, p1, p1}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method
