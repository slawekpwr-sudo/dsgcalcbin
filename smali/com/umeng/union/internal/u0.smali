.class public Lcom/umeng/union/internal/u0;
.super Ljava/lang/Object;
.source "UMAdChecker.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/View;II)I
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/umeng/union/internal/u0;->b(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x3

    return p0

    .line 4
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/umeng/union/internal/u0;->b(Landroid/view/View;II)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p0, 0x4

    return p0

    .line 7
    :cond_1
    invoke-static {p0}, Lcom/umeng/union/internal/u0;->a(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x5

    return p0

    .line 10
    :cond_2
    invoke-static {}, Lcom/umeng/union/internal/u0;->b()Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x1

    return p0

    .line 13
    :cond_3
    invoke-static {}, Lcom/umeng/union/internal/u0;->a()Z

    move-result p0

    if-nez p0, :cond_4

    const/4 p0, 0x2

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private static a()Z
    .locals 2

    .line 14
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    .line 15
    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static a(Landroid/view/View;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 16
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 19
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 20
    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    .line 23
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int v2, v2, v1

    int-to-long v1, v2

    .line 24
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    mul-int v3, v3, p0

    int-to-long v3, v3

    const-wide/16 v5, 0x5

    mul-long v3, v3, v5

    const-wide/16 v5, 0x64

    .line 25
    div-long/2addr v3, v5

    cmp-long p0, v1, v3

    if-ltz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method private static b()Z
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/v0;->a()Z

    move-result v0

    return v0
.end method

.method private static b(Landroid/view/View;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static b(Landroid/view/View;II)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 3
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lt v1, p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    if-lt p0, p2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method
