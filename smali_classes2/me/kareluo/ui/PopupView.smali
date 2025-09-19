.class public Lme/kareluo/ui/PopupView;
.super Landroid/widget/PopupWindow;
.source "PopupView.java"


# static fields
.field public static final SITE_BOTTOM:I = 0x3

.field public static final SITE_LEFT:I = 0x1

.field public static final SITE_RIGHT:I = 0x2

.field public static final SITE_TOP:I = 0x0

.field private static final TAG:Ljava/lang/String; = "PopupView"


# instance fields
.field private mSites:I

.field private mViewContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x9c

    .line 19
    iput v0, p0, Lme/kareluo/ui/PopupView;->mSites:I

    .line 33
    iput-object p1, p0, Lme/kareluo/ui/PopupView;->mViewContext:Landroid/content/Context;

    const/4 p1, -0x2

    .line 34
    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupView;->setWidth(I)V

    .line 35
    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupView;->setHeight(I)V

    .line 36
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 37
    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupView;->setFocusable(Z)V

    .line 38
    invoke-virtual {p0, p1}, Lme/kareluo/ui/PopupView;->setOutsideTouchable(Z)V

    return-void
.end method

.method private getOffset(Landroid/graphics/Rect;Landroid/graphics/Rect;II)Landroid/graphics/Point;
    .locals 3

    .line 143
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 144
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    sub-int/2addr p3, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    sub-int/2addr p4, v1

    invoke-virtual {v0, p3, p4}, Landroid/graphics/Rect;->offset(II)V

    .line 145
    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result p3

    if-nez p3, :cond_4

    .line 147
    iget p3, v0, Landroid/graphics/Rect;->bottom:I

    iget p4, p1, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    if-le p3, p4, :cond_0

    .line 148
    iget p3, p1, Landroid/graphics/Rect;->bottom:I

    iget p4, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p3, p4

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 151
    :goto_0
    iget p4, v0, Landroid/graphics/Rect;->top:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    if-ge p4, v2, :cond_1

    .line 152
    iget p3, p1, Landroid/graphics/Rect;->top:I

    iget p4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p3, p4

    .line 155
    :cond_1
    iget p4, v0, Landroid/graphics/Rect;->right:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    if-le p4, v2, :cond_2

    .line 156
    iget p4, p1, Landroid/graphics/Rect;->right:I

    iget v1, v0, Landroid/graphics/Rect;->right:I

    sub-int v1, p4, v1

    .line 159
    :cond_2
    iget p4, v0, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->left:I

    if-ge p4, v2, :cond_3

    .line 160
    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget p4, v0, Landroid/graphics/Rect;->left:I

    sub-int v1, p1, p4

    .line 163
    :cond_3
    invoke-virtual {v0, v1, p3}, Landroid/graphics/Rect;->offset(II)V

    .line 165
    :cond_4
    new-instance p1, Landroid/graphics/Point;

    iget p3, v0, Landroid/graphics/Rect;->left:I

    iget p4, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr p3, p4

    iget p4, v0, Landroid/graphics/Rect;->top:I

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p4, p2

    invoke-direct {p1, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method


# virtual methods
.method public getContentHeight()I
    .locals 1

    .line 65
    invoke-virtual {p0}, Lme/kareluo/ui/PopupView;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    return v0
.end method

.method public getContentWidth()I
    .locals 1

    .line 61
    invoke-virtual {p0}, Lme/kareluo/ui/PopupView;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    return v0
.end method

.method protected getContext()Landroid/content/Context;
    .locals 1

    .line 185
    iget-object v0, p0, Lme/kareluo/ui/PopupView;->mViewContext:Landroid/content/Context;

    return-object v0
.end method

.method public measureContentView()V
    .locals 2

    .line 42
    invoke-virtual {p0}, Lme/kareluo/ui/PopupView;->getContentView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 43
    invoke-virtual {p0}, Lme/kareluo/ui/PopupView;->getContentView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/view/View;->measure(II)V

    :cond_0
    return-void
.end method

.method public reviseFrameAndOrigin(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)[I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 70
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 72
    iget v1, p3, Landroid/graphics/Point;->x:I

    const/4 v2, 0x1

    if-ltz v1, :cond_0

    iget v1, p3, Landroid/graphics/Point;->y:I

    if-gez v1, :cond_1

    .line 73
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    shr-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    shr-int/2addr v3, v2

    invoke-virtual {p3, v1, v3}, Landroid/graphics/Point;->set(II)V

    .line 76
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget v1, p3, Landroid/graphics/Point;->x:I

    const/4 v3, 0x0

    aget v3, v0, v3

    add-int/2addr v1, v3

    iget p3, p3, Landroid/graphics/Point;->y:I

    aget v2, v0, v2

    add-int/2addr p3, v2

    invoke-virtual {p2, v1, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result p3

    if-nez p3, :cond_3

    .line 77
    :cond_2
    invoke-virtual {p1, p2}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    :cond_3
    return-object v0
.end method

.method public setSites(I)V
    .locals 0

    .line 48
    iput p1, p0, Lme/kareluo/ui/PopupView;->mSites:I

    return-void
.end method

.method public varargs setSites([I)V
    .locals 4

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lme/kareluo/ui/PopupView;->mSites:I

    .line 54
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 55
    iget v1, p0, Lme/kareluo/ui/PopupView;->mSites:I

    aget v2, p1, v0

    shl-int/lit8 v3, v0, 0x1

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    iput v1, p0, Lme/kareluo/ui/PopupView;->mSites:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p0, p1, v0, v0}, Lme/kareluo/ui/PopupView;->show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V

    return-void
.end method

.method public show(Landroid/view/View;Landroid/graphics/Point;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, p1, v0, p2}, Lme/kareluo/ui/PopupView;->show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V

    return-void
.end method

.method public show(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-virtual {p0, p1, p2, v0}, Lme/kareluo/ui/PopupView;->show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V

    return-void
.end method

.method public show(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez p3, :cond_0

    .line 96
    new-instance v2, Landroid/graphics/Point;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    move-object/from16 v2, p3

    :goto_0
    if-nez p2, :cond_1

    .line 97
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    .line 99
    :goto_1
    invoke-virtual {v0, v1, v3, v2}, Lme/kareluo/ui/PopupView;->reviseFrameAndOrigin(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)[I

    move-result-object v4

    const/4 v5, 0x0

    .line 101
    aget v6, v4, v5

    const/4 v7, 0x1

    aget v4, v4, v7

    .line 102
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v9

    .line 103
    invoke-virtual/range {p0 .. p0}, Lme/kareluo/ui/PopupView;->getContentWidth()I

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lme/kareluo/ui/PopupView;->getContentHeight()I

    move-result v11

    .line 105
    new-instance v12, Landroid/graphics/Rect;

    add-int v13, v4, v9

    add-int v14, v10, v6

    add-int v15, v11, v4

    add-int/2addr v15, v9

    invoke-direct {v12, v6, v13, v14, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v14, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v14, v6

    iget v15, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v15, v4

    invoke-direct {v0, v3, v12, v14, v15}, Lme/kareluo/ui/PopupView;->getOffset(Landroid/graphics/Rect;Landroid/graphics/Rect;II)Landroid/graphics/Point;

    move-result-object v12

    .line 108
    iget v14, v0, Lme/kareluo/ui/PopupView;->mSites:I

    :goto_2
    and-int/lit8 v15, v14, 0x3

    if-eqz v15, :cond_5

    if-eq v15, v7, :cond_4

    const/4 v7, 0x2

    if-eq v15, v7, :cond_3

    const/4 v7, 0x3

    if-eq v15, v7, :cond_2

    goto :goto_3

    :cond_2
    add-int v7, v13, v11

    .line 131
    iget v15, v3, Landroid/graphics/Rect;->bottom:I

    if-ge v7, v15, :cond_6

    .line 132
    iget v3, v12, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v1, v2, v3, v5}, Lme/kareluo/ui/PopupView;->showAtBottom(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void

    :cond_3
    add-int v7, v6, v8

    add-int/2addr v7, v10

    .line 125
    iget v15, v3, Landroid/graphics/Rect;->right:I

    if-ge v7, v15, :cond_6

    .line 126
    iget v3, v12, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, v2, v8, v3}, Lme/kareluo/ui/PopupView;->showAtRight(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void

    :cond_4
    sub-int v7, v6, v10

    .line 119
    iget v15, v3, Landroid/graphics/Rect;->left:I

    if-le v7, v15, :cond_6

    neg-int v3, v10

    .line 120
    iget v4, v12, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lme/kareluo/ui/PopupView;->showAtLeft(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void

    :cond_5
    sub-int v7, v4, v11

    .line 113
    iget v15, v3, Landroid/graphics/Rect;->top:I

    if-le v7, v15, :cond_6

    .line 114
    iget v3, v12, Landroid/graphics/Point;->x:I

    neg-int v4, v9

    sub-int/2addr v4, v11

    invoke-virtual {v0, v1, v2, v3, v4}, Lme/kareluo/ui/PopupView;->showAtTop(Landroid/view/View;Landroid/graphics/Point;II)V

    return-void

    :cond_6
    :goto_3
    if-gtz v14, :cond_7

    goto :goto_4

    :cond_7
    shr-int/lit8 v14, v14, 0x2

    if-gez v14, :cond_8

    :goto_4
    return-void

    :cond_8
    const/4 v7, 0x1

    goto :goto_2
.end method

.method public showAtBottom(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 0

    .line 181
    invoke-virtual {p0, p1, p3, p4}, Lme/kareluo/ui/PopupView;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public showAtLeft(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 0

    .line 173
    invoke-virtual {p0, p1, p3, p4}, Lme/kareluo/ui/PopupView;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public showAtRight(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 0

    .line 177
    invoke-virtual {p0, p1, p3, p4}, Lme/kareluo/ui/PopupView;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public showAtTop(Landroid/view/View;Landroid/graphics/Point;II)V
    .locals 0

    .line 169
    invoke-virtual {p0, p1, p3, p4}, Lme/kareluo/ui/PopupView;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method
