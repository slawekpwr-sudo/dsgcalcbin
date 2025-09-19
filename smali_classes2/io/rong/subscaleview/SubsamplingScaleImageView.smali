.class public Lio/rong/subscaleview/SubsamplingScaleImageView;
.super Landroid/view/View;
.source "SubsamplingScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/subscaleview/SubsamplingScaleImageView$DefaultOnStateChangedListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$DefaultOnImageEventListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$DefaultOnAnimationEventListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$TileLoadTask;,
        Lio/rong/subscaleview/SubsamplingScaleImageView$TilesInitTask;
    }
.end annotation


# static fields
.field public static final EASE_IN_OUT_QUAD:I = 0x2

.field public static final EASE_OUT_QUAD:I = 0x1

.field private static final MESSAGE_LONG_CLICK:I = 0x1

.field public static final ORIENTATION_0:I = 0x0

.field public static final ORIENTATION_180:I = 0xb4

.field public static final ORIENTATION_270:I = 0x10e

.field public static final ORIENTATION_90:I = 0x5a

.field public static final ORIENTATION_USE_EXIF:I = -0x1

.field public static final ORIGIN_ANIM:I = 0x1

.field public static final ORIGIN_DOUBLE_TAP_ZOOM:I = 0x4

.field public static final ORIGIN_FLING:I = 0x3

.field public static final ORIGIN_TOUCH:I = 0x2

.field public static final PAN_LIMIT_CENTER:I = 0x3

.field public static final PAN_LIMIT_INSIDE:I = 0x1

.field public static final PAN_LIMIT_OUTSIDE:I = 0x2

.field public static final SCALE_TYPE_CENTER_CROP:I = 0x2

.field public static final SCALE_TYPE_CENTER_INSIDE:I = 0x1

.field public static final SCALE_TYPE_CUSTOM:I = 0x3

.field public static final SCALE_TYPE_START:I = 0x4

.field private static final TAG:Ljava/lang/String;

.field public static final TILE_SIZE_AUTO:I = 0x7fffffff

.field private static final VALID_EASING_STYLES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_ORIENTATIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_PAN_LIMITS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_SCALE_TYPES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_ZOOM_STYLES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final ZOOM_FOCUS_CENTER:I = 0x2

.field public static final ZOOM_FOCUS_CENTER_IMMEDIATE:I = 0x3

.field public static final ZOOM_FOCUS_FIXED:I = 0x1

.field private static preferredBitmapConfig:Landroid/graphics/Bitmap$Config;


# instance fields
.field private anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

.field private bitmap:Landroid/graphics/Bitmap;

.field private bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/subscaleview/decoder/DecoderFactory<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private bitmapIsCached:Z

.field private bitmapIsPreview:Z

.field private bitmapPaint:Landroid/graphics/Paint;

.field private debug:Z

.field private debugLinePaint:Landroid/graphics/Paint;

.field private debugTextPaint:Landroid/graphics/Paint;

.field private decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

.field private final decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private final density:F

.field private detector:Landroid/view/GestureDetector;

.field private doubleTapZoomDuration:I

.field private doubleTapZoomScale:F

.field private doubleTapZoomStyle:I

.field private final dstArray:[F

.field private eagerLoadingEnabled:Z

.field private executor:Ljava/util/concurrent/Executor;

.field private fullImageSampleSize:I

.field private final handler:Landroid/os/Handler;

.field private imageLoadedSent:Z

.field private isPanning:Z

.field private isQuickScaling:Z

.field private isZooming:Z

.field private matrix:Landroid/graphics/Matrix;

.field private maxScale:F

.field private maxTileHeight:I

.field private maxTileWidth:I

.field private maxTouchCount:I

.field private minScale:F

.field private minimumScaleType:I

.field private minimumTileDpi:I

.field private onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

.field private onLongClickListener:Landroid/view/View$OnLongClickListener;

.field private onStateChangedListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

.field private orientation:I

.field private pRegion:Landroid/graphics/Rect;

.field private panEnabled:Z

.field private panLimit:I

.field private pendingScale:Ljava/lang/Float;

.field private quickScaleEnabled:Z

.field private quickScaleLastDistance:F

.field private quickScaleMoved:Z

.field private quickScaleSCenter:Landroid/graphics/PointF;

.field private final quickScaleThreshold:F

.field private quickScaleVLastPoint:Landroid/graphics/PointF;

.field private quickScaleVStart:Landroid/graphics/PointF;

.field private readySent:Z

.field private regionDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/subscaleview/decoder/DecoderFactory<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageRegionDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private sHeight:I

.field private sOrientation:I

.field private sPendingCenter:Landroid/graphics/PointF;

.field private sRect:Landroid/graphics/RectF;

.field private sRegion:Landroid/graphics/Rect;

.field private sRequestedCenter:Landroid/graphics/PointF;

.field private sWidth:I

.field private satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

.field private scale:F

.field private scaleStart:F

.field private singleDetector:Landroid/view/GestureDetector;

.field private final srcArray:[F

.field private tileBgPaint:Landroid/graphics/Paint;

.field private tileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;",
            ">;>;"
        }
    .end annotation
.end field

.field private uri:Landroid/net/Uri;

.field private vCenterStart:Landroid/graphics/PointF;

.field private vDistStart:F

.field private vTranslate:Landroid/graphics/PointF;

.field private vTranslateBefore:Landroid/graphics/PointF;

.field private vTranslateStart:Landroid/graphics/PointF;

.field private zoomEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 71
    const-class v0, Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x5a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v2, v0, v3

    const/16 v2, 0xb4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v2, v0, v5

    const/16 v2, 0x10e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v2, v0, v7

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v9, 0x4

    aput-object v2, v0, v9

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v4, v0, v1

    aput-object v6, v0, v3

    aput-object v8, v0, v5

    .line 109
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;

    new-array v0, v5, [Ljava/lang/Integer;

    aput-object v6, v0, v1

    aput-object v4, v0, v3

    .line 120
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;

    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v4, v0, v1

    aput-object v6, v0, v3

    aput-object v8, v0, v5

    .line 135
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;

    new-array v0, v9, [Ljava/lang/Integer;

    aput-object v6, v0, v1

    aput-object v4, v0, v3

    aput-object v8, v0, v5

    .line 154
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v7

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 347
    invoke-direct {p0, p1, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 326
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 195
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    const/high16 p2, 0x40000000    # 2.0f

    .line 198
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    .line 201
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result p2

    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale:F

    const/4 p2, -0x1

    .line 204
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I

    const/4 p2, 0x1

    .line 207
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    .line 210
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I

    const v0, 0x7fffffff

    .line 214
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    .line 215
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    .line 218
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;

    .line 221
    iput-boolean p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z

    .line 224
    iput-boolean p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    .line 225
    iput-boolean p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    .line 226
    iput-boolean p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 229
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F

    .line 230
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I

    const/16 v0, 0x1f4

    .line 231
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I

    .line 269
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0, p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 270
    new-instance v0, Lio/rong/subscaleview/decoder/CompatDecoderFactory;

    const-class v1, Lio/rong/subscaleview/decoder/SkiaImageDecoder;

    invoke-direct {v0, v1}, Lio/rong/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    .line 271
    new-instance v0, Lio/rong/subscaleview/decoder/CompatDecoderFactory;

    const-class v1, Lio/rong/subscaleview/decoder/SkiaImageRegionDecoder;

    invoke-direct {v0, v1}, Lio/rong/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 316
    iput-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->srcArray:[F

    new-array v0, v0, [F

    .line 317
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    .line 327
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->density:F

    const/16 v0, 0xa0

    .line 328
    invoke-virtual {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMinimumDpi(I)V

    .line 329
    invoke-virtual {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomDpi(I)V

    const/16 v0, 0x140

    .line 330
    invoke-virtual {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMinimumTileDpi(I)V

    .line 331
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    .line 332
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lio/rong/subscaleview/SubsamplingScaleImageView$1;

    invoke-direct {v1, p0}, Lio/rong/subscaleview/SubsamplingScaleImageView$1;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    .line 343
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p2, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleThreshold:F

    return-void
.end method

.method static synthetic access$000(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/view/View$OnLongClickListener;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/subscaleview/SubsamplingScaleImageView;)F
    .locals 0

    .line 69
    iget p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    return p0
.end method

.method static synthetic access$102(Lio/rong/subscaleview/SubsamplingScaleImageView;I)I
    .locals 0

    .line 69
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    return p1
.end method

.method static synthetic access$1400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    return p0
.end method

.method static synthetic access$1500(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1600(Lio/rong/subscaleview/SubsamplingScaleImageView;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z

    return p0
.end method

.method static synthetic access$1700(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$1702(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$1802(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$1902(Lio/rong/subscaleview/SubsamplingScaleImageView;F)F
    .locals 0

    .line 69
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    return p1
.end method

.method static synthetic access$2002(Lio/rong/subscaleview/SubsamplingScaleImageView;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    return p1
.end method

.method static synthetic access$201(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 69
    invoke-super {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method static synthetic access$2102(Lio/rong/subscaleview/SubsamplingScaleImageView;F)F
    .locals 0

    .line 69
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    return p1
.end method

.method static synthetic access$2200(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$2202(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2302(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2402(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2502(Lio/rong/subscaleview/SubsamplingScaleImageView;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z

    return p1
.end method

.method static synthetic access$2600(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method static synthetic access$301(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 69
    invoke-super {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method static synthetic access$5100(Lio/rong/subscaleview/SubsamplingScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$5200(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$5300(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/Rect;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$5400()Ljava/lang/String;
    .locals 1

    .line 69
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5500(Lio/rong/subscaleview/SubsamplingScaleImageView;Lio/rong/subscaleview/decoder/ImageRegionDecoder;III)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3, p4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onTilesInited(Lio/rong/subscaleview/decoder/ImageRegionDecoder;III)V

    return-void
.end method

.method static synthetic access$5600(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    return-object p0
.end method

.method static synthetic access$5700(Lio/rong/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

    return-object p0
.end method

.method static synthetic access$5800(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method

.method static synthetic access$5900(Lio/rong/subscaleview/SubsamplingScaleImageView;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onTileLoaded()V

    return-void
.end method

.method static synthetic access$600(Lio/rong/subscaleview/SubsamplingScaleImageView;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    return p0
.end method

.method static synthetic access$6000(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$6100(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Bitmap;IZ)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    return-void
.end method

.method static synthetic access$6300()Ljava/util/List;
    .locals 1

    .line 69
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$6400(Lio/rong/subscaleview/SubsamplingScaleImageView;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    return-object p0
.end method

.method static synthetic access$6402(Lio/rong/subscaleview/SubsamplingScaleImageView;Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    return-object p1
.end method

.method static synthetic access$6500(Lio/rong/subscaleview/SubsamplingScaleImageView;F)F
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$6600(Lio/rong/subscaleview/SubsamplingScaleImageView;FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3, p4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6800(Lio/rong/subscaleview/SubsamplingScaleImageView;ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V

    return-void
.end method

.method static synthetic access$700(Lio/rong/subscaleview/SubsamplingScaleImageView;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    return p0
.end method

.method static synthetic access$800(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/subscaleview/SubsamplingScaleImageView;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    return p0
.end method

.method static synthetic access$902(Lio/rong/subscaleview/SubsamplingScaleImageView;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    return p1
.end method

.method private calculateInSampleSize(F)I
    .locals 3

    .line 1447
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I

    if-lez v0, :cond_0

    .line 1448
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1449
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    .line 1450
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I

    int-to-float v0, v0

    div-float/2addr v0, v1

    mul-float p1, p1, v0

    .line 1453
    :cond_0
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v0, v0

    .line 1454
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int p1, v1

    if-eqz v0, :cond_6

    if-nez p1, :cond_1

    goto :goto_2

    .line 1462
    :cond_1
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, p1, :cond_3

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    if-le v1, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    goto :goto_1

    .line 1465
    :cond_3
    :goto_0
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1466
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ge p1, v0, :cond_4

    goto :goto_1

    :cond_4
    move p1, v0

    :goto_1
    mul-int/lit8 v0, v2, 0x2

    if-ge v0, p1, :cond_5

    move v2, v0

    goto :goto_1

    :cond_5
    return v2

    :cond_6
    :goto_2
    const/16 p1, 0x20

    return p1
.end method

.method private checkImageLoaded()Z
    .locals 2

    .line 1285
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z

    move-result v0

    .line 1286
    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 1287
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->preDraw()V

    const/4 v1, 0x1

    .line 1288
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z

    .line 1289
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageLoaded()V

    .line 1290
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz v1, :cond_0

    .line 1291
    invoke-interface {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onImageLoaded()V

    :cond_0
    return v0
.end method

.method private checkReady()Z
    .locals 3

    .line 1268
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v0, :cond_1

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1269
    :goto_0
    iget-boolean v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    if-nez v2, :cond_2

    if-eqz v0, :cond_2

    .line 1270
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->preDraw()V

    .line 1271
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    .line 1272
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onReady()V

    .line 1273
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz v1, :cond_2

    .line 1274
    invoke-interface {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onReady()V

    :cond_2
    return v0
.end method

.method private createPaints()V
    .locals 4

    .line 1301
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1302
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    .line 1303
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1304
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1305
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1307
    :cond_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    if-nez v0, :cond_2

    :cond_1
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v0, :cond_2

    .line 1308
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    .line 1309
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1310
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    const v2, -0xff01

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1311
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1312
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    .line 1313
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1314
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1315
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_2
    return-void
.end method

.method private varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 2455
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v0, :cond_0

    .line 2456
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private distance(FFFF)F
    .locals 0

    sub-float/2addr p1, p2

    sub-float/2addr p3, p4

    mul-float p1, p1, p1

    mul-float p3, p3, p3

    add-float/2addr p1, p3

    float-to-double p1, p1

    .line 2126
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 11

    .line 1011
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 1012
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_0

    .line 1014
    iget v0, v0, Landroid/graphics/PointF;->x:F

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 1015
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iput v0, p1, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 1018
    :cond_0
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v0

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 1019
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v0

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 1022
    :cond_1
    :goto_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1023
    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    float-to-double v4, v2

    float-to-double v6, v0

    const-wide v8, 0x3feccccccccccccdL    # 0.9

    mul-double v6, v6, v8

    const/4 v8, 0x1

    const/4 v9, 0x0

    cmpg-double v10, v4, v6

    if-lez v10, :cond_3

    iget v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v2, 0x1

    :goto_2
    if-eqz v2, :cond_4

    goto :goto_3

    .line 1024
    :cond_4
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result v0

    :goto_3
    move v4, v0

    .line 1025
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_5

    .line 1026
    invoke-virtual {p0, v4, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setScaleAndCenter(FLandroid/graphics/PointF;)V

    goto :goto_5

    :cond_5
    const/4 v6, 0x4

    if-eq v0, v1, :cond_7

    if-eqz v2, :cond_7

    .line 1027
    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    if-nez v1, :cond_6

    goto :goto_4

    :cond_6
    if-ne v0, v8, :cond_8

    .line 1030
    new-instance v7, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p0

    move v2, v4

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    invoke-virtual {v7, v9}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withInterruptible(Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withDuration(J)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    invoke-static {v0, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->access$1300(Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->start()V

    goto :goto_5

    .line 1028
    :cond_7
    :goto_4
    new-instance v0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v4, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    invoke-virtual {v0, v9}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withInterruptible(Z)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withDuration(J)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    invoke-static {v0, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->access$1300(Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;I)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->start()V

    .line 1032
    :cond_8
    :goto_5
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return-void
.end method

.method private ease(IJFFJ)F
    .locals 7

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    move-object v0, p0

    move-wide v1, p2

    move v3, p4

    move v4, p5

    move-wide v5, p6

    .line 2409
    invoke-direct/range {v0 .. v6}, Lio/rong/subscaleview/SubsamplingScaleImageView;->easeInOutQuad(JFFJ)F

    move-result p1

    return p1

    .line 2413
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Unexpected easing type: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    move-object v0, p0

    move-wide v1, p2

    move v3, p4

    move v4, p5

    move-wide v5, p6

    .line 2411
    invoke-direct/range {v0 .. v6}, Lio/rong/subscaleview/SubsamplingScaleImageView;->easeOutQuad(JFFJ)F

    move-result p1

    return p1
.end method

.method private easeInOutQuad(JFFJ)F
    .locals 0

    long-to-float p1, p1

    long-to-float p2, p5

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p2, p5

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p6, p1, p2

    if-gez p6, :cond_0

    div-float/2addr p4, p5

    mul-float p4, p4, p1

    :goto_0
    mul-float p4, p4, p1

    add-float/2addr p4, p3

    return p4

    :cond_0
    sub-float/2addr p1, p2

    neg-float p4, p4

    div-float/2addr p4, p5

    sub-float p5, p1, p5

    mul-float p1, p1, p5

    sub-float/2addr p1, p2

    goto :goto_0
.end method

.method private easeOutQuad(JFFJ)F
    .locals 0

    long-to-float p1, p1

    long-to-float p2, p5

    div-float/2addr p1, p2

    neg-float p2, p4

    mul-float p2, p2, p1

    const/high16 p4, 0x40000000    # 2.0f

    sub-float/2addr p1, p4

    mul-float p2, p2, p1

    add-float/2addr p2, p3

    return p2
.end method

.method private execute(Landroid/os/AsyncTask;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/AsyncTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "*>;)V"
        }
    .end annotation

    .line 1979
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 4

    .line 2097
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    if-nez v0, :cond_0

    .line 2098
    invoke-virtual {p2, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_0

    .line 2099
    :cond_0
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_1

    .line 2100
    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    iget v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    iget p1, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, p1

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 2101
    :cond_1
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0xb4

    if-ne v0, v1, :cond_2

    .line 2102
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, v1

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    iget v3, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p1

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 2104
    :cond_2
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget p1, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method

.method private fitToBounds(Z)V
    .locals 5

    .line 1545
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1547
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1549
    :goto_0
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    if-nez v2, :cond_1

    .line 1550
    new-instance v2, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v4, 0x0

    invoke-direct {v2, v1, v3, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    .line 1552
    :cond_1
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-static {v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F

    .line 1553
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v1

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 1554
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-direct {p0, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V

    .line 1555
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 1556
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    if-eqz v0, :cond_2

    .line 1557
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    .line 1558
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0, v0, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    :cond_2
    return-void
.end method

.method private fitToBounds(ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
    .locals 11

    .line 1492
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 1496
    :cond_0
    invoke-static {p2}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v0

    .line 1497
    invoke-static {p2}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F

    move-result v3

    invoke-direct {p0, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F

    move-result v3

    .line 1498
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v3

    .line 1499
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v3

    .line 1501
    iget v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1502
    iget v6, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v8

    div-int/2addr v8, v2

    int-to-float v8, v8

    sub-float/2addr v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1503
    iget v6, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v8

    div-int/2addr v8, v2

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 1505
    iget v6, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1506
    iget v6, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 1508
    :cond_2
    iget v6, v0, Landroid/graphics/PointF;->x:F

    neg-float v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1509
    iget v6, v0, Landroid/graphics/PointF;->y:F

    neg-float v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    .line 1513
    :goto_0
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v6

    const/high16 v8, 0x3f000000    # 0.5f

    if-gtz v6, :cond_4

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v6

    if-lez v6, :cond_3

    goto :goto_1

    :cond_3
    const/high16 v6, 0x3f000000    # 0.5f

    goto :goto_2

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v9

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v6, v9

    .line 1514
    :goto_2
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v9

    if-gtz v9, :cond_5

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v9

    if-lez v9, :cond_6

    :cond_5
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v9

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 1518
    :cond_6
    iget v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    if-ne v9, v7, :cond_7

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 1519
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    div-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 1520
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v4

    div-int/2addr v4, v2

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_3

    :cond_7
    if-eqz p1, :cond_8

    .line 1522
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, v4

    mul-float p1, p1, v6

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1523
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v5

    mul-float v2, v2, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_4

    .line 1525
    :cond_8
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 1526
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_3
    int-to-float v1, v1

    .line 1529
    :goto_4
    iget v2, v0, Landroid/graphics/PointF;->x:F

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/PointF;->x:F

    .line 1530
    iget p1, v0, Landroid/graphics/PointF;->y:F

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/PointF;->y:F

    .line 1532
    invoke-static {p2, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F

    return-void
.end method

.method private getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I
    .locals 9

    const-string v0, "content"

    .line 1934
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    :try_start_0
    const-string v2, "orientation"

    .line 1937
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v5

    .line 1938
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1940
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1941
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    .line 1942
    sget-object p2, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 1945
    :cond_0
    sget-object p2, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported orientation: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 1953
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    move v1, p1

    goto/16 :goto_2

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 1950
    :catch_0
    :try_start_1
    sget-object p1, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    const-string p2, "Could not get orientation of image from media store"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_9

    .line 1953
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_2

    :goto_1
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_3
    throw p1

    :cond_4
    const-string p1, "file:///"

    .line 1956
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "file:///android_asset/"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 1958
    :try_start_2
    new-instance p1, Landroid/support/media/ExifInterface;

    const/4 v0, 0x7

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/support/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string p2, "Orientation"

    const/4 v0, 0x1

    .line 1959
    invoke-virtual {p1, p2, v0}, Landroid/support/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v0, :cond_9

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    const/4 p2, 0x6

    if-ne p1, p2, :cond_6

    const/16 p1, 0x5a

    const/16 v1, 0x5a

    goto :goto_2

    :cond_6
    const/4 p2, 0x3

    if-ne p1, p2, :cond_7

    const/16 p1, 0xb4

    const/16 v1, 0xb4

    goto :goto_2

    :cond_7
    const/16 p2, 0x8

    if-ne p1, p2, :cond_8

    const/16 p1, 0x10e

    const/16 v1, 0x10e

    goto :goto_2

    .line 1969
    :cond_8
    sget-object p2, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported EXIF orientation: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    .line 1972
    :catch_1
    sget-object p1, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    const-string p2, "Could not get EXIF orientation of image"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_2
    return v1
.end method

.method private getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;
    .locals 3

    .line 2061
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMaximumBitmapWidth()I

    move-result v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMaximumBitmapHeight()I

    move-result p1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public static getPreferredBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 357
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->preferredBitmapConfig:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method private getRequiredRotation()I
    .locals 2

    .line 2113
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2114
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sOrientation:I

    :cond_0
    return v0
.end method

.method private declared-synchronized initialiseBaseLayer(Landroid/graphics/Point;)V
    .locals 12

    monitor-enter p0

    :try_start_0
    const-string v0, "initialiseBaseLayer maxTileDimensions=%dx%d"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 1324
    iget v4, p1, Landroid/graphics/Point;->x:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-direct {p0, v0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1326
    new-instance v0, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    new-instance v2, Landroid/graphics/PointF;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x0

    invoke-direct {v0, v3, v2, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    .line 1327
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-direct {p0, v4, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V

    .line 1331
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F

    move-result v0

    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I

    move-result v0

    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    .line 1332
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-le v0, v4, :cond_0

    .line 1333
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    div-int/2addr v0, v1

    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    .line 1336
    :cond_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ne v0, v4, :cond_1

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v0

    iget v1, p1, Landroid/graphics/Point;->x:I

    if-ge v0, v1, :cond_1

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v0

    iget v1, p1, Landroid/graphics/Point;->y:I

    if-ge v0, v1, :cond_1

    .line 1340
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    invoke-interface {p1}, Lio/rong/subscaleview/decoder/ImageRegionDecoder;->recycle()V

    .line 1341
    iput-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    .line 1342
    new-instance p1, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    iget-object v10, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    const/4 v11, 0x0

    move-object v6, p1

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lio/rong/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 1343
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_1

    .line 1347
    :cond_1
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->initialiseTileMap(Landroid/graphics/Point;)V

    .line 1349
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 1350
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 1351
    new-instance v1, Lio/rong/subscaleview/SubsamplingScaleImageView$TileLoadTask;

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    invoke-direct {v1, p0, v2, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$TileLoadTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Lio/rong/subscaleview/decoder/ImageRegionDecoder;Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)V

    .line 1352
    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_0

    .line 1354
    :cond_2
    invoke-direct {p0, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1358
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private initialiseTileMap(Landroid/graphics/Point;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 1566
    iget v3, v1, Landroid/graphics/Point;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, v1, Landroid/graphics/Point;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "initialiseTileMap maxTileDimensions=%dx%d"

    invoke-direct {v0, v3, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1567
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    .line 1568
    iget v2, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    move v6, v2

    const/4 v2, 0x1

    const/4 v3, 0x1

    .line 1573
    :goto_0
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v7

    div-int/2addr v7, v2

    .line 1574
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v8

    div-int/2addr v8, v3

    .line 1575
    div-int v9, v7, v6

    .line 1576
    div-int v10, v8, v6

    .line 1578
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " sampleSize = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "initialiseTileMap"

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " sWidth() = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " xTiles = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1580
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " sHeight() = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " yTiles = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1581
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, " sTileWidth = "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1582
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1583
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " subTileWidth = "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1584
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " subTileHeight = "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1585
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " maxTileDimensions.x = "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " maxTileDimensions.y = "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    add-int v11, v9, v2

    add-int/2addr v11, v5

    .line 1587
    iget v15, v1, Landroid/graphics/Point;->x:I

    if-gt v11, v15, :cond_9

    int-to-double v4, v9

    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v9

    move-object/from16 v16, v12

    int-to-double v11, v9

    const-wide/high16 v17, 0x3ff4000000000000L    # 1.25

    mul-double v11, v11, v17

    cmpl-double v9, v4, v11

    if-lez v9, :cond_0

    iget v4, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ge v6, v4, :cond_0

    move-object/from16 v5, v16

    goto/16 :goto_9

    :cond_0
    :goto_2
    add-int v4, v10, v3

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 1594
    iget v5, v1, Landroid/graphics/Point;->y:I

    if-gt v4, v5, :cond_8

    int-to-double v4, v10

    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v9

    int-to-double v9, v9

    mul-double v9, v9, v17

    cmpl-double v11, v4, v9

    if-lez v11, :cond_1

    iget v4, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ge v6, v4, :cond_1

    goto/16 :goto_8

    .line 1599
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \u8ba1\u7b97\u540e\u7684 xTiles = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " sTileHeight= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v16

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1600
    new-instance v4, Ljava/util/ArrayList;

    mul-int v9, v2, v3

    invoke-direct {v4, v9}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v2, :cond_6

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v3, :cond_5

    .line 1603
    new-instance v11, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    .line 1604
    invoke-static {v11, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4302(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;I)I

    .line 1605
    iget v12, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ne v6, v12, :cond_2

    const/4 v12, 0x1

    goto :goto_5

    :cond_2
    const/4 v12, 0x0

    :goto_5
    invoke-static {v11, v12}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    .line 1606
    new-instance v12, Landroid/graphics/Rect;

    mul-int v13, v9, v7

    mul-int v14, v10, v8

    add-int/lit8 v15, v2, -0x1

    if-ne v9, v15, :cond_3

    .line 1609
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v15

    goto :goto_6

    :cond_3
    add-int/lit8 v15, v9, 0x1

    mul-int v15, v15, v7

    :goto_6
    add-int/lit8 v1, v3, -0x1

    if-ne v10, v1, :cond_4

    .line 1610
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    goto :goto_7

    :cond_4
    add-int/lit8 v1, v10, 0x1

    mul-int v1, v1, v8

    :goto_7
    invoke-direct {v12, v13, v14, v15, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1606
    invoke-static {v11, v12}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4102(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1612
    new-instance v1, Landroid/graphics/Rect;

    const/4 v12, 0x0

    invoke-direct {v1, v12, v12, v12, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v11, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4202(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1613
    new-instance v1, Landroid/graphics/Rect;

    invoke-static {v11}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v13

    invoke-direct {v1, v13}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v11, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$5002(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1614
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p1

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    goto :goto_3

    :cond_6
    const/4 v12, 0x0

    .line 1617
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tileGrid.size() = "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1618
    iget-object v1, v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    if-ne v6, v1, :cond_7

    return-void

    :cond_7
    const-string v4, "----------------------------------------------"

    .line 1622
    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v4, " \u52a0\u5927\u62bd\u6837\u7387"

    .line 1623
    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1624
    div-int/lit8 v6, v6, 0x2

    move-object/from16 v1, p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_0

    :cond_8
    :goto_8
    move-object/from16 v5, v16

    const/4 v1, 0x1

    const/4 v12, 0x0

    add-int/lit8 v3, v3, 0x1

    .line 1596
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v4

    div-int v8, v4, v3

    .line 1597
    div-int v10, v8, v6

    move-object/from16 v1, p1

    move-object/from16 v16, v5

    goto/16 :goto_2

    :cond_9
    move-object v5, v12

    :goto_9
    const/4 v1, 0x1

    const/4 v12, 0x0

    add-int/lit8 v2, v2, 0x1

    .line 1589
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v4

    div-int v7, v4, v2

    .line 1590
    div-int v9, v7, v6

    move-object/from16 v1, p1

    move-object v12, v5

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_1
.end method

.method private isBaseLayerReady()Z
    .locals 6

    .line 1244
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    if-nez v0, :cond_0

    return v1

    .line 1246
    :cond_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 1248
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1249
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ne v4, v5, :cond_1

    .line 1250
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 1251
    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_3
    const/4 v1, 0x0

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    return v2
.end method

.method private limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 3

    .line 2362
    invoke-direct {p0, p1, p2, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;

    move-result-object p1

    .line 2363
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    .line 2364
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float p2, p2

    .line 2365
    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, v1

    div-float/2addr p2, p3

    int-to-float v0, v0

    .line 2366
    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p1

    div-float/2addr v0, p3

    .line 2367
    invoke-virtual {p4, p2, v0}, Landroid/graphics/PointF;->set(FF)V

    return-object p4
.end method

.method private limitedScale(F)F
    .locals 1

    .line 2391
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 2392
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method private minScale()F
    .locals 4

    .line 2375
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 2376
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    .line 2377
    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 2379
    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale:F

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    return v2

    .line 2383
    :cond_1
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v1

    int-to-float v1, v2

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0

    .line 2378
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v1

    int-to-float v1, v2

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private declared-synchronized onImageLoaded(Landroid/graphics/Bitmap;IZ)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "onImageLoaded"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 1900
    invoke-direct {p0, v0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1902
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v0, :cond_1

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-lez v0, :cond_1

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v0, v2, :cond_0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v0, v2, :cond_1

    .line 1903
    :cond_0
    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    .line 1905
    :cond_1
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-nez v0, :cond_2

    .line 1906
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1909
    :cond_2
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz v0, :cond_3

    .line 1910
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1913
    :cond_3
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    .line 1914
    iput-boolean p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    .line 1915
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1916
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    iput p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    .line 1917
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    .line 1918
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sOrientation:I

    .line 1919
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkReady()Z

    move-result p1

    .line 1920
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z

    move-result p2

    if-nez p1, :cond_4

    if-eqz p2, :cond_5

    .line 1922
    :cond_4
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    .line 1923
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1925
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onPreviewLoaded(Landroid/graphics/Bitmap;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "onPreviewLoaded"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 1879
    invoke-direct {p0, v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1880
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1884
    :cond_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 1885
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {p1, v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 1887
    :cond_1
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    :goto_0
    const/4 p1, 0x1

    .line 1889
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    .line 1890
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkReady()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1891
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    .line 1892
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1894
    :cond_2
    monitor-exit p0

    return-void

    .line 1881
    :cond_3
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1882
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onTileLoaded()V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "onTileLoaded"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 1795
    invoke-direct {p0, v0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1796
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkReady()Z

    .line 1797
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z

    .line 1798
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 1799
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-nez v0, :cond_0

    .line 1800
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    .line 1802
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1803
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-eqz v0, :cond_1

    .line 1804
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1806
    :cond_1
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    .line 1807
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    .line 1809
    :cond_2
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1810
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized onTilesInited(Lio/rong/subscaleview/decoder/ImageRegionDecoder;III)V
    .locals 5

    monitor-enter p0

    :try_start_0
    const-string v0, "onTilesInited sWidth=%d, sHeight=%d, sOrientation=%d"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 1695
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x2

    iget v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-direct {p0, v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1697
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v0, :cond_3

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-lez v0, :cond_3

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-eq v0, p3, :cond_3

    .line 1698
    :cond_0
    invoke-direct {p0, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    .line 1699
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 1700
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-nez v0, :cond_1

    .line 1701
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    const/4 v0, 0x0

    .line 1703
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1704
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-eqz v0, :cond_2

    .line 1705
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1707
    :cond_2
    iput-boolean v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    .line 1708
    iput-boolean v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    .line 1711
    :cond_3
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    .line 1712
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    .line 1713
    iput p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    .line 1714
    iput p4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sOrientation:I

    .line 1715
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkReady()Z

    .line 1716
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z

    move-result p1

    if-nez p1, :cond_4

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    if-lez p1, :cond_4

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    const p2, 0x7fffffff

    if-eq p1, p2, :cond_4

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    if-lez p1, :cond_4

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    if-eq p1, p2, :cond_4

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result p1

    if-lez p1, :cond_4

    .line 1717
    new-instance p1, Landroid/graphics/Point;

    iget p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    iget p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    invoke-direct {p1, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V

    .line 1719
    :cond_4
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    .line 1720
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1721
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private onTouchEventInternal(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 772
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 773
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_2a

    if-eq v1, v5, :cond_21

    if-eq v1, v3, :cond_0

    const/4 v6, 0x5

    if-eq v1, v6, :cond_2a

    const/4 v6, 0x6

    if-eq v1, v6, :cond_21

    const/16 v6, 0x105

    if-eq v1, v6, :cond_2a

    const/16 v2, 0x106

    if-eq v1, v2, :cond_21

    goto/16 :goto_c

    .line 805
    :cond_0
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    if-lez v1, :cond_1f

    const/high16 v1, 0x40a00000    # 5.0f

    if-lt v0, v3, :cond_8

    .line 808
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    invoke-direct {p0, v0, v6, v7, v8}, Lio/rong/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F

    move-result v0

    .line 809
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v6, v2

    .line 810
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v7, p1

    div-float/2addr v7, v2

    .line 812
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, p1, v6, v2, v7}, Lio/rong/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F

    move-result p1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    sub-float p1, v0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1

    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-eqz p1, :cond_1f

    .line 813
    :cond_1
    iput-boolean v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    .line 814
    iput-boolean v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 817
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    float-to-double v1, p1

    .line 818
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    iget v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    div-float v8, v0, v8

    iget v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    mul-float v8, v8, v9

    invoke-static {p1, v8}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 820
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result v8

    cmpg-float p1, p1, v8

    if-gtz p1, :cond_2

    .line 822
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    .line 823
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    .line 824
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/PointF;->set(FF)V

    .line 825
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    goto/16 :goto_0

    .line 826
    :cond_2
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    if-eqz p1, :cond_5

    .line 829
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v3

    .line 830
    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget-object v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v8

    .line 831
    iget v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    div-float v10, v8, v9

    mul-float p1, p1, v10

    div-float/2addr v8, v9

    mul-float v3, v3, v8

    .line 833
    iget-object v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    sub-float p1, v6, p1

    iput p1, v8, Landroid/graphics/PointF;->x:F

    sub-float p1, v7, v3

    .line 834
    iput p1, v8, Landroid/graphics/PointF;->y:F

    .line 835
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result p1

    int-to-double v8, p1

    mul-double v8, v8, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result p1

    int-to-double v10, p1

    cmpg-double p1, v8, v10

    if-gez p1, :cond_3

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float p1, p1, v3

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-gez p1, :cond_4

    :cond_3
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result p1

    int-to-double v8, p1

    mul-double v1, v1, v8

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    int-to-double v8, p1

    cmpg-double p1, v1, v8

    if-gez p1, :cond_7

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float p1, p1, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_7

    .line 836
    :cond_4
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 837
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/PointF;->set(FF)V

    .line 838
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 839
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    .line 840
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    goto :goto_0

    .line 842
    :cond_5
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz p1, :cond_6

    .line 844
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 845
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 848
    :cond_6
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v2

    div-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 849
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    div-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 852
    :cond_7
    :goto_0
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 853
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z

    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    goto/16 :goto_4

    .line 855
    :cond_8
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    if-eqz v0, :cond_13

    .line 858
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float v0, v0, v2

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleThreshold:F

    add-float/2addr v0, v1

    .line 860
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_9

    .line 861
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    .line 863
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_1

    :cond_a
    const/4 v1, 0x0

    .line 864
    :goto_1
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v6, 0x0

    invoke-virtual {v2, v6, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 866
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    div-float p1, v0, p1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p1, v2, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float p1, p1, v7

    const v7, 0x3cf5c28f    # 0.03f

    cmpl-float v7, p1, v7

    if-gtz v7, :cond_b

    .line 868
    iget-boolean v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z

    if-eqz v7, :cond_12

    .line 869
    :cond_b
    iput-boolean v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z

    .line 872
    iget v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    cmpl-float v7, v7, v6

    if-lez v7, :cond_d

    if-eqz v1, :cond_c

    add-float/2addr p1, v2

    move v2, p1

    goto :goto_2

    :cond_c
    sub-float/2addr v2, p1

    .line 876
    :cond_d
    :goto_2
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    float-to-double v7, p1

    .line 877
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result p1

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    iget v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    mul-float v9, v9, v2

    invoke-static {v1, v9}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 879
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    if-eqz p1, :cond_10

    .line 880
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    .line 881
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    .line 882
    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    div-float v9, v2, v3

    mul-float p1, p1, v9

    div-float/2addr v2, v3

    mul-float v1, v1, v2

    .line 884
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, p1

    iput v3, v2, Landroid/graphics/PointF;->x:F

    .line 885
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v1

    iput v2, p1, Landroid/graphics/PointF;->y:F

    .line 886
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result p1

    int-to-double v1, p1

    mul-double v1, v1, v7

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result p1

    int-to-double v9, p1

    cmpg-double p1, v1, v9

    if-gez p1, :cond_e

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float p1, p1, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gez p1, :cond_f

    :cond_e
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result p1

    int-to-double v1, p1

    mul-double v7, v7, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result p1

    int-to-double v1, p1

    cmpg-double p1, v7, v1

    if-gez p1, :cond_12

    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float p1, p1, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_12

    .line 887
    :cond_f
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 888
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    invoke-virtual {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 889
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 890
    iget p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    const/4 v0, 0x0

    goto :goto_3

    .line 893
    :cond_10
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz p1, :cond_11

    .line 895
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    mul-float v2, v2, v6

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 896
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->y:F

    goto :goto_3

    .line 899
    :cond_11
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v6

    div-int/2addr v6, v3

    int-to-float v6, v6

    mul-float v2, v2, v6

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 900
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v6

    div-int/2addr v6, v3

    int-to-float v3, v6

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->y:F

    .line 904
    :cond_12
    :goto_3
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    .line 906
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 907
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z

    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    :goto_4
    const/4 p1, 0x1

    goto/16 :goto_b

    .line 910
    :cond_13
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    if-nez v0, :cond_1f

    .line 913
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 914
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 917
    iget v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->density:F

    mul-float v3, v3, v1

    cmpl-float v1, v0, v3

    if-gtz v1, :cond_14

    cmpl-float v6, v2, v3

    if-gtz v6, :cond_14

    .line 918
    iget-boolean v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-eqz v6, :cond_1f

    .line 920
    :cond_14
    iget-object v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iget-object v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    add-float/2addr v7, v8

    iput v7, v6, Landroid/graphics/PointF;->x:F

    .line 921
    iget-object v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v8

    add-float/2addr v7, p1

    iput v7, v6, Landroid/graphics/PointF;->y:F

    .line 923
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    .line 924
    iget-object v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 925
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 926
    iget-object v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    cmpl-float p1, p1, v7

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_5

    :cond_15
    const/4 p1, 0x0

    .line 927
    :goto_5
    iget-object v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    cmpl-float v7, v6, v7

    if-eqz v7, :cond_16

    const/4 v7, 0x1

    goto :goto_6

    :cond_16
    const/4 v7, 0x0

    :goto_6
    if-eqz p1, :cond_17

    cmpl-float v8, v0, v2

    if-lez v8, :cond_17

    .line 928
    iget-boolean v8, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-nez v8, :cond_17

    const/4 v8, 0x1

    goto :goto_7

    :cond_17
    const/4 v8, 0x0

    :goto_7
    if-eqz v7, :cond_18

    cmpl-float v0, v2, v0

    if-lez v0, :cond_18

    .line 929
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_8

    :cond_18
    const/4 v0, 0x0

    .line 930
    :goto_8
    iget-object v9, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->y:F

    cmpl-float v6, v6, v9

    if-nez v6, :cond_19

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v6, v6, v3

    cmpl-float v6, v2, v6

    if-lez v6, :cond_19

    const/4 v6, 0x1

    goto :goto_9

    :cond_19
    const/4 v6, 0x0

    :goto_9
    if-nez v8, :cond_1b

    if-nez v0, :cond_1b

    if-eqz p1, :cond_1a

    if-eqz v7, :cond_1a

    if-nez v6, :cond_1a

    .line 931
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-eqz p1, :cond_1b

    .line 932
    :cond_1a
    iput-boolean v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    goto :goto_a

    :cond_1b
    if-gtz v1, :cond_1c

    cmpl-float p1, v2, v3

    if-lez p1, :cond_1d

    .line 935
    :cond_1c
    iput v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    .line 936
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 937
    invoke-direct {p0, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 939
    :cond_1d
    :goto_a
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    if-nez p1, :cond_1e

    .line 940
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 941
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 942
    invoke-direct {p0, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 945
    :cond_1e
    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z

    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    goto/16 :goto_4

    :cond_1f
    const/4 p1, 0x0

    :goto_b
    if-eqz p1, :cond_20

    .line 950
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 951
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return v5

    :cond_20
    :goto_c
    return v4

    .line 958
    :cond_21
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 959
    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    if-eqz v1, :cond_22

    .line 960
    iput-boolean v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    .line 961
    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z

    if-nez v1, :cond_22

    .line 962
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-direct {p0, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 965
    :cond_22
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    if-lez v1, :cond_28

    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    if-nez v1, :cond_23

    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    if-eqz v1, :cond_28

    .line 966
    :cond_23
    iget-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    if-eqz v1, :cond_25

    if-ne v0, v3, :cond_25

    .line 968
    iput-boolean v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 969
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v6, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v2, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 970
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    if-ne v1, v5, :cond_24

    .line 971
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_d

    .line 973
    :cond_24
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    :cond_25
    :goto_d
    const/4 p1, 0x3

    if-ge v0, p1, :cond_26

    .line 978
    iput-boolean v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    :cond_26
    if-ge v0, v3, :cond_27

    .line 982
    iput-boolean v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 983
    iput v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    .line 986
    :cond_27
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    return v5

    :cond_28
    if-ne v0, v5, :cond_29

    .line 990
    iput-boolean v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    .line 991
    iput-boolean v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 992
    iput v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    :cond_29
    return v5

    :cond_2a
    const/4 v1, 0x0

    .line 777
    iput-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 778
    invoke-direct {p0, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 779
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    if-lt v0, v3, :cond_2c

    .line 781
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    if-eqz v0, :cond_2b

    .line 783
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    invoke-direct {p0, v0, v1, v3, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F

    move-result v0

    .line 784
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    .line 785
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    .line 786
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 787
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v1, v3

    div-float/2addr v1, v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v3, p1

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_e

    .line 790
    :cond_2b
    iput v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    .line 793
    :goto_e
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_f

    .line 794
    :cond_2c
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    if-nez v0, :cond_2d

    .line 796
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 797
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 800
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v5, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2d
    :goto_f
    return v5
.end method

.method private preDraw()V
    .locals 4

    .line 1421
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v0, :cond_3

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1426
    :cond_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    if-eqz v0, :cond_2

    .line 1427
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 1428
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_1

    .line 1429
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    .line 1431
    :cond_1
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 1432
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->y:F

    const/4 v0, 0x0

    .line 1433
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 1434
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    const/4 v0, 0x1

    .line 1435
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 1436
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    :cond_2
    const/4 v0, 0x0

    .line 1440
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method private px(I)I
    .locals 1

    .line 2464
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->density:F

    int-to-float p1, p1

    mul-float v0, v0, p1

    float-to-int p1, v0

    return p1
.end method

.method private refreshRequiredTiles(Z)V
    .locals 8

    .line 1367
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1371
    :cond_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1375
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1376
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 1377
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-lt v4, v0, :cond_3

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    if-le v4, v0, :cond_4

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    iget v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-eq v4, v7, :cond_4

    .line 1378
    :cond_3
    invoke-static {v3, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    .line 1379
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1380
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1381
    invoke-static {v3, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1384
    :cond_4
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    const/4 v7, 0x1

    if-ne v4, v0, :cond_6

    .line 1385
    invoke-direct {p0, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileVisible(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1386
    invoke-static {v3, v7}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    .line 1387
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_2

    if-eqz p1, :cond_2

    .line 1388
    new-instance v4, Lio/rong/subscaleview/SubsamplingScaleImageView$TileLoadTask;

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    invoke-direct {v4, p0, v5, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$TileLoadTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Lio/rong/subscaleview/decoder/ImageRegionDecoder;Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)V

    .line 1389
    invoke-direct {p0, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_0

    .line 1391
    :cond_5
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    iget v7, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-eq v4, v7, :cond_2

    .line 1392
    invoke-static {v3, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    .line 1393
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 1394
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1395
    invoke-static {v3, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    goto :goto_0

    .line 1398
    :cond_6
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v4

    iget v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    if-ne v4, v5, :cond_2

    .line 1399
    invoke-static {v3, v7}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    goto/16 :goto_0

    :cond_7
    :goto_1
    return-void
.end method

.method private requestDisallowInterceptTouchEvent(Z)V
    .locals 1

    .line 1000
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1002
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private reset(Z)V
    .locals 5

    .line 544
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reset newImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 545
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 546
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scaleStart:F

    const/4 v2, 0x0

    .line 547
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    .line 548
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    .line 549
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 550
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 551
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 552
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    .line 553
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    .line 554
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 555
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    .line 556
    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    .line 557
    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    .line 558
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    .line 559
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vDistStart:F

    .line 560
    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F

    .line 561
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z

    .line 562
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    .line 563
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    .line 564
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    .line 565
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 566
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    .line 567
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 568
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    if-eqz p1, :cond_3

    .line 570
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    .line 571
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 573
    :try_start_0
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    if-eqz p1, :cond_0

    .line 574
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    invoke-interface {p1}, Lio/rong/subscaleview/decoder/ImageRegionDecoder;->recycle()V

    .line 575
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 578
    :cond_0
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 580
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-nez v0, :cond_1

    .line 581
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 583
    :cond_1
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    if-eqz p1, :cond_2

    .line 584
    invoke-interface {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 586
    :cond_2
    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    .line 587
    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    .line 588
    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sOrientation:I

    .line 589
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    .line 590
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    .line 591
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    .line 592
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z

    .line 593
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 594
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    .line 595
    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 578
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1

    .line 597
    :cond_3
    :goto_0
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    if-eqz p1, :cond_7

    .line 598
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 599
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 600
    invoke-static {v3, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Z)Z

    .line 601
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 602
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 603
    invoke-static {v3, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    goto :goto_1

    .line 607
    :cond_6
    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    .line 609
    :cond_7
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    return-void
.end method

.method private restoreState(Lio/rong/subscaleview/ImageViewState;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 2028
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageViewState;->getCenter()Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageViewState;->getOrientation()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2029
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageViewState;->getOrientation()I

    move-result v0

    iput v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    .line 2030
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageViewState;->getScale()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 2031
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageViewState;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 2032
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method private sHeight()I
    .locals 2

    .line 2082
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 2086
    :cond_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    return v0

    .line 2084
    :cond_1
    :goto_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    return v0
.end method

.method private sWidth()I
    .locals 2

    .line 2069
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 2073
    :cond_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    return v0

    .line 2071
    :cond_1
    :goto_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    return v0
.end method

.method private sendStateChanged(FLandroid/graphics/PointF;I)V
    .locals 2

    .line 3023
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    cmpl-float p1, v1, p1

    if-eqz p1, :cond_0

    .line 3024
    invoke-interface {v0, v1, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;->onScaleChanged(FI)V

    .line 3026
    :cond_0
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, p2}, Landroid/graphics/PointF;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 3027
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p2

    invoke-interface {p1, p2, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;->onCenterChanged(Landroid/graphics/PointF;I)V

    :cond_1
    return-void
.end method

.method private setGestureDetector(Landroid/content/Context;)V
    .locals 2

    .line 613
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lio/rong/subscaleview/SubsamplingScaleImageView$2;

    invoke-direct {v1, p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$2;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->detector:Landroid/view/GestureDetector;

    .line 664
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lio/rong/subscaleview/SubsamplingScaleImageView$3;

    invoke-direct {v1, p0}, Lio/rong/subscaleview/SubsamplingScaleImageView$3;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->singleDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method private setMatrixArray([FFFFFFFFF)V
    .locals 1

    const/4 v0, 0x0

    .line 1230
    aput p2, p1, v0

    const/4 p2, 0x1

    .line 1231
    aput p3, p1, p2

    const/4 p2, 0x2

    .line 1232
    aput p4, p1, p2

    const/4 p2, 0x3

    .line 1233
    aput p5, p1, p2

    const/4 p2, 0x4

    .line 1234
    aput p6, p1, p2

    const/4 p2, 0x5

    .line 1235
    aput p7, p1, p2

    const/4 p2, 0x6

    .line 1236
    aput p8, p1, p2

    const/4 p2, 0x7

    .line 1237
    aput p9, p1, p2

    return-void
.end method

.method public static setPreferredBitmapConfig(Landroid/graphics/Bitmap$Config;)V
    .locals 0

    .line 369
    sput-object p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->preferredBitmapConfig:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method private sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 3

    .line 2332
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    .line 2333
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F

    move-result v0

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    .line 2334
    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F

    move-result v1

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    .line 2335
    invoke-direct {p0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F

    move-result v2

    float-to-int v2, v2

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    .line 2336
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F

    move-result p1

    float-to-int p1, p1

    .line 2332
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private sourceToViewX(F)F
    .locals 2

    .line 2263
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 2266
    :cond_0
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    mul-float p1, p1, v1

    iget v0, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr p1, v0

    return p1
.end method

.method private sourceToViewY(F)F
    .locals 2

    .line 2273
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 2276
    :cond_0
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    mul-float p1, p1, v1

    iget v0, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr p1, v0

    return p1
.end method

.method private tileVisible(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z
    .locals 5

    const/4 v0, 0x0

    .line 1410
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F

    move-result v1

    .line 1411
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F

    move-result v2

    .line 1412
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F

    move-result v0

    .line 1413
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F

    move-result v3

    .line 1414
    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_0

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_0

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    cmpl-float p1, p1, v3

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private vTranslateForSCenter(FFF)Landroid/graphics/PointF;
    .locals 6

    .line 2346
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 2347
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 2348
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    if-nez v2, :cond_0

    .line 2349
    new-instance v2, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    new-instance v3, Landroid/graphics/PointF;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x0

    invoke-direct {v2, v4, v3, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    iput-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    .line 2351
    :cond_0
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {v2, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F

    .line 2352
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v2

    int-to-float v0, v0

    mul-float p1, p1, p3

    sub-float/2addr v0, p1

    int-to-float p1, v1

    mul-float p2, p2, p3

    sub-float/2addr p1, p2

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->set(FF)V

    const/4 p1, 0x1

    .line 2353
    iget-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-direct {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V

    .line 2354
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->satTemp:Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lio/rong/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method private viewToSourceX(F)F
    .locals 1

    .line 2146
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 2149
    :cond_0
    iget v0, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    div-float/2addr p1, v0

    return p1
.end method

.method private viewToSourceY(F)F
    .locals 1

    .line 2156
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 2159
    :cond_0
    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    div-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method public animateCenter(Landroid/graphics/PointF;)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 2

    .line 3041
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 3044
    :cond_0
    new-instance v0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    return-object v0
.end method

.method public animateScale(F)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 2

    .line 3055
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 3058
    :cond_0
    new-instance v0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    return-object v0
.end method

.method public animateScaleAndCenter(FLandroid/graphics/PointF;)Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    .locals 2

    .line 3070
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 3073
    :cond_0
    new-instance v0, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, p2, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Lio/rong/subscaleview/SubsamplingScaleImageView$1;)V

    return-object v0
.end method

.method public final getAppliedOrientation()I
    .locals 1

    .line 2797
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    return v0
.end method

.method public final getCenter()Landroid/graphics/PointF;
    .locals 2

    .line 2676
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 2677
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v0, v0

    int-to-float v1, v1

    .line 2678
    invoke-virtual {p0, v0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FF)Landroid/graphics/PointF;

    move-result-object v0

    return-object v0
.end method

.method public getMaxScale()F
    .locals 1

    .line 2639
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    return v0
.end method

.method public final getMinScale()F
    .locals 1

    .line 2648
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result v0

    return v0
.end method

.method public final getOrientation()I
    .locals 1

    .line 2787
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    return v0
.end method

.method public final getPanRemaining(Landroid/graphics/RectF;)V
    .locals 6

    .line 2530
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2534
    :cond_0
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    .line 2535
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    .line 2537
    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-ne v2, v3, :cond_1

    .line 2538
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    div-int/2addr v3, v4

    int-to-float v3, v3

    sub-float/2addr v2, v3

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->top:F

    .line 2539
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v3

    div-int/2addr v3, v4

    int-to-float v3, v3

    sub-float/2addr v2, v3

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->left:F

    .line 2540
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    div-int/2addr v3, v4

    int-to-float v3, v3

    sub-float/2addr v3, v1

    sub-float/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 2541
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v2

    div-int/2addr v2, v4

    int-to-float v2, v2

    sub-float/2addr v2, v0

    sub-float/2addr v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    goto :goto_0

    :cond_1
    if-ne v2, v4, :cond_2

    .line 2543
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->top:F

    .line 2544
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->left:F

    .line 2545
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    add-float/2addr v2, v1

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 2546
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    add-float/2addr v1, v0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    goto :goto_0

    .line 2548
    :cond_2
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->top:F

    .line 2549
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    neg-float v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Landroid/graphics/RectF;->left:F

    .line 2550
    iget-object v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 2551
    iget-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    :goto_0
    return-void
.end method

.method public final getSHeight()I
    .locals 1

    .line 2777
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    return v0
.end method

.method public final getSWidth()I
    .locals 1

    .line 2767
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    return v0
.end method

.method public final getScale()F
    .locals 1

    .line 2687
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    return v0
.end method

.method public final getState()Lio/rong/subscaleview/ImageViewState;
    .locals 4

    .line 2807
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz v0, :cond_0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v0, :cond_0

    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-lez v0, :cond_0

    .line 2808
    new-instance v0, Lio/rong/subscaleview/ImageViewState;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getScale()F

    move-result v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getOrientation()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lio/rong/subscaleview/ImageViewState;-><init>(FLandroid/graphics/PointF;I)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasImage()Z
    .locals 1

    .line 2991
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final isImageLoaded()Z
    .locals 1

    .line 2749
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z

    return v0
.end method

.method public final isPanEnabled()Z
    .locals 1

    .line 2855
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    return v0
.end method

.method public final isQuickScaleEnabled()Z
    .locals 1

    .line 2837
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z

    return v0
.end method

.method public final isReady()Z
    .locals 1

    .line 2729
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    return v0
.end method

.method public final isZoomEnabled()Z
    .locals 1

    .line 2819
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 28

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    .line 1041
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1042
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->createPaints()V

    .line 1045
    iget v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-eqz v0, :cond_29

    iget v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-eqz v0, :cond_29

    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_29

    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_10

    .line 1050
    :cond_0
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    if-nez v0, :cond_1

    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->decoder:Lio/rong/subscaleview/decoder/ImageRegionDecoder;

    if-eqz v0, :cond_1

    .line 1051
    invoke-direct/range {p0 .. p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {v11, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V

    .line 1057
    :cond_1
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->checkReady()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 1062
    :cond_2
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->preDraw()V

    .line 1065
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    const/4 v9, 0x0

    if-eqz v0, :cond_9

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1067
    iget v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 1068
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    if-nez v1, :cond_3

    .line 1069
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v9, v9}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 1071
    :cond_3
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 1073
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3200(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 1074
    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_4

    const/4 v10, 0x1

    goto :goto_0

    :cond_4
    const/4 v10, 0x0

    .line 1075
    :goto_0
    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v15

    .line 1076
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)I

    move-result v2

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)F

    move-result v5

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3600(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)F

    move-result v1

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)F

    move-result v3

    sub-float v6, v1, v3

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v7

    move-object/from16 v1, p0

    move-wide v3, v15

    invoke-direct/range {v1 .. v8}, Lio/rong/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F

    move-result v1

    iput v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 1079
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)I

    move-result v2

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v5, v1, Landroid/graphics/PointF;->x:F

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3700(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float v6, v1, v3

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v7

    move-object/from16 v1, p0

    move-wide v3, v15

    invoke-direct/range {v1 .. v8}, Lio/rong/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F

    move-result v17

    .line 1080
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)I

    move-result v2

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v5, v1, Landroid/graphics/PointF;->y:F

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3700(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float v6, v1, v3

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)J

    move-result-wide v7

    move-object/from16 v1, p0

    move-wide v3, v15

    invoke-direct/range {v1 .. v8}, Lio/rong/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F

    move-result v1

    .line 1082
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget-object v4, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-direct {v11, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F

    move-result v4

    sub-float v4, v4, v17

    sub-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/PointF;->x:F

    .line 1083
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->y:F

    iget-object v4, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v4}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-direct {v11, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F

    move-result v4

    sub-float/2addr v4, v1

    sub-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/PointF;->y:F

    if-nez v10, :cond_6

    .line 1086
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v1}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)F

    move-result v1

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3600(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)F

    move-result v2

    cmpl-float v1, v1, v2

    if-nez v1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v1, 0x1

    :goto_2
    invoke-direct {v11, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 1087
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v2}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3900(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)I

    move-result v2

    invoke-direct {v11, v0, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V

    .line 1088
    invoke-direct {v11, v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    if-eqz v10, :cond_8

    .line 1090
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1092
    :try_start_0
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;->onComplete()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 1094
    sget-object v1, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    const-string v2, "Error thrown by animation listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    :goto_3
    const/4 v0, 0x0

    .line 1097
    iput-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 1099
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    .line 1102
    :cond_9
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    const/16 v15, 0xb4

    const/16 v10, 0xf

    const/4 v8, 0x5

    if-eqz v0, :cond_1a

    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1105
    iget v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I

    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {v11, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1109
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v16, 0x0

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1110
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v0, :cond_a

    .line 1111
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 1112
    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$400(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v4

    if-nez v4, :cond_c

    invoke-static {v3}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_b

    :cond_c
    const/16 v16, 0x1

    goto :goto_4

    .line 1120
    :cond_d
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1121
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v0, :cond_f

    if-eqz v16, :cond_e

    goto :goto_6

    :cond_e
    const/16 v13, 0xf

    const/4 v14, 0x5

    goto/16 :goto_a

    .line 1122
    :cond_f
    :goto_6
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_7
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;

    .line 1123
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v11, v1, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 1124
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 1125
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    if-eqz v1, :cond_10

    .line 1126
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1128
    :cond_10
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    if-nez v1, :cond_11

    .line 1129
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 1131
    :cond_11
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 1132
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->srcArray:[F

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v5, v1

    const/4 v6, 0x0

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v7, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v9, v1

    const/16 v20, 0x0

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    move/from16 v21, v1

    move-object/from16 v1, p0

    const/4 v14, 0x5

    move v8, v9

    move/from16 v9, v20

    const/16 v13, 0xf

    move/from16 v10, v21

    invoke-direct/range {v1 .. v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V

    .line 1133
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v1

    if-nez v1, :cond_12

    .line 1134
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v6, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v7, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v9, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto/16 :goto_8

    .line 1135
    :cond_12
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v1

    const/16 v2, 0x5a

    if-ne v1, v2, :cond_13

    .line 1136
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v3, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v9, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v10, v1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto/16 :goto_8

    .line 1137
    :cond_13
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v1

    if-ne v1, v15, :cond_14

    .line 1138
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v3, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v9, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v10, v1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto :goto_8

    .line 1139
    :cond_14
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v1

    const/16 v2, 0x10e

    if-ne v1, v2, :cond_15

    .line 1140
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v6, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v7, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v9, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v10}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V

    .line 1142
    :cond_15
    :goto_8
    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->srcArray:[F

    const/16 v24, 0x0

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->dstArray:[F

    const/16 v26, 0x0

    const/16 v27, 0x4

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object/from16 v25, v3

    invoke-virtual/range {v22 .. v27}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 1143
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1145
    iget-boolean v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v1, :cond_17

    .line 1146
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_9

    :cond_16
    const/16 v13, 0xf

    const/4 v14, 0x5

    .line 1148
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-boolean v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v1, :cond_17

    .line 1149
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    invoke-direct {v11, v14}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    const/16 v3, 0x23

    invoke-direct {v11, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    const-string v4, "LOADING"

    invoke-virtual {v12, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1151
    :cond_17
    :goto_9
    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$400(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-boolean v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v1, :cond_18

    .line 1152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ISS "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " RECT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    invoke-direct {v11, v14}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-static/range {v19 .. v19}, Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lio/rong/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-direct {v11, v13}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_18
    const/4 v8, 0x5

    const/16 v10, 0xf

    goto/16 :goto_7

    :goto_a
    const/4 v8, 0x5

    const/16 v10, 0xf

    goto/16 :goto_5

    :cond_19
    const/16 v13, 0xf

    const/4 v14, 0x5

    goto/16 :goto_f

    :cond_1a
    const/16 v13, 0xf

    const/4 v14, 0x5

    .line 1158
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_24

    .line 1160
    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 1161
    iget-boolean v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    if-eqz v2, :cond_1b

    .line 1162
    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    mul-float v1, v1, v2

    .line 1163
    iget v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    int-to-float v2, v2

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    mul-float v0, v0, v2

    goto :goto_b

    :cond_1b
    move v0, v1

    .line 1166
    :goto_b
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    if-nez v2, :cond_1c

    .line 1167
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 1169
    :cond_1c
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 1170
    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1171
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1172
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1174
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    if-ne v0, v15, :cond_1d

    .line 1175
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    int-to-float v3, v3

    mul-float v1, v1, v3

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_c

    .line 1176
    :cond_1d
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_1e

    .line 1177
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    invoke-virtual {v0, v1, v9}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_c

    .line 1178
    :cond_1e
    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_1f

    .line 1179
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    invoke-virtual {v0, v9, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1182
    :cond_1f
    :goto_c
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_23

    .line 1183
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    if-nez v0, :cond_20

    .line 1184
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    .line 1186
    :cond_20
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    iget-boolean v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    if-eqz v1, :cond_21

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    goto :goto_d

    :cond_21
    iget v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    :goto_d
    int-to-float v1, v1

    iget-boolean v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z

    if-eqz v2, :cond_22

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    goto :goto_e

    :cond_22
    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    :goto_e
    int-to-float v2, v2

    invoke-virtual {v0, v9, v9, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1187
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1188
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1190
    :cond_23
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1193
    :cond_24
    :goto_f
    iget-boolean v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    if-eqz v0, :cond_29

    .line 1194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scale: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget v4, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "%.2f"

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-direct/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v3, v5

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v3, v2, [Ljava/lang/Object;

    iget v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v14}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v11, v13}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Translate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v5, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v5, v2, [Ljava/lang/Object;

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v5, v6

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v14}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    int-to-float v2, v2

    const/16 v3, 0x1e

    invoke-direct {v11, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1196
    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v0

    .line 1197
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Source center: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    iget v8, v0, Landroid/graphics/PointF;->x:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-static {v5, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v5, v6, [Ljava/lang/Object;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v9

    invoke-static {v1, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v14}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v1

    int-to-float v1, v1

    const/16 v2, 0x2d

    invoke-direct {v11, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1198
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    const v1, -0xff0001

    const v2, -0xffff01

    const/16 v4, 0x14

    const/high16 v5, -0x10000

    if-eqz v0, :cond_25

    .line 1199
    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4400(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {v11, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    .line 1200
    iget-object v6, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v6}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$4500(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v6

    invoke-virtual {v11, v6}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v6

    .line 1201
    iget-object v7, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v7}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v7

    invoke-virtual {v11, v7}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v7

    .line 1202
    iget v8, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/16 v9, 0xa

    invoke-direct {v11, v9}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v8, v0, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1203
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1204
    iget v0, v6, Landroid/graphics/PointF;->x:F

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-direct {v11, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v6, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1205
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1206
    iget v0, v7, Landroid/graphics/PointF;->x:F

    iget v6, v7, Landroid/graphics/PointF;->y:F

    const/16 v7, 0x19

    invoke-direct {v11, v7}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v6, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1207
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1208
    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual/range {p0 .. p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    invoke-direct {v11, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v6, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1210
    :cond_25
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    if-eqz v0, :cond_26

    .line 1211
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1212
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v5, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-direct {v11, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v5, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1214
    :cond_26
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_27

    .line 1215
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1216
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v11, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F

    move-result v0

    iget-object v2, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v11, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F

    move-result v2

    const/16 v4, 0x23

    invoke-direct {v11, v4}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1218
    :cond_27
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    if-eqz v0, :cond_28

    iget-boolean v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    if-eqz v0, :cond_28

    .line 1219
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1220
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-direct {v11, v3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->px(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1222
    :cond_28
    iget-object v0, v11, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    const v1, -0xff01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_29
    :goto_10
    return-void
.end method

.method protected onImageLoaded()V
    .locals 0

    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 693
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 694
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 695
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 696
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    if-eq v0, v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 701
    :goto_1
    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    if-lez v1, :cond_4

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    if-lez v1, :cond_4

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    .line 703
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result p1

    .line 704
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result p2

    goto :goto_2

    :cond_2
    if-eqz v2, :cond_3

    .line 706
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result p2

    int-to-double v0, p2

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result p2

    int-to-double v2, p2

    div-double/2addr v0, v2

    int-to-double v2, p1

    mul-double v0, v0, v2

    double-to-int p2, v0

    goto :goto_2

    :cond_3
    if-eqz v0, :cond_4

    .line 708
    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result p1

    int-to-double v0, p1

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result p1

    int-to-double v2, p1

    div-double/2addr v0, v2

    int-to-double v2, p2

    mul-double v0, v0, v2

    double-to-int p1, v0

    .line 711
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 712
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 713
    invoke-virtual {p0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onReady()V
    .locals 0

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 678
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v1, 0x0

    aput-object p3, v0, v1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 p4, 0x1

    aput-object p3, v0, p4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x2

    aput-object p1, v0, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v0, p2

    const-string p1, "onSizeChanged %dx%d -> %dx%d"

    invoke-direct {p0, p1, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 679
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    .line 680
    iget-boolean p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 681
    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 682
    iget p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 683
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 722
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2700(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 723
    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    return v1

    .line 726
    :cond_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 728
    :try_start_0
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    invoke-static {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;)Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;->onInterruptedByUser()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 730
    sget-object v2, Lio/rong/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;

    const-string v3, "Error thrown by animation listener"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 733
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 737
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_3

    .line 738
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->singleDetector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_2

    .line 739
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_2
    return v1

    .line 744
    :cond_3
    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z

    const/4 v2, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->detector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 745
    :cond_4
    iput-boolean v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isZooming:Z

    .line 746
    iput-boolean v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->isPanning:Z

    .line 747
    iput v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I

    return v1

    .line 751
    :cond_5
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    const/4 v3, 0x0

    if-nez v0, :cond_6

    .line 752
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    .line 754
    :cond_6
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    if-nez v0, :cond_7

    .line 755
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 757
    :cond_7
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    if-nez v0, :cond_8

    .line 758
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    .line 762
    :cond_8
    iget v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    .line 763
    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v3, v4}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 765
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onTouchEventInternal(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 766
    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    const/4 v5, 0x2

    invoke-direct {p0, v0, v4, v5}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V

    if-nez v3, :cond_a

    .line 767
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_1

    :cond_9
    const/4 v1, 0x0

    :cond_a
    :goto_1
    return v1
.end method

.method public recycle()V
    .locals 1

    const/4 v0, 0x1

    .line 2135
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    const/4 v0, 0x0

    .line 2136
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    .line 2137
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;

    .line 2138
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;

    .line 2139
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    return-void
.end method

.method public final resetScaleAndCenter()V
    .locals 3

    const/4 v0, 0x0

    .line 2710
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    const/4 v0, 0x0

    .line 2711
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 2712
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2713
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    goto :goto_0

    .line 2715
    :cond_0
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 2717
    :goto_0
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return-void
.end method

.method public final setBitmapAndFileUri(Landroid/graphics/Bitmap;Landroid/net/Uri;)V
    .locals 4

    .line 403
    invoke-static {}, Lio/rong/subscaleview/Utils;->getMaxLoader()I

    move-result v0

    if-eqz p1, :cond_0

    .line 404
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ge v1, v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v1, v0, :cond_0

    .line 405
    invoke-static {p1}, Lio/rong/subscaleview/ImageSource;->bitmap(Landroid/graphics/Bitmap;)Lio/rong/subscaleview/ImageSource;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;)V

    .line 406
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    .line 407
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    .line 408
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/subscaleview/Utils;->getScreenHeight(Landroid/content/Context;)I

    move-result v0

    .line 409
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lio/rong/subscaleview/Utils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    int-to-float v0, v0

    div-float/2addr v0, p2

    int-to-float p2, v1

    div-float/2addr p2, p1

    div-float p1, p2, v0

    float-to-double v0, p1

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    cmpl-double p1, v0, v2

    if-ltz p1, :cond_1

    const/high16 p1, 0x41200000    # 10.0f

    mul-float p1, p1, p2

    .line 414
    invoke-virtual {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMaxScale(F)V

    .line 415
    new-instance p1, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, p2

    div-float/2addr v2, v1

    invoke-direct {p1, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 416
    invoke-virtual {p0, p2, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setScaleAndCenter(FLandroid/graphics/PointF;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 421
    invoke-static {p2}, Lio/rong/subscaleview/ImageSource;->uri(Landroid/net/Uri;)Lio/rong/subscaleview/ImageSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setBitmapDecoderClass(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2506
    new-instance v0, Lio/rong/subscaleview/decoder/CompatDecoderFactory;

    invoke-direct {v0, p1}, Lio/rong/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    return-void

    .line 2504
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder class cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setBitmapDecoderFactory(Lio/rong/subscaleview/decoder/DecoderFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/subscaleview/decoder/DecoderFactory<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2519
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    return-void

    .line 2517
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder factory cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setBitmapFitX(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 432
    invoke-static {}, Lio/rong/subscaleview/Utils;->getMaxLoader()I

    move-result v0

    if-eqz p1, :cond_0

    .line 433
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ge v1, v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v1, v0, :cond_0

    .line 434
    invoke-static {p1}, Lio/rong/subscaleview/ImageSource;->bitmap(Landroid/graphics/Bitmap;)Lio/rong/subscaleview/ImageSource;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;)V

    .line 435
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    .line 436
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/subscaleview/Utils;->getScreenWidth(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p1

    const/high16 p1, 0x41200000    # 10.0f

    mul-float p1, p1, v0

    .line 438
    invoke-virtual {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMaxScale(F)V

    .line 439
    new-instance p1, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v0

    div-float/2addr v3, v2

    invoke-direct {p1, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 440
    invoke-virtual {p0, v0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setScaleAndCenter(FLandroid/graphics/PointF;)V

    :cond_0
    return-void
.end method

.method public final setDebug(Z)V
    .locals 0

    .line 2982
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->debug:Z

    return-void
.end method

.method public final setDoubleTapZoomDpi(I)V
    .locals 2

    .line 2911
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2912
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2913
    invoke-virtual {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomScale(F)V

    return-void
.end method

.method public final setDoubleTapZoomDuration(I)V
    .locals 1

    const/4 v0, 0x0

    .line 2934
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I

    return-void
.end method

.method public final setDoubleTapZoomScale(F)V
    .locals 0

    .line 2900
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F

    return-void
.end method

.method public final setDoubleTapZoomStyle(I)V
    .locals 3

    .line 2922
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2925
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I

    return-void

    .line 2923
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid zoom style: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setEagerLoadingEnabled(Z)V
    .locals 0

    .line 2973
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z

    return-void
.end method

.method public setExecutor(Ljava/util/concurrent/Executor;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 2959
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;

    return-void

    .line 2957
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Executor must not be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setImage(Lio/rong/subscaleview/ImageSource;)V
    .locals 1

    const/4 v0, 0x0

    .line 394
    invoke-virtual {p0, p1, v0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageViewState;)V

    return-void
.end method

.method public final setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageSource;)V
    .locals 1

    const/4 v0, 0x0

    .line 468
    invoke-virtual {p0, p1, p2, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageViewState;)V

    return-void
.end method

.method public final setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageViewState;)V
    .locals 8

    if-eqz p1, :cond_b

    const/4 v0, 0x1

    .line 490
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    if-eqz p3, :cond_0

    .line 492
    invoke-direct {p0, p3}, Lio/rong/subscaleview/SubsamplingScaleImageView;->restoreState(Lio/rong/subscaleview/ImageViewState;)V

    :cond_0
    const-string p3, "/"

    const-string v0, "android.resource://"

    if-eqz p2, :cond_5

    .line 496
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_4

    .line 499
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSWidth()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSHeight()I

    move-result v1

    if-lez v1, :cond_3

    .line 502
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSWidth()I

    move-result v1

    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    .line 503
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSHeight()I

    move-result v1

    iput v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    .line 504
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v1

    iput-object v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;

    .line 505
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 506
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->isCached()Z

    move-result v1

    iput-boolean v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z

    .line 507
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-direct {p0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 509
    :cond_1
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getUri()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_2

    .line 510
    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 511
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lio/rong/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    :cond_2
    move-object v6, v1

    .line 513
    new-instance p2, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    const/4 v7, 0x1

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lio/rong/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 514
    invoke-direct {p0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_0

    .line 500
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Preview image cannot be used unless dimensions are provided for the main image"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 497
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Preview image cannot be used when a bitmap is provided for the main image"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 518
    :cond_5
    :goto_0
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 v1, 0x0

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 519
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-static {p2, p3, v0, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1, v1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    goto/16 :goto_2

    .line 520
    :cond_6
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 521
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->isCached()Z

    move-result p1

    invoke-direct {p0, p2, v1, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    goto :goto_2

    .line 523
    :cond_7
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object p2

    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    .line 524
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getUri()Landroid/net/Uri;

    move-result-object p2

    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    .line 525
    iget-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    if-nez p2, :cond_8

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 526
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    .line 528
    :cond_8
    invoke-virtual {p1}, Lio/rong/subscaleview/ImageSource;->getTile()Z

    move-result p1

    if-nez p1, :cond_a

    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    if-eqz p1, :cond_9

    goto :goto_1

    .line 534
    :cond_9
    new-instance p1, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    iget-object v4, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lio/rong/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lio/rong/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 535
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_2

    .line 530
    :cond_a
    :goto_1
    new-instance p1, Lio/rong/subscaleview/SubsamplingScaleImageView$TilesInitTask;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;

    invoke-direct {p1, p0, p2, p3, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView$TilesInitTask;-><init>(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lio/rong/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;)V

    .line 531
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V

    :goto_2
    return-void

    .line 487
    :cond_b
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "imageSource must not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageViewState;)V
    .locals 1

    const/4 v0, 0x0

    .line 453
    invoke-virtual {p0, p1, v0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setImage(Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageSource;Lio/rong/subscaleview/ImageViewState;)V

    return-void
.end method

.method public final setMaxScale(F)V
    .locals 0

    .line 2595
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxScale:F

    return-void
.end method

.method public setMaxTileSize(I)V
    .locals 0

    .line 2042
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    .line 2043
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    return-void
.end method

.method public setMaxTileSize(II)V
    .locals 0

    .line 2053
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I

    .line 2054
    iput p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I

    return-void
.end method

.method public final setMaximumDpi(I)V
    .locals 2

    .line 2628
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2629
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2630
    invoke-virtual {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMinScale(F)V

    return-void
.end method

.method public final setMinScale(F)V
    .locals 0

    .line 2605
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minScale:F

    return-void
.end method

.method public final setMinimumDpi(I)V
    .locals 2

    .line 2616
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2617
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2618
    invoke-virtual {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->setMaxScale(F)V

    return-void
.end method

.method public final setMinimumScaleType(I)V
    .locals 3

    .line 2577
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2580
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I

    .line 2581
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2582
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 2583
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    :cond_0
    return-void

    .line 2578
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid scale type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMinimumTileDpi(I)V
    .locals 2

    .line 2661
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2662
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    .line 2663
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I

    .line 2664
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 2665
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    .line 2666
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setOnImageEventListener(Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;)V
    .locals 0

    .line 3009
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 2999
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOnStateChangedListener(Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;)V
    .locals 0

    .line 3019
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lio/rong/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

    return-void
.end method

.method public final setOrientation(I)V
    .locals 3

    .line 379
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 382
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->orientation:I

    const/4 p1, 0x0

    .line 383
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->reset(Z)V

    .line 384
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    .line 385
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->requestLayout()V

    return-void

    .line 380
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid orientation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setPanEnabled(Z)V
    .locals 3

    .line 2865
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panEnabled:Z

    if-nez p1, :cond_0

    .line 2866
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz p1, :cond_0

    .line 2867
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 2868
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->scale:F

    invoke-direct {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 2869
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2870
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V

    .line 2871
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setPanLimit(I)V
    .locals 3

    .line 2561
    sget-object v0, Lio/rong/subscaleview/SubsamplingScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2564
    iput p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->panLimit:I

    .line 2565
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2566
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V

    .line 2567
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    :cond_0
    return-void

    .line 2562
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid pan limit: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setQuickScaleEnabled(Z)V
    .locals 0

    .line 2846
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z

    return-void
.end method

.method public final setRegionDecoderClass(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageRegionDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2478
    new-instance v0, Lio/rong/subscaleview/decoder/CompatDecoderFactory;

    invoke-direct {v0, p1}, Lio/rong/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    return-void

    .line 2476
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder class cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setRegionDecoderFactory(Lio/rong/subscaleview/decoder/DecoderFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/subscaleview/decoder/DecoderFactory<",
            "+",
            "Lio/rong/subscaleview/decoder/ImageRegionDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2492
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lio/rong/subscaleview/decoder/DecoderFactory;

    return-void

    .line 2490
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder factory cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setScaleAndCenter(FLandroid/graphics/PointF;)V
    .locals 1

    const/4 v0, 0x0

    .line 2698
    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->anim:Lio/rong/subscaleview/SubsamplingScaleImageView$Anim;

    .line 2699
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 2700
    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 2701
    iput-object p2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    .line 2702
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return-void
.end method

.method public final setTileBackgroundColor(I)V
    .locals 2

    .line 2882
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 2883
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    goto :goto_0

    .line 2885
    :cond_0
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    .line 2886
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2887
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2889
    :goto_0
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->invalidate()V

    return-void
.end method

.method public final setZoomEnabled(Z)V
    .locals 0

    .line 2828
    iput-boolean p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z

    return-void
.end method

.method public final sourceToViewCoord(FF)Landroid/graphics/PointF;
    .locals 1

    .line 2297
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 2321
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 2324
    :cond_0
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F

    move-result p1

    invoke-direct {p0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F

    move-result p2

    invoke-virtual {p3, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-object p3
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 2

    .line 2286
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, v0, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 2309
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public viewToFileRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 4

    .line 2176
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 2179
    :cond_0
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    .line 2180
    invoke-direct {p0, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F

    move-result v0

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    .line 2181
    invoke-direct {p0, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F

    move-result v1

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    .line 2182
    invoke-direct {p0, v2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F

    move-result v2

    float-to-int v2, v2

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    .line 2183
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F

    move-result p1

    float-to-int p1, p1

    .line 2179
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    .line 2184
    invoke-direct {p0, p2, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 2185
    iget p1, p2, Landroid/graphics/Rect;->left:I

    const/4 v0, 0x0

    .line 2186
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v1, p2, Landroid/graphics/Rect;->top:I

    .line 2187
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sWidth:I

    iget v2, p2, Landroid/graphics/Rect;->right:I

    .line 2188
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sHeight:I

    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    .line 2189
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2185
    invoke-virtual {p2, p1, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 2191
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    if-eqz p1, :cond_1

    .line 2192
    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Rect;->offset(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final viewToSourceCoord(FF)Landroid/graphics/PointF;
    .locals 1

    .line 2229
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 2252
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 2255
    :cond_0
    invoke-direct {p0, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F

    move-result p1

    invoke-direct {p0, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F

    move-result p2

    invoke-virtual {p3, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-object p3
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 2

    .line 2218
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, v0, p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 2240
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1, p2}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public visibleFileRect(Landroid/graphics/Rect;)V
    .locals 3

    .line 2204
    iget-object v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/rong/subscaleview/SubsamplingScaleImageView;->readySent:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 2207
    :cond_0
    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/subscaleview/SubsamplingScaleImageView;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 2208
    invoke-virtual {p0, p1, p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->viewToFileRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    :cond_1
    :goto_0
    return-void
.end method
