.class public Lcom/yanhua/femv2/ui/ScanLayout;
.super Landroid/widget/FrameLayout;
.source "ScanLayout.java"


# instance fields
.field private animationDuration:I

.field private imgMoveRect:Landroid/graphics/Rect;

.field private isAlpha:Z

.field private scanImg:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    const/16 p1, 0x7d0

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->isAlpha:Z

    .line 30
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ScanLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    const/16 p1, 0x7d0

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->isAlpha:Z

    .line 34
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ScanLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 25
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    const/16 p1, 0x7d0

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->isAlpha:Z

    .line 38
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ScanLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 25
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    const/16 p1, 0x7d0

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->isAlpha:Z

    .line 43
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ScanLayout;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    const v0, 0x7f0903ea

    .line 47
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/ScanLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public notifySizeChangeOK(Landroid/graphics/Rect;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 52
    :cond_0
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-ne v0, v1, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-ne v0, v1, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->right:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-ne v0, v1, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-ne v0, v1, :cond_1

    return-void

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    if-nez v0, :cond_2

    const v0, 0x7f0903ea

    .line 58
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/ScanLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    .line 60
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "notifySizeChangeOK-Recv:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScanLayout"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    .line 66
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    .line 67
    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->imgMoveRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-direct {p1, v2, v2, v0, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 68
    iget v0, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 v0, -0x1

    .line 69
    invoke-virtual {p1, v0}, Landroid/view/animation/TranslateAnimation;->setRepeatCount(I)V

    .line 70
    new-instance v1, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 71
    iget-boolean v3, p0, Lcom/yanhua/femv2/ui/ScanLayout;->isAlpha:Z

    if-eqz v3, :cond_3

    .line 72
    new-instance v3, Landroid/view/animation/AlphaAnimation;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 73
    iget v2, p0, Lcom/yanhua/femv2/ui/ScanLayout;->animationDuration:I

    int-to-long v4, v2

    invoke-virtual {v3, v4, v5}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 74
    invoke-virtual {v3, v0}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    .line 75
    invoke-virtual {v1, v3}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 78
    :cond_3
    invoke-virtual {v1, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ScanLayout;->scanImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_4
    return-void
.end method
