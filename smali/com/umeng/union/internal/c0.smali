.class public Lcom/umeng/union/internal/c0;
.super Ljava/lang/Object;
.source "UMAdBannerFloatingWindow.java"


# static fields
.field private static final a:I = 0x3eb

.field private static final b:I = 0x50120


# instance fields
.field private c:Lcom/umeng/union/internal/e0;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Landroid/app/Activity;Lcom/umeng/union/internal/e0;)Landroid/view/WindowManager$LayoutParams;
    .locals 8

    .line 32
    invoke-static {p1}, Lcom/umeng/union/internal/x0;->a(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v0

    .line 33
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 34
    iget v2, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v2, 0x41a00000    # 20.0f

    .line 36
    invoke-static {v2}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 38
    invoke-virtual {p2}, Lcom/umeng/union/internal/e0;->g()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 39
    invoke-virtual {p2}, Lcom/umeng/union/internal/e0;->c()Landroid/graphics/Bitmap;

    move-result-object p2

    .line 45
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v0, v0, 0x2

    if-le v2, v0, :cond_0

    .line 47
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    mul-int v2, v2, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    div-int/2addr v2, p2

    .line 48
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    mul-int v0, v0, v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    div-int/2addr v0, p2

    goto :goto_0

    :cond_1
    const/high16 p2, 0x42a00000    # 80.0f

    .line 53
    invoke-static {p2}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v0

    :goto_0
    move v4, v0

    move v3, v1

    .line 55
    new-instance p2, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x3eb

    const v6, 0x50120

    const/4 v7, -0x3

    move-object v2, p2

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 64
    invoke-direct {p0, p1}, Lcom/umeng/union/internal/c0;->b(Landroid/app/Activity;)I

    move-result p1

    const/high16 v0, 0x42900000    # 72.0f

    .line 65
    invoke-static {v0}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/high16 v0, 0x41000000    # 8.0f

    .line 67
    invoke-static {v0}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    const p1, 0x3e99999a    # 0.3f

    .line 68
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/16 p1, 0x31

    .line 69
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 p1, 0x0

    .line 70
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    return-object p2
.end method

.method private a(Landroid/content/Context;)Landroid/view/WindowManager;
    .locals 1

    const-string/jumbo v0, "window"

    .line 71
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    return-object p1
.end method

.method private a(Lcom/umeng/union/internal/e0;)Lcom/umeng/union/internal/b1;
    .locals 2

    .line 72
    new-instance v0, Lcom/umeng/union/internal/c0$a;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/c0$a;-><init>(Lcom/umeng/union/internal/c0;Lcom/umeng/union/internal/e0;)V

    .line 81
    new-instance v1, Lcom/umeng/union/internal/b1;

    invoke-virtual {p1}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lcom/umeng/union/internal/b1;-><init>(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private b(Landroid/app/Activity;)I
    .locals 1

    .line 6
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 7
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 8
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 9
    iget p1, v0, Landroid/graphics/Rect;->top:I

    return p1
.end method


# virtual methods
.method public a()Lcom/umeng/union/internal/e0;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    return-object v0
.end method

.method public a(Landroid/app/Activity;)V
    .locals 1

    .line 21
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    if-eqz v0, :cond_0

    .line 22
    invoke-direct {p0, p1}, Lcom/umeng/union/internal/c0;->a(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 23
    iget-object p1, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    invoke-virtual {p1}, Lcom/umeng/union/internal/e0;->c()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 24
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 25
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 p1, 0x0

    .line 30
    iput-object p1, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    return-void
.end method

.method public a(Lcom/umeng/union/internal/e0;Landroid/app/Activity;)Z
    .locals 6

    const-string v0, "Banner"

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-eqz v3, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "Activity is finishing or does not have valid window token. Cannot show Banner."

    aput-object p2, p1, v2

    .line 2
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 5
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/e0;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 6
    invoke-direct {p0, p2}, Lcom/umeng/union/internal/c0;->a(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p2

    .line 7
    invoke-virtual {p1}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object v4

    .line 8
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 9
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 10
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 12
    :cond_1
    invoke-interface {p2, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 13
    invoke-virtual {p1}, Lcom/umeng/union/internal/e0;->a()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 14
    invoke-virtual {p1}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/umeng/union/internal/c0;->a(Lcom/umeng/union/internal/e0;)Lcom/umeng/union/internal/b1;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 16
    :cond_2
    iput-object p1, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v3, "Banner show err:"

    aput-object v3, p2, v2

    .line 20
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    invoke-static {v0, p2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/c0;->c:Lcom/umeng/union/internal/e0;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 5
    :cond_0
    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    return v0
.end method
