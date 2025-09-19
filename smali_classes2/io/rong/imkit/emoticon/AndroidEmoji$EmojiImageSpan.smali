.class public Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;
.super Landroid/text/style/ReplacementSpan;
.source "AndroidEmoji.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/emoticon/AndroidEmoji;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmojiImageSpan"
.end annotation


# static fields
.field public static final ALIGN_BOTTOM:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DynamicDrawableSpan"


# instance fields
.field mDrawable:Landroid/graphics/drawable/Drawable;

.field private mDrawableRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(I)V
    .locals 3

    .line 59
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    .line 60
    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$000()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 61
    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$100()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$000()Ljava/util/Map;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiInfo;

    iget p1, p1, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiInfo;->resId:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 62
    iget-object p1, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$200()F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    sub-int/2addr p1, v0

    .line 63
    iget-object v0, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$200()F

    move-result v2

    mul-float v2, v2, v1

    float-to-int v1, v2

    sub-int/2addr v0, v1

    .line 64
    iget-object v1, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1, v2, v2, p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_2
    return-void
.end method

.method synthetic constructor <init>(ILio/rong/imkit/emoticon/AndroidEmoji$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;-><init>(I)V

    return-void
.end method

.method private getCachedDrawable()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 124
    iget-object v0, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawableRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 131
    invoke-virtual {p0}, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 132
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawableRef:Ljava/lang/ref/WeakReference;

    :cond_1
    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->getCachedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 111
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 113
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p8, p3

    int-to-float p3, p8

    .line 115
    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->access$200()F

    move-result p4

    sub-float/2addr p3, p4

    float-to-int p3, p3

    int-to-float p3, p3

    .line 118
    invoke-virtual {p1, p5, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 119
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 120
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 85
    iget-object v0, p0, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .locals 0

    .line 92
    invoke-direct {p0}, Lio/rong/imkit/emoticon/AndroidEmoji$EmojiImageSpan;->getCachedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p5, :cond_0

    .line 96
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    neg-int p2, p2

    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    const/4 p2, 0x0

    .line 97
    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 99
    iget p3, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 100
    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 103
    :cond_0
    iget p1, p1, Landroid/graphics/Rect;->right:I

    return p1
.end method
