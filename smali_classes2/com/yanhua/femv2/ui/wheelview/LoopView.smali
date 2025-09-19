.class public Lcom/yanhua/femv2/ui/wheelview/LoopView;
.super Landroid/view/View;
.source "LoopView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;
    }
.end annotation


# instance fields
.field change:I

.field colorBlack:I

.field colorGray:I

.field colorLightGray:I

.field context:Landroid/content/Context;

.field firstLineY:I

.field private gestureDetector:Landroid/view/GestureDetector;

.field halfCircumference:I

.field handler:Landroid/os/Handler;

.field initPosition:I

.field isLoop:Z

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field itemsVisible:I

.field lineSpacingMultiplier:F

.field mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private mFuture:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field private mOffset:I

.field maxTextHeight:I

.field maxTextWidth:I

.field measuredHeight:I

.field measuredWidth:I

.field onItemSelectedListener:Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;

.field paddingLeft:I

.field paddingRight:I

.field paintCenterText:Landroid/graphics/Paint;

.field paintIndicator:Landroid/graphics/Paint;

.field paintOuterText:Landroid/graphics/Paint;

.field preCurrentIndex:I

.field private previousY:F

.field radius:I

.field secondLineY:I

.field private selectedItem:I

.field startTime:J

.field textSize:I

.field totalScrollY:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 89
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 v0, 0x0

    .line 76
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    .line 77
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    .line 84
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    const-wide/16 v0, 0x0

    .line 86
    iput-wide v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->startTime:J

    .line 90
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initLoopView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 94
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 p2, 0x0

    .line 76
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    .line 77
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    .line 84
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    const-wide/16 v0, 0x0

    .line 86
    iput-wide v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->startTime:J

    .line 95
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initLoopView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 40
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 p2, 0x0

    .line 76
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    .line 77
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    .line 84
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    const-wide/16 p2, 0x0

    .line 86
    iput-wide p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->startTime:J

    .line 100
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initLoopView(Landroid/content/Context;)V

    return-void
.end method

.method private initLoopView(Landroid/content/Context;)V
    .locals 2

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->context:Landroid/content/Context;

    .line 105
    new-instance v0, Lcom/yanhua/femv2/ui/wheelview/MessageHandler;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/wheelview/MessageHandler;-><init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->handler:Landroid/os/Handler;

    .line 106
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/yanhua/femv2/ui/wheelview/LoopViewGestureListener;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/wheelview/LoopViewGestureListener;-><init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->gestureDetector:Landroid/view/GestureDetector;

    .line 108
    iget-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->gestureDetector:Landroid/view/GestureDetector;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 109
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    const/4 p1, 0x1

    .line 110
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    const/16 p1, 0x9

    .line 111
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    .line 112
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    const p1, -0x505051

    .line 113
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorGray:I

    const p1, -0xddddde

    .line 114
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorBlack:I

    const p1, -0x3a3a3b

    .line 115
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorLightGray:I

    .line 116
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    const/4 p1, -0x1

    .line 117
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    .line 118
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPaints()V

    const/high16 p1, 0x41800000    # 16.0f

    .line 119
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setTextSize(F)V

    return-void
.end method

.method private initPaints()V
    .locals 3

    .line 123
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorGray:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 129
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorBlack:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    const v2, 0x3f866666    # 1.05f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextScaleX(F)V

    .line 133
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 134
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 136
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->colorLightGray:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 140
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v0, v2, :cond_0

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private measureTextWidthHeight()V
    .locals 6

    .line 210
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 211
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 212
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 213
    iget-object v4, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v3, v1, v5, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 214
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 215
    iget v4, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextWidth:I

    if-le v3, v4, :cond_0

    .line 216
    iput v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextWidth:I

    .line 218
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    const/4 v4, 0x2

    const-string v5, "\u661f\u671f"

    invoke-virtual {v3, v5, v1, v4, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 219
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 220
    iget v4, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    if-le v3, v4, :cond_1

    .line 221
    iput v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private remeasure()V
    .locals 5

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measureTextWidthHeight()V

    .line 185
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v0, v0

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    mul-float v0, v0, v1

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->halfCircumference:I

    .line 186
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->halfCircumference:I

    mul-int/lit8 v1, v0, 0x2

    int-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v1, v3

    double-to-int v1, v1

    iput v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredHeight:I

    int-to-double v0, v0

    div-double/2addr v0, v3

    double-to-int v0, v0

    .line 187
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->radius:I

    .line 188
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextWidth:I

    int-to-double v0, v0

    const-wide v2, 0x3fa999999999999aL    # 0.05

    mul-double v0, v0, v2

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    .line 189
    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    if-gt v1, v0, :cond_1

    .line 190
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    .line 192
    :cond_1
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextWidth:I

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    .line 194
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredHeight:I

    int-to-float v1, v0

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget v3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v4, v3

    mul-float v4, v4, v2

    sub-float/2addr v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    float-to-int v1, v1

    iput v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    int-to-float v0, v0

    int-to-float v1, v3

    mul-float v2, v2, v1

    add-float/2addr v0, v2

    div-float/2addr v0, v4

    float-to-int v0, v0

    .line 197
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    .line 199
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 200
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    if-eqz v0, :cond_2

    .line 201
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 203
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    .line 206
    :cond_3
    :goto_0
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    return-void
.end method


# virtual methods
.method public cancelFuture()V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledFuture;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 252
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    :cond_0
    return-void
.end method

.method public getContent()Ljava/lang/String;
    .locals 2

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->selectedItem:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getPaddingLeft()I
    .locals 1

    .line 285
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    return v0
.end method

.method public getPaddingRight()I
    .locals 1

    .line 290
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    return v0
.end method

.method public final getSelectedItem()I
    .locals 1

    .line 299
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->selectedItem:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 314
    iget-object v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    if-nez v1, :cond_0

    return-void

    .line 318
    :cond_0
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    new-array v8, v2, [Ljava/lang/String;

    .line 319
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float v2, v2

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v4, v4

    mul-float v3, v3, v4

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->change:I

    .line 320
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->change:I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v3, v1

    add-int/2addr v2, v3

    iput v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    .line 321
    iget-boolean v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    const/4 v9, 0x0

    if-nez v1, :cond_2

    .line 322
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    if-gez v1, :cond_1

    .line 323
    iput v9, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    .line 325
    :cond_1
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-le v1, v2, :cond_4

    .line 326
    iget-object v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    goto :goto_0

    .line 329
    :cond_2
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    if-gez v1, :cond_3

    .line 330
    iget-object v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    .line 332
    :cond_3
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-le v1, v2, :cond_4

    .line 333
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    .line 337
    :cond_4
    :goto_0
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float v1, v1

    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v3, v3

    mul-float v2, v2, v3

    rem-float/2addr v1, v2

    float-to-int v10, v1

    const/4 v1, 0x0

    .line 340
    :goto_1
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    if-ge v1, v2, :cond_a

    .line 341
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->preCurrentIndex:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, v1

    sub-int/2addr v3, v2

    .line 342
    iget-boolean v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    if-eqz v2, :cond_7

    if-gez v3, :cond_5

    .line 344
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v3, v2

    .line 346
    :cond_5
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-le v3, v2, :cond_6

    .line 347
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v3, v2

    .line 349
    :cond_6
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v8, v1

    goto :goto_2

    :cond_7
    const-string v2, ""

    if-gez v3, :cond_8

    .line 351
    aput-object v2, v8, v1

    goto :goto_2

    .line 352
    :cond_8
    iget-object v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-le v3, v4, :cond_9

    .line 353
    aput-object v2, v8, v1

    goto :goto_2

    .line 355
    :cond_9
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v8, v1

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 359
    :cond_a
    iget v11, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    const/4 v2, 0x0

    .line 360
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    int-to-float v3, v1

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    int-to-float v4, v4

    int-to-float v5, v1

    iget-object v6, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 362
    iget v1, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    int-to-float v3, v1

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    int-to-float v4, v4

    int-to-float v5, v1

    iget-object v6, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    .line 365
    :goto_3
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    if-ge v1, v2, :cond_10

    .line 366
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 369
    iget v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v2, v2

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    mul-float v2, v2, v3

    int-to-float v3, v1

    mul-float v3, v3, v2

    int-to-float v4, v10

    sub-float/2addr v3, v4

    float-to-double v3, v3

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double v3, v3, v5

    .line 370
    iget v12, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->halfCircumference:I

    int-to-double v12, v12

    div-double/2addr v3, v12

    const-wide v12, 0x4056800000000000L    # 90.0

    div-double v5, v3, v5

    const-wide v14, 0x4066800000000000L    # 180.0

    mul-double v5, v5, v14

    sub-double/2addr v12, v5

    double-to-float v5, v12

    const/high16 v6, 0x42b40000    # 90.0f

    cmpl-float v6, v5, v6

    if-gez v6, :cond_f

    const/high16 v6, -0x3d4c0000    # -90.0f

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_b

    goto/16 :goto_5

    .line 377
    :cond_b
    iget v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->radius:I

    int-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    iget v14, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->radius:I

    int-to-double v14, v14

    mul-double v12, v12, v14

    sub-double/2addr v5, v12

    .line 378
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    iget v14, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-double v14, v14

    mul-double v12, v12, v14

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    div-double/2addr v12, v14

    sub-double/2addr v5, v12

    double-to-int v5, v5

    const/4 v6, 0x0

    int-to-float v12, v5

    .line 379
    invoke-virtual {v7, v6, v12}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v6, 0x3f800000    # 1.0f

    .line 380
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-virtual {v7, v6, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 381
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    if-gt v5, v3, :cond_c

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    add-int/2addr v4, v5

    if-lt v4, v3, :cond_c

    .line 384
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 385
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    sub-int/2addr v4, v5

    invoke-virtual {v7, v9, v9, v3, v4}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 387
    aget-object v3, v8, v1

    int-to-float v4, v11

    iget v6, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v6, v6

    iget-object v12, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 388
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 389
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 390
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    sub-int/2addr v3, v5

    iget v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    float-to-int v2, v2

    invoke-virtual {v7, v9, v3, v5, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 392
    aget-object v2, v8, v1

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v3, v3

    iget-object v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 393
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_4

    .line 394
    :cond_c
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    if-gt v5, v3, :cond_d

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    add-int/2addr v4, v5

    if-lt v4, v3, :cond_d

    .line 397
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 398
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    sub-int/2addr v4, v5

    invoke-virtual {v7, v9, v9, v3, v4}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 400
    aget-object v3, v8, v1

    int-to-float v4, v11

    iget v6, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v6, v6

    iget-object v12, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 401
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 402
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 403
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    sub-int/2addr v3, v5

    iget v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    float-to-int v2, v2

    invoke-virtual {v7, v9, v3, v5, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 405
    aget-object v2, v8, v1

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v3, v3

    iget-object v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 406
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_4

    .line 407
    :cond_d
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->firstLineY:I

    if-lt v5, v3, :cond_e

    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    add-int/2addr v3, v5

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->secondLineY:I

    if-gt v3, v4, :cond_e

    .line 410
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    float-to-int v2, v2

    invoke-virtual {v7, v9, v9, v3, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 411
    aget-object v2, v8, v1

    int-to-float v3, v11

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v4, v4

    iget-object v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 412
    iget-object v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    aget-object v3, v8, v1

    invoke-interface {v2, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iput v2, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->selectedItem:I

    goto :goto_4

    .line 415
    :cond_e
    iget v3, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    float-to-int v2, v2

    invoke-virtual {v7, v9, v9, v3, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 416
    aget-object v2, v8, v1

    int-to-float v3, v11

    iget v4, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v4, v4

    iget-object v5, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 418
    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_6

    .line 375
    :cond_f
    :goto_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    :cond_10
    return-void
.end method

.method protected final onItemSelected()V
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->onItemSelectedListener:Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;

    if-eqz v0, :cond_0

    .line 308
    new-instance v0, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedRunnable;-><init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 426
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->remeasure()V

    .line 427
    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredWidth:I

    iget p2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->measuredHeight:I

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 432
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 433
    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    .line 435
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    if-nez v0, :cond_4

    .line 464
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 465
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->radius:I

    int-to-float v2, v0

    sub-float/2addr v2, p1

    int-to-float p1, v0

    div-float/2addr v2, p1

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->acos(D)D

    move-result-wide v5

    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->radius:I

    int-to-double v7, p1

    mul-double v5, v5, v7

    const/high16 p1, 0x40000000    # 2.0f

    div-float p1, v1, p1

    float-to-double v7, p1

    add-double/2addr v5, v7

    float-to-double v7, v1

    div-double/2addr v5, v7

    double-to-int p1, v5

    .line 468
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float v0, v0

    rem-float/2addr v0, v1

    add-float/2addr v0, v1

    rem-float/2addr v0, v1

    .line 470
    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->itemsVisible:I

    div-int/2addr v2, v4

    sub-int/2addr p1, v2

    int-to-float p1, p1

    mul-float p1, p1, v1

    sub-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    .line 473
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->startTime:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x78

    cmp-long p1, v0, v4

    if-lez p1, :cond_0

    .line 475
    sget-object p1, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->DAGGLE:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->smoothScroll(Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;)V

    goto :goto_0

    .line 478
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->CLICK:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->smoothScroll(Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;)V

    goto :goto_0

    .line 443
    :cond_1
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->previousY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    sub-float/2addr v0, v2

    .line 444
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->previousY:F

    .line 446
    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float p1, p1

    add-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    .line 449
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    if-nez p1, :cond_4

    .line 450
    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    neg-int p1, p1

    int-to-float p1, p1

    mul-float p1, p1, v1

    .line 451
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v3

    iget v2, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    mul-float v0, v0, v1

    .line 453
    iget v1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float v2, v1

    cmpg-float v2, v2, p1

    if-gez v2, :cond_2

    float-to-int p1, p1

    .line 454
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    goto :goto_0

    :cond_2
    int-to-float p1, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_4

    float-to-int p1, v0

    .line 456
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    goto :goto_0

    .line 437
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->startTime:J

    .line 438
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->cancelFuture()V

    .line 439
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->previousY:F

    .line 484
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->invalidate()V

    return v3
.end method

.method protected final scrollBy(F)V
    .locals 7

    .line 243
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->cancelFuture()V

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;-><init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;F)V

    const/16 p1, 0x14

    int-to-long v4, p1

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x0

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public final setInitPosition(I)V
    .locals 0

    .line 270
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    return-void
.end method

.method public final setItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    .line 279
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->remeasure()V

    .line 280
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->invalidate()V

    return-void
.end method

.method public setLineColor(I)V
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintIndicator:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method

.method public final setListener(Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->onItemSelectedListener:Lcom/yanhua/femv2/ui/wheelview/OnItemSelectedListener;

    return-void
.end method

.method public final setNotLoop()V
    .locals 1

    const/4 v0, 0x0

    .line 258
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    return-void
.end method

.method public setSelectItemColor(I)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method

.method public final setTextSize(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, p1

    float-to-int p1, v0

    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    .line 264
    iget-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 265
    iget-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintCenterText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->textSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_0
    return-void
.end method

.method public setUnSelectItemColor(I)V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paintOuterText:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method

.method public setViewPadding(IIII)V
    .locals 0

    .line 294
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingLeft:I

    .line 295
    iput p3, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->paddingRight:I

    return-void
.end method

.method smoothScroll(Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;)V
    .locals 7

    .line 228
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->cancelFuture()V

    .line 229
    sget-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->FLING:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;->DAGGLE:Lcom/yanhua/femv2/ui/wheelview/LoopView$ACTION;

    if-ne p1, v0, :cond_2

    .line 230
    :cond_0
    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    .line 231
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    int-to-float v0, v0

    rem-float/2addr v0, p1

    add-float/2addr v0, p1

    rem-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    .line 232
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    int-to-float v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p1, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    int-to-float v0, v0

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 233
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    goto :goto_0

    :cond_1
    neg-int p1, v0

    .line 235
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    .line 238
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/yanhua/femv2/ui/wheelview/SmoothScrollTimerTask;

    iget p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mOffset:I

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/wheelview/SmoothScrollTimerTask;-><init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;I)V

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0xa

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method
