.class public Lcom/umeng/union/internal/e0;
.super Ljava/lang/Object;
.source "UMAdBannerViewDelegate.java"


# instance fields
.field private final a:Lcom/umeng/union/internal/d0;

.field private final b:Landroid/view/View;

.field private final c:Lcom/umeng/union/internal/y0;

.field private d:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/umeng/union/internal/d0;)V
    .locals 11

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/umeng/union/internal/e0;->a:Lcom/umeng/union/internal/d0;

    .line 3
    new-instance v0, Lcom/umeng/union/internal/y0;

    invoke-direct {v0, p1}, Lcom/umeng/union/internal/y0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    const/4 v2, 0x1

    .line 6
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 7
    invoke-static {v3}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v3

    .line 9
    new-instance v4, Lcom/umeng/union/internal/e0$a;

    invoke-direct {v4, p0, v3}, Lcom/umeng/union/internal/e0$a;-><init>(Lcom/umeng/union/internal/e0;I)V

    .line 20
    new-instance v5, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v5, v4}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 21
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_0

    int-to-float v3, v3

    .line 22
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 23
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setTranslationZ(F)V

    .line 25
    :cond_0
    invoke-virtual {p0}, Lcom/umeng/union/internal/e0;->g()Z

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v6, 0x41200000    # 10.0f

    const/4 v7, -0x2

    const/4 v8, -0x1

    if-eqz v3, :cond_1

    .line 26
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v2, Lcom/umeng/union/internal/a1;

    invoke-virtual {p0}, Lcom/umeng/union/internal/e0;->c()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/umeng/union/internal/a1;-><init>(Landroid/graphics/Bitmap;)V

    .line 28
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 30
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 31
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 33
    invoke-virtual {p2}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p2

    invoke-virtual {p2}, Lcom/umeng/union/internal/p;->t()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 34
    invoke-static {v4}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result p2

    .line 35
    invoke-static {v6}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v1

    .line 36
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const p2, 0x800053

    .line 37
    iput p2, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 38
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 39
    sget v1, Lcom/umeng/union/R$drawable;->umeng_union_mark:I

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 40
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 41
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 45
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-static {v6}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v6

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-static {v9}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v9

    invoke-virtual {v3, v6, v1, v9, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 47
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x10

    .line 49
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 50
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {p2}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v6

    invoke-virtual {v6}, Lcom/umeng/union/internal/p;->r()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    invoke-virtual {v1}, Landroid/widget/TextView;->setSingleLine()V

    .line 56
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    const v6, -0xdad6cc

    .line 57
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41800000    # 16.0f

    const/4 v10, 0x2

    .line 58
    invoke-virtual {v1, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 59
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 60
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {p2}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p2

    invoke-virtual {p2}, Lcom/umeng/union/internal/p;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 65
    invoke-virtual {v1}, Landroid/widget/TextView;->setSingleLine()V

    .line 66
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 p2, 0x41600000    # 14.0f

    .line 67
    invoke-virtual {v1, v10, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 68
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 69
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 70
    invoke-static {v5}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 71
    invoke-virtual {v3, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    :cond_2
    :goto_0
    invoke-static {v4}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result p2

    .line 75
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const p2, 0x800035

    .line 76
    iput p2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 77
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 78
    sget p1, Lcom/umeng/union/R$drawable;->umeng_union_close:I

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 79
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 80
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 81
    invoke-static {p1}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result p1

    .line 82
    invoke-static {v5}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v1

    .line 83
    invoke-virtual {p2, v1, p1, p1, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 84
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 85
    iput-object p2, p0, Lcom/umeng/union/internal/e0;->b:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public a(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    invoke-virtual {v0, p1}, Lcom/umeng/union/widget/UMNativeLayout;->setOnStatusListener(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    return-void
.end method

.method public a()Z
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->d()Z

    move-result v0

    return v0
.end method

.method public b()Landroid/view/View$OnClickListener;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->d:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public b(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/y0;->setDismissListener(Landroid/view/View$OnClickListener;)V

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->b:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public c()Landroid/graphics/Bitmap;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public c(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/e0;->d:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public d()Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/y0;->getOnStatusListener()Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    move-result-object v0

    return-object v0
.end method

.method public e()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->c:Lcom/umeng/union/internal/y0;

    return-object v0
.end method

.method public f()Lcom/umeng/union/internal/p;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v0

    return-object v0
.end method

.method public g()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/e0;->a:Lcom/umeng/union/internal/d0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/d0;->c()Z

    move-result v0

    return v0
.end method
