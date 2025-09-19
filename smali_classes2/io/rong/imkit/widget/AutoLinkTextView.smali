.class public Lio/rong/imkit/widget/AutoLinkTextView;
.super Landroid/widget/TextView;
.source "AutoLinkTextView.java"


# instance fields
.field private mMaxWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 28
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/AutoLinkTextView;->initWidth(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x7

    .line 29
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AutoLinkTextView;->setAutoLinkMask(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 34
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/AutoLinkTextView;->initWidth(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x7

    .line 35
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AutoLinkTextView;->setAutoLinkMask(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 41
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/AutoLinkTextView;->initWidth(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x7

    .line 42
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AutoLinkTextView;->setAutoLinkMask(I)V

    return-void
.end method

.method private initWidth(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 46
    sget-object v0, Lio/rong/imkit/R$styleable;->AutoLinkTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 47
    sget p2, Lio/rong/imkit/R$styleable;->AutoLinkTextView_RCMaxWidth:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lio/rong/imkit/widget/AutoLinkTextView;->mMaxWidth:I

    .line 48
    iget p2, p0, Lio/rong/imkit/widget/AutoLinkTextView;->mMaxWidth:I

    invoke-virtual {p0, p2}, Lio/rong/imkit/widget/AutoLinkTextView;->setMaxWidth(I)V

    .line 49
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 55
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 56
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getLayout()Landroid/text/Layout;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 58
    :goto_0
    invoke-virtual {p1}, Landroid/text/Layout;->getLineCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 59
    invoke-virtual {p1, v0}, Landroid/text/Layout;->getLineWidth(I)F

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getCompoundPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getCompoundPaddingRight()I

    move-result v0

    add-int/2addr p1, v0

    int-to-float p1, p1

    add-float/2addr p2, p1

    .line 62
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 63
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 65
    :cond_1
    iget p1, p0, Lio/rong/imkit/widget/AutoLinkTextView;->mMaxWidth:I

    if-eqz p1, :cond_2

    int-to-float p1, p1

    .line 66
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    :cond_2
    float-to-double p1, p2

    .line 68
    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoLinkTextView;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/AutoLinkTextView;->setMeasuredDimension(II)V

    return-void
.end method
