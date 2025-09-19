.class public Lcom/edmodo/cropper/util/HandleUtil;
.super Ljava/lang/Object;
.source "HandleUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getOffset(Lcom/edmodo/cropper/cropwindow/handle/Handle;FFFFFFLandroid/graphics/PointF;)V
    .locals 1

    .line 125
    sget-object v0, Lcom/edmodo/cropper/util/HandleUtil$1;->$SwitchMap$com$edmodo$cropper$cropwindow$handle$Handle:[I

    invoke-virtual {p0}, Lcom/edmodo/cropper/cropwindow/handle/Handle;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    :goto_0
    const/4 p0, 0x0

    goto :goto_5

    :pswitch_0
    add-float/2addr p5, p3

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr p5, p0

    add-float/2addr p4, p6

    div-float/2addr p4, p0

    goto :goto_3

    :pswitch_1
    sub-float p0, p5, p1

    goto :goto_1

    :pswitch_2
    sub-float p0, p3, p1

    :goto_1
    move v0, p0

    goto :goto_0

    :pswitch_3
    sub-float v0, p5, p1

    goto :goto_2

    :pswitch_4
    sub-float v0, p3, p1

    :goto_2
    :pswitch_5
    sub-float p0, p6, p2

    goto :goto_5

    :goto_3
    :pswitch_6
    sub-float v0, p5, p1

    goto :goto_4

    :pswitch_7
    sub-float v0, p3, p1

    :goto_4
    :pswitch_8
    sub-float p0, p4, p2

    .line 167
    :goto_5
    iput v0, p7, Landroid/graphics/PointF;->x:F

    .line 168
    iput p0, p7, Landroid/graphics/PointF;->y:F

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_8
        :pswitch_1
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

.method public static getPressedHandle(FFFFFFF)Lcom/edmodo/cropper/cropwindow/handle/Handle;
    .locals 8

    .line 58
    invoke-static {p0, p1, p2, p3}, Lcom/edmodo/cropper/util/MathUtil;->calculateDistance(FFFF)F

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x7f800000    # Float.POSITIVE_INFINITY

    cmpg-float v3, v0, v2

    if-gez v3, :cond_0

    .line 61
    sget-object v2, Lcom/edmodo/cropper/cropwindow/handle/Handle;->TOP_LEFT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    goto :goto_0

    :cond_0
    move-object v2, v1

    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    .line 64
    :goto_0
    invoke-static {p0, p1, p4, p3}, Lcom/edmodo/cropper/util/MathUtil;->calculateDistance(FFFF)F

    move-result v3

    cmpg-float v4, v3, v0

    if-gez v4, :cond_1

    .line 67
    sget-object v2, Lcom/edmodo/cropper/cropwindow/handle/Handle;->TOP_RIGHT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    move v0, v3

    .line 70
    :cond_1
    invoke-static {p0, p1, p2, p5}, Lcom/edmodo/cropper/util/MathUtil;->calculateDistance(FFFF)F

    move-result v3

    cmpg-float v4, v3, v0

    if-gez v4, :cond_2

    .line 73
    sget-object v2, Lcom/edmodo/cropper/cropwindow/handle/Handle;->BOTTOM_LEFT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    move v0, v3

    .line 76
    :cond_2
    invoke-static {p0, p1, p4, p5}, Lcom/edmodo/cropper/util/MathUtil;->calculateDistance(FFFF)F

    move-result v3

    cmpg-float v4, v3, v0

    if-gez v4, :cond_3

    .line 79
    sget-object v2, Lcom/edmodo/cropper/cropwindow/handle/Handle;->BOTTOM_RIGHT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    move v0, v3

    :cond_3
    cmpg-float v0, v0, p6

    if-gtz v0, :cond_4

    return-object v2

    :cond_4
    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p4

    move v6, p3

    move v7, p6

    .line 87
    invoke-static/range {v2 .. v7}, Lcom/edmodo/cropper/util/HandleUtil;->isInHorizontalTargetZone(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 88
    sget-object p0, Lcom/edmodo/cropper/cropwindow/handle/Handle;->TOP:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    return-object p0

    :cond_5
    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p4

    move v6, p5

    move v7, p6

    .line 89
    invoke-static/range {v2 .. v7}, Lcom/edmodo/cropper/util/HandleUtil;->isInHorizontalTargetZone(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 90
    sget-object p0, Lcom/edmodo/cropper/cropwindow/handle/Handle;->BOTTOM:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    return-object p0

    :cond_6
    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p5

    move v7, p6

    .line 91
    invoke-static/range {v2 .. v7}, Lcom/edmodo/cropper/util/HandleUtil;->isInVerticalTargetZone(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 92
    sget-object p0, Lcom/edmodo/cropper/cropwindow/handle/Handle;->LEFT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    return-object p0

    :cond_7
    move v2, p0

    move v3, p1

    move v4, p4

    move v5, p3

    move v6, p5

    move v7, p6

    .line 93
    invoke-static/range {v2 .. v7}, Lcom/edmodo/cropper/util/HandleUtil;->isInVerticalTargetZone(FFFFFF)Z

    move-result p6

    if-eqz p6, :cond_8

    .line 94
    sget-object p0, Lcom/edmodo/cropper/cropwindow/handle/Handle;->RIGHT:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    return-object p0

    .line 99
    :cond_8
    invoke-static/range {p0 .. p5}, Lcom/edmodo/cropper/util/HandleUtil;->isWithinBounds(FFFFFF)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 100
    sget-object p0, Lcom/edmodo/cropper/cropwindow/handle/Handle;->CENTER:Lcom/edmodo/cropper/cropwindow/handle/Handle;

    return-object p0

    :cond_9
    return-object v1
.end method

.method private static isInHorizontalTargetZone(FFFFFF)Z
    .locals 0

    cmpl-float p2, p0, p2

    if-lez p2, :cond_0

    cmpg-float p0, p0, p3

    if-gez p0, :cond_0

    sub-float/2addr p1, p4

    .line 193
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p5

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isInVerticalTargetZone(FFFFFF)Z
    .locals 0

    sub-float/2addr p0, p2

    .line 216
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p5

    if-gtz p0, :cond_0

    cmpl-float p0, p1, p3

    if-lez p0, :cond_0

    cmpg-float p0, p1, p4

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isWithinBounds(FFFFFF)Z
    .locals 0

    cmpl-float p2, p0, p2

    if-ltz p2, :cond_0

    cmpg-float p0, p0, p4

    if-gtz p0, :cond_0

    cmpl-float p0, p1, p3

    if-ltz p0, :cond_0

    cmpg-float p0, p1, p5

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
