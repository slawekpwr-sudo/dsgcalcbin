.class public Lcom/yanhua/femv2/ui/ChipPinView;
.super Landroid/view/SurfaceView;
.source "ChipPinView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;,
        Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;
    }
.end annotation


# static fields
.field private static final BG_COLOR:I = -0x1

.field private static final CHIP_BG_COLOR:I = -0x1000000

.field private static final CHIP_DESC_TS_COLOR:I = -0xbbbbbc

.field private static final CHIP_DESC_TS_LARGE:I = 0x1a

.field private static final CHIP_DESC_TS_NORMAL:I = 0x14

.field private static final CHIP_DESC_TS_SMALL:I = 0x10

.field private static final CHIP_DESC_TS_XLARGE:I = 0x22

.field private static final CHIP_INNER_TS_COLOR:I = -0x1

.field private static final CHIP_INNER_TS_LARGE:I = 0x1a

.field private static final CHIP_INNER_TS_NORMAL:I = 0x14

.field private static final CHIP_INNER_TS_SMALL:I = 0x10

.field private static final CHIP_INNER_TS_XLARGE:I = 0x22

.field private static final PIN_DESC_TS_COLOR:I = -0xbbbbbc

.field private static final PIN_LINE_COLOR_DESC_TS_LARGE:I = 0x14

.field private static final PIN_LINE_COLOR_DESC_TS_NORMAL:I = 0x11

.field private static final PIN_LINE_COLOR_DESC_TS_SMALL:I = 0xe

.field private static final PIN_LINE_COLOR_DESC_TS_XLARGE:I = 0x17

.field private static final PIN_LINE_COLOR_ERROR:I = -0x10000

.field private static final PIN_LINE_COLOR_IGNORE:I = -0x777778

.field private static final PIN_LINE_COLOR_OK:I = -0xff0100

.field private static final PIN_LINE_COLOR_TEST:I = -0xffff01

.field private static final PIN_LINE_COLOR_WARNING:I = -0x100

.field private static final PIN_LINE_H_LARGE:I = 0x8

.field private static final PIN_LINE_H_NORMAL:I = 0x5

.field private static final PIN_LINE_H_SMALL:I = 0x3

.field private static final PIN_LINE_H_XLARGE:I = 0xc

.field public static final PIN_STATE_ERROR:I = 0x11

.field public static final PIN_STATE_IGNORE:I = 0x1

.field public static final PIN_STATE_OK:I = 0x0

.field public static final PIN_STATE_TEST:I = 0x20

.field public static final PIN_STATE_WARNING:I = 0x10

.field private static final PIN_STMT_DESC_SPACE_LARGE:I = 0x16

.field private static final PIN_STMT_DESC_SPACE_NORMAL:I = 0x8

.field private static final PIN_STMT_DESC_SPACE_SMALL:I = 0x5

.field private static final PIN_STMT_DESC_SPACE_XLARGE:I = 0x10

.field private static final TAG:Ljava/lang/String;

.field private static final TIMEOUT_MS:J = 0xbb8L


# instance fields
.field private animPinNumRectsSA:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private canvas:Landroid/graphics/Canvas;

.field private chipDescTextSize:F

.field private chipInnerTextMargin:I

.field private chipInnerTextSize:F

.field private chipInnerTextWidth:I

.field private chipName:Ljava/lang/String;

.field private chipOrientationFlagRadius:I

.field private chipRect:Landroid/graphics/Rect;

.field private holder:Landroid/view/SurfaceHolder;

.field private isCanDraw:Z

.field private isDrawThreadNotify:Z

.field private isDrawing:Z

.field private isNotify:Z

.field private isReqRefreshDraw:Z

.field private isReqWaiting:Z

.field private isStop:Z

.field private leftPinNumPoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private paint:Landroid/graphics/Paint;

.field private pinColorStmtItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;",
            ">;"
        }
    .end annotation
.end field

.field private pinDescItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;",
            ">;"
        }
    .end annotation
.end field

.field private pinDescNotStrokeWidth:I

.field private pinLineColorDescTextSize:I

.field private pinLineColorStmtMargin:I

.field private pinLineColorStmtRect:Landroid/graphics/Rect;

.field private pinLineColorTextMarginLeft:I

.field private pinLineColorWidth:I

.field private pinLineStrokeWidth:I

.field private pinLineWidth:I

.field private pinStmtDesSpace:I

.field private refreshPinLinePoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private refreshRectMax:Landroid/graphics/Rect;

.field private rightPinNumPoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final surfaceDrawThreadLock:Ljava/lang/Object;

.field private final surfaceLock:Ljava/lang/Object;

.field private temPoint:Landroid/graphics/Point;

.field private temRect:Landroid/graphics/Rect;

.field private temRectF:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/ChipPinView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 160
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/ChipPinView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 164
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/ChipPinView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 168
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/yanhua/femv2/ui/ChipPinView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 172
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 95
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    .line 97
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    .line 99
    new-instance p3, Ljava/util/ArrayList;

    const/4 p4, 0x4

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    .line 100
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    .line 103
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3, p4}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->animPinNumRectsSA:Landroid/util/SparseArray;

    .line 104
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    .line 108
    new-instance p3, Ljava/util/ArrayList;

    const/16 v0, 0x8

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    .line 110
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    const/4 p3, 0x5

    .line 116
    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    .line 118
    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorTextMarginLeft:I

    const/4 p4, 0x2

    .line 128
    iput p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescNotStrokeWidth:I

    .line 132
    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtMargin:I

    .line 136
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    .line 138
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 139
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    .line 140
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    const/4 p3, 0x0

    .line 141
    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipOrientationFlagRadius:I

    const-string p3, "24C01"

    .line 144
    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    .line 153
    new-instance p3, Ljava/lang/Object;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceLock:Ljava/lang/Object;

    .line 154
    new-instance p3, Ljava/lang/Object;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceDrawThreadLock:Ljava/lang/Object;

    .line 157
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    .line 173
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/ChipPinView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/ChipPinView;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isStop:Z

    return p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/ChipPinView;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isCanDraw:Z

    return p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isCanDraw:Z

    return p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/ChipPinView;)Ljava/lang/Object;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceDrawThreadLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/ChipPinView;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawThreadNotify:Z

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawThreadNotify:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/ui/ChipPinView;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isReqRefreshDraw:Z

    return p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isReqRefreshDraw:Z

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/ui/ChipPinView;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->drawInitState()V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/ui/ChipPinView;)Ljava/util/List;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/ui/ChipPinView;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->drawRefreshState()V

    return-void
.end method

.method static synthetic access$900()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/yanhua/femv2/ui/ChipPinView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private drawChipDescInfo(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;Landroid/graphics/Point;Z)V
    .locals 14

    move-object v6, p0

    move-object v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    if-nez p3, :cond_0

    return-void

    :cond_0
    const/4 v10, -0x1

    .line 324
    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 325
    iget v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextSize:F

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 326
    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinNo()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    .line 327
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    iget-object v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    move-object v0, p0

    move-object v1, v11

    move-object/from16 v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/femv2/ui/ChipPinView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v0

    .line 328
    iget-object v1, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-direct {p0, v11, v1, v8}, Lcom/yanhua/femv2/ui/ChipPinView;->getFontBound(Ljava/lang/String;Landroid/graphics/Rect;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v1

    .line 329
    iget v2, v9, Landroid/graphics/Point;->x:I

    const/4 v12, 0x0

    if-eqz p5, :cond_1

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    rsub-int/lit8 v3, v3, 0x0

    :goto_0
    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v9, Landroid/graphics/Point;->y:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    add-int/2addr v3, v0

    int-to-float v0, v3

    .line 330
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v1, v13

    sub-float/2addr v0, v1

    .line 329
    invoke-virtual {p1, v11, v2, v0, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 332
    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinState()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinLineColor(I)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    iget v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    int-to-float v0, v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 334
    iget v0, v9, Landroid/graphics/Point;->x:I

    if-eqz p5, :cond_2

    iget v1, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    goto :goto_1

    :cond_2
    iget v1, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    rsub-int/lit8 v1, v1, 0x0

    :goto_1
    sub-int/2addr v0, v1

    int-to-float v1, v0

    iget v0, v9, Landroid/graphics/Point;->y:I

    int-to-float v2, v0

    iget v0, v9, Landroid/graphics/Point;->x:I

    if-eqz p5, :cond_3

    const/4 v3, 0x0

    goto :goto_2

    .line 335
    :cond_3
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v3, v4

    :goto_2
    add-int/2addr v0, v3

    int-to-float v3, v0

    iget v0, v9, Landroid/graphics/Point;->y:I

    int-to-float v4, v0

    move-object v0, p1

    move-object/from16 v5, p2

    .line 334
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 337
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_6

    .line 338
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    iget v2, v9, Landroid/graphics/Point;->x:I

    if-eqz p5, :cond_4

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    goto :goto_3

    :cond_4
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    rsub-int/lit8 v3, v3, 0x0

    :goto_3
    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 339
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    iget v2, v9, Landroid/graphics/Point;->y:I

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->top:I

    .line 340
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    iget v2, v9, Landroid/graphics/Point;->x:I

    if-eqz p5, :cond_5

    const/4 v3, 0x0

    goto :goto_4

    :cond_5
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v3, v4

    :goto_4
    add-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->right:I

    .line 341
    iget-object v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    iget v2, v9, Landroid/graphics/Point;->y:I

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    :cond_6
    const v0, -0xbbbbbc

    .line 344
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 345
    iget v0, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipDescTextSize:F

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 346
    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinDesc()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3e8

    iget-object v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    iget-object v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    move-object v0, p0

    move-object/from16 v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/femv2/ui/ChipPinView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v0

    .line 347
    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinDesc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinDesc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v1, v12, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 348
    invoke-virtual/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinDesc()Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Landroid/graphics/Point;->x:I

    iget v3, v9, Landroid/graphics/Point;->x:I

    add-int/2addr v2, v3

    if-eqz p5, :cond_7

    .line 349
    iget-object v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v3, v4

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v3, v4

    goto :goto_5

    .line 350
    :cond_7
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v3, v4

    iget v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    add-int/2addr v3, v4

    mul-int/lit8 v3, v3, -0x1

    :goto_5
    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v9, Landroid/graphics/Point;->y:I

    iget v4, v0, Landroid/graphics/Point;->y:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 351
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v13

    sub-float/2addr v3, v4

    .line 348
    invoke-virtual {p1, v1, v2, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 352
    invoke-static/range {p3 .. p3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->access$000(Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 353
    iget v1, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescNotStrokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 354
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v9, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    if-eqz p5, :cond_8

    iget-object v2, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v2, v3

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v2, v3

    goto :goto_6

    .line 355
    :cond_8
    iget v2, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v2, v3

    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, -0x1

    :goto_6
    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, v9, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    iget-object v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 356
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    mul-float v3, v3, v13

    sub-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v3, v9, Landroid/graphics/Point;->x:I

    add-int/2addr v0, v3

    if-eqz p5, :cond_9

    .line 357
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    iget v5, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v3, v5

    goto :goto_7

    .line 358
    :cond_9
    iget v3, v6, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    iget v5, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    add-int/2addr v3, v5

    iget v5, v6, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    add-int/2addr v3, v5

    iget-object v5, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    add-int/2addr v3, v5

    mul-int/lit8 v3, v3, -0x1

    :goto_7
    sub-int/2addr v0, v3

    int-to-float v3, v0

    iget v0, v9, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    iget-object v5, v6, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 359
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    mul-float v5, v5, v13

    sub-float v4, v0, v5

    move-object v0, p1

    move-object/from16 v5, p2

    .line 354
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_a
    return-void
.end method

.method private drawInitState()V
    .locals 20

    move-object/from16 v7, p0

    const/4 v0, 0x1

    .line 680
    iput-boolean v0, v7, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawing:Z

    .line 681
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v1

    iput-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    .line 682
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    const/4 v8, 0x0

    if-eqz v1, :cond_2

    .line 684
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 685
    iget-object v9, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/ChipPinView;->getWidth()I

    move-result v1

    int-to-float v12, v1

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/ChipPinView;->getHeight()I

    move-result v1

    int-to-float v13, v1

    iget-object v14, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 687
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 688
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 690
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 691
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipOrientationFlagRadius:I

    int-to-float v4, v4

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 693
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextSize:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 694
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2, v8, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 695
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 696
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 697
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 698
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 699
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 700
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 701
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    const v2, -0x777778

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 702
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    const/4 v3, 0x5

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 703
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 704
    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v3, v1

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    iget-object v6, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/yanhua/femv2/ui/ChipPinView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    .line 705
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v4

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v4, v9

    add-float/2addr v3, v4

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v5

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRectF:Landroid/graphics/RectF;

    .line 706
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    div-float/2addr v5, v9

    add-float/2addr v4, v5

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    .line 705
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v10, 0x0

    .line 708
    :goto_0
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_0

    .line 709
    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    add-int/lit8 v11, v10, 0x1

    invoke-direct {v7, v11}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    move-result-object v4

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/graphics/Point;

    const/4 v6, 0x1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/ui/ChipPinView;->drawChipDescInfo(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;Landroid/graphics/Point;Z)V

    .line 710
    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v1, v4

    sub-int/2addr v1, v10

    invoke-direct {v7, v1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    move-result-object v4

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    .line 711
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/graphics/Point;

    const/4 v6, 0x0

    move-object/from16 v1, p0

    .line 710
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/ui/ChipPinView;->drawChipDescInfo(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;Landroid/graphics/Point;Z)V

    move v10, v11

    goto :goto_0

    .line 715
    :cond_0
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 718
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorDescTextSize:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 721
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 722
    :goto_1
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v11, v1, :cond_1

    .line 723
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getDesc()Ljava/lang/String;

    move-result-object v13

    .line 724
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v13, v8, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 726
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 727
    iget-object v14, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v15, v1

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 728
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    add-float/2addr v1, v2

    iget v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    int-to-float v2, v12

    add-float v16, v1, v2

    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorWidth:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 730
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v9

    add-float/2addr v3, v4

    iget v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    add-float v18, v3, v2

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    move/from16 v17, v1

    move-object/from16 v19, v2

    .line 727
    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 731
    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    iget-object v5, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temPoint:Landroid/graphics/Point;

    iget-object v6, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move-object v2, v13

    move v3, v10

    invoke-virtual/range {v1 .. v6}, Lcom/yanhua/femv2/ui/ChipPinView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v1

    .line 732
    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    const v3, -0xbbbbbc

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 733
    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorWidth:I

    add-int/2addr v3, v4

    iget v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorTextMarginLeft:I

    add-int/2addr v3, v4

    iget v4, v1, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v1

    add-int/2addr v4, v12

    iget v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    add-int/2addr v4, v1

    int-to-float v1, v4

    iget-object v4, v7, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v13, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 735
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    add-int/2addr v1, v2

    add-int/2addr v12, v1

    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 737
    :cond_1
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    iget-object v2, v7, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 739
    :cond_2
    iput-boolean v8, v7, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawing:Z

    .line 740
    iget-boolean v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->isReqWaiting:Z

    if-eqz v1, :cond_3

    .line 741
    iget-object v1, v7, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceLock:Ljava/lang/Object;

    monitor-enter v1

    .line 742
    :try_start_0
    iput-boolean v0, v7, Lcom/yanhua/femv2/ui/ChipPinView;->isNotify:Z

    .line 743
    iget-object v0, v7, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 744
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    :goto_2
    return-void
.end method

.method private drawRefreshState()V
    .locals 8

    const/4 v0, 0x1

    .line 748
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawing:Z

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v2, -0x1

    if-lez v2, :cond_4

    const/4 v2, 0x0

    .line 752
    :goto_1
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_3

    .line 753
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    iget-object v6, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    invoke-interface {v5, v6}, Landroid/view/SurfaceHolder;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v5

    iput-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    .line 754
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    iget-object v6, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshRectMax:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-ne v5, v6, :cond_1

    .line 755
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    if-eqz v3, :cond_0

    const/16 v6, 0x11

    invoke-direct {p0, v6}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinLineColor(I)I

    move-result v6

    goto :goto_2

    :cond_0
    const/4 v6, -0x1

    :goto_2
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 756
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    iget-object v6, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    iget-object v7, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 758
    :cond_1
    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->canvas:Landroid/graphics/Canvas;

    if-eqz v5, :cond_2

    .line 759
    iget-object v6, p0, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v6, v5}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    xor-int/lit8 v3, v3, 0x1

    move v2, v4

    goto :goto_0

    .line 764
    :cond_4
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isDrawing:Z

    .line 765
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isReqWaiting:Z

    if-eqz v1, :cond_5

    .line 766
    iget-object v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceLock:Ljava/lang/Object;

    monitor-enter v1

    .line 767
    :try_start_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isNotify:Z

    .line 768
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->surfaceLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 769
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_5
    :goto_3
    return-void
.end method

.method private getChipInnerTS(Landroid/content/Context;)F
    .locals 2

    .line 412
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    const/high16 v1, 0x41a00000    # 20.0f

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    const/high16 p1, 0x42080000    # 34.0f

    return p1

    :cond_1
    const/high16 p1, 0x41d00000    # 26.0f

    return p1

    :cond_2
    return v1

    :cond_3
    const/high16 p1, 0x41800000    # 16.0f

    return p1
.end method

.method private getFontBound(Ljava/lang/String;Landroid/graphics/Rect;Landroid/graphics/Paint;)Landroid/graphics/Rect;
    .locals 2

    .line 364
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p3, p1, v1, v0, p2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-object p2
.end method

.method private getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;
    .locals 3

    .line 475
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    .line 476
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinNo()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPinDescInfo(Ljava/lang/String;)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;
    .locals 0

    .line 472
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    move-result-object p1

    return-object p1
.end method

.method private getPinDescTS(Landroid/content/Context;)F
    .locals 2

    .line 426
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    const/high16 v1, 0x41a00000    # 20.0f

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    const/high16 p1, 0x42080000    # 34.0f

    return p1

    :cond_1
    const/high16 p1, 0x41d00000    # 26.0f

    return p1

    :cond_2
    return v1

    :cond_3
    const/high16 p1, 0x41800000    # 16.0f

    return p1
.end method

.method private getPinLineColor(I)I
    .locals 4

    .line 494
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 496
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    .line 497
    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getState()I

    move-result v3

    if-ne v3, p1, :cond_1

    .line 498
    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getColor()I

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method private getPinLineColorDescTS(Landroid/content/Context;)F
    .locals 2

    .line 384
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    const/high16 v1, 0x41880000    # 17.0f

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    const/high16 p1, 0x41b80000    # 23.0f

    return p1

    :cond_1
    const/high16 p1, 0x41a00000    # 20.0f

    return p1

    :cond_2
    return v1

    :cond_3
    const/high16 p1, 0x41600000    # 14.0f

    return p1
.end method

.method private getPinLineHeight(Landroid/content/Context;)I
    .locals 3

    .line 370
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    const/4 v1, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    const/4 v2, 0x5

    if-eq p1, v0, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return v2

    :cond_0
    const/16 p1, 0xc

    return p1

    :cond_1
    const/16 p1, 0x8

    return p1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method private getPinStmtDesSpace(Landroid/content/Context;)F
    .locals 2

    .line 398
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    const/high16 v1, 0x41000000    # 8.0f

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    return p1

    :cond_1
    const/high16 p1, 0x41b00000    # 22.0f

    return p1

    :cond_2
    return v1

    :cond_3
    const/high16 p1, 0x40a00000    # 5.0f

    return p1
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    .line 178
    iget-object p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {p2, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 180
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    const/4 v0, -0x2

    invoke-interface {p2, v0}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 182
    iget-object p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 183
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->initPinLineColorStmtItems()V

    .line 184
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->initPinDescItems()V

    .line 186
    iget p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextMargin:I

    .line 187
    iget p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorTextMarginLeft:I

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorTextMarginLeft:I

    .line 188
    iget p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtMargin:I

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtMargin:I

    .line 189
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getChipInnerTS(Landroid/content/Context;)F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p2, v0

    float-to-int p2, p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextSize:F

    .line 190
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescTS(Landroid/content/Context;)F

    move-result p2

    add-float/2addr p2, v0

    float-to-int p2, p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipDescTextSize:F

    .line 191
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinLineColorDescTS(Landroid/content/Context;)F

    move-result p2

    add-float/2addr p2, v0

    float-to-int p2, p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorDescTextSize:I

    .line 192
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinStmtDesSpace(Landroid/content/Context;)F

    move-result p2

    add-float/2addr p2, v0

    float-to-int p2, p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    .line 193
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinLineHeight(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    .line 194
    iget p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescNotStrokeWidth:I

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescNotStrokeWidth:I

    return-void
.end method

.method private initPinDescItems()V
    .locals 9

    .line 448
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/16 v2, 0x11

    const/4 v3, 0x1

    const-string v4, "S"

    invoke-direct {v1, v3, v2, v4, v3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 449
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "Q"

    invoke-direct {v1, v4, v5, v6, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 450
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v6, 0x3

    const/16 v7, 0x10

    const-string v8, "W"

    invoke-direct {v1, v6, v7, v8, v3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v6, 0x4

    const-string v7, "GND"

    invoke-direct {v1, v6, v3, v7, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 452
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/16 v6, 0x8

    const-string v7, "Vcc"

    invoke-direct {v1, v6, v5, v7, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v6, 0x7

    const-string v7, "HOLD"

    invoke-direct {v1, v6, v5, v7, v3}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v6, 0x6

    const-string v7, "C"

    invoke-direct {v1, v6, v3, v7, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 455
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v3, 0x5

    const-string v6, "D"

    invoke-direct {v1, v3, v2, v6, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 460
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->postInvalidateOnAnimation()V

    .line 461
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->postInvalidate()V

    .line 462
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    div-int/2addr v0, v4

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v1, v4

    add-int/2addr v0, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 464
    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 467
    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_2

    .line 468
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinState()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 469
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->animPinNumRectsSA:Landroid/util/SparseArray;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinNo()I

    move-result v1

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private initPinLineColorStmtItems()V
    .locals 5

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/4 v2, 0x1

    const v3, -0x777778

    const-string v4, "\u7a7a\u811a(\u53ef\u4e0d\u7406\u4f1a)"

    invoke-direct {v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 442
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/4 v2, 0x0

    const v3, -0xff0100

    const-string v4, "\u53ef\u9760\u710a\u63a5"

    invoke-direct {v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/16 v2, 0x10

    const/16 v3, -0x100

    const-string v4, "\u8b66\u544a"

    invoke-direct {v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 444
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/16 v2, 0x11

    const/high16 v3, -0x10000

    const-string v4, "\u63a5\u89e6\u4e0d\u826f"

    invoke-direct {v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private startDrawingThread()V
    .locals 2

    .line 633
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/ChipPinView$1;-><init>(Lcom/yanhua/femv2/ui/ChipPinView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public getChipName()Ljava/lang/String;
    .locals 1

    .line 786
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    return-object v0
.end method

.method public getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;
    .locals 2

    .line 484
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p5, p1, v1, v0, p3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 485
    iget p1, p3, Landroid/graphics/Rect;->top:I

    rsub-int/lit8 p1, p1, 0x0

    iput p1, p4, Landroid/graphics/Point;->y:I

    .line 486
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-le p2, p1, :cond_0

    iget p1, p3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, p1

    :cond_0
    iput v1, p4, Landroid/graphics/Point;->x:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 488
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p4
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 200
    invoke-super/range {p0 .. p5}, Landroid/view/SurfaceView;->onLayout(ZIIII)V

    return-void
.end method

.method public reDrawView()V
    .locals 0

    .line 603
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->drawInitState()V

    return-void
.end method

.method public setChipName(Ljava/lang/String;)V
    .locals 0

    .line 790
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipName:Ljava/lang/String;

    return-void
.end method

.method public setPinDescInfo(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 781
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 782
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setPinLineColorDesc(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 775
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 776
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 6

    .line 518
    sget-object p1, Lcom/yanhua/femv2/ui/ChipPinView;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "surfaceChanged, width:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", height:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    div-int/lit8 p2, p3, 0x3

    mul-int/lit8 p2, p2, 0x2

    div-int/lit8 v0, p2, 0x4

    iput v0, p1, Landroid/graphics/Rect;->left:I

    mul-int/lit8 v0, v0, 0x3

    .line 523
    iput v0, p1, Landroid/graphics/Rect;->right:I

    int-to-double v0, p4

    const-wide v2, 0x3fb999999999999aL    # 0.1

    mul-double v2, v2, v0

    double-to-int v2, v2

    .line 524
    iput v2, p1, Landroid/graphics/Rect;->top:I

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 525
    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 527
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    iput p2, v0, Landroid/graphics/Rect;->left:I

    .line 528
    iput p3, v0, Landroid/graphics/Rect;->right:I

    .line 530
    iget p1, p1, Landroid/graphics/Rect;->right:I

    iget-object p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, p2

    .line 531
    iget-object p2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p3

    .line 533
    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    const/4 v0, 0x1

    if-ge p3, v0, :cond_0

    .line 534
    div-int/lit8 p3, p1, 0x8

    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    .line 535
    :cond_0
    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorWidth:I

    if-ge p3, v0, :cond_1

    const-wide/high16 v1, 0x3ff8000000000000L    # 1.5

    .line 536
    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    int-to-double v3, p3

    mul-double v3, v3, v1

    double-to-int p3, v3

    iput p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorWidth:I

    .line 537
    :cond_1
    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipOrientationFlagRadius:I

    if-ge p3, v0, :cond_2

    .line 538
    div-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipOrientationFlagRadius:I

    .line 539
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr p3, v1

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 540
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    sub-int/2addr p3, v1

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 542
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipDescTextSize:F

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 543
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    const-string v2, "8"

    invoke-virtual {p1, v2, v1, v0, p3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 544
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    .line 546
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    if-eqz p1, :cond_4

    .line 547
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr p1, v0

    iget p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinStmtDesSpace:I

    mul-int p1, p1, p3

    .line 548
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorDescTextSize:I

    int-to-float v2, v2

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    move p3, p1

    const/4 p1, 0x0

    .line 549
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_3

    .line 550
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    invoke-virtual {v3}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getDesc()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinColorStmtItems:Ljava/util/List;

    .line 551
    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    invoke-virtual {v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->getDesc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    .line 550
    invoke-virtual {v2, v3, v1, v4, v5}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 552
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int/2addr p3, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 554
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineColorStmtRect:Landroid/graphics/Rect;

    sub-int/2addr p4, p3

    int-to-double v2, p4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int p4, v2

    iput p4, p1, Landroid/graphics/Rect;->top:I

    .line 555
    iget p4, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr p4, p3

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    .line 558
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinDescItems:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    rem-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    .line 560
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->clear()V

    :goto_1
    if-ge v1, p1, :cond_7

    .line 562
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Point;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->left:I

    iput p4, p3, Landroid/graphics/Point;->x:I

    .line 563
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Point;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->top:I

    int-to-float p4, p4

    int-to-float v2, p2

    const/high16 v3, 0x40000000    # 2.0f

    int-to-float v4, p1

    mul-float v4, v4, v3

    div-float/2addr v2, v4

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v3, v0

    int-to-float v3, v3

    mul-float v2, v2, v3

    add-float/2addr p4, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p4, v2

    float-to-int p4, p4

    iput p4, p3, Landroid/graphics/Point;->y:I

    .line 565
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Point;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipRect:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    sub-int/2addr p4, v2

    iput p4, p3, Landroid/graphics/Point;->x:I

    .line 566
    iget-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Point;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/graphics/Point;

    iget p4, p4, Landroid/graphics/Point;->y:I

    iput p4, p3, Landroid/graphics/Point;->y:I

    add-int/lit8 p3, v1, 0x1

    .line 569
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    move-result-object p4

    const/16 v2, 0x11

    if-eqz p4, :cond_5

    .line 570
    invoke-virtual {p4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinState()I

    move-result p4

    if-ne p4, v2, :cond_5

    .line 571
    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->animPinNumRectsSA:Landroid/util/SparseArray;

    invoke-virtual {p4, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/graphics/Rect;

    if-eqz p4, :cond_5

    .line 573
    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget v4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    sub-int/2addr v3, v4

    iput v3, p4, Landroid/graphics/Rect;->left:I

    .line 574
    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    iget v4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    sub-int/2addr v3, v0

    iput v3, p4, Landroid/graphics/Rect;->top:I

    .line 575
    iget v3, p4, Landroid/graphics/Rect;->left:I

    iget v4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v3, v4

    iput v3, p4, Landroid/graphics/Rect;->right:I

    .line 576
    iget v3, p4, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    add-int/2addr v3, v4

    add-int/2addr v3, v0

    iput v3, p4, Landroid/graphics/Rect;->bottom:I

    .line 577
    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v3, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 580
    :cond_5
    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr p4, v3

    sub-int/2addr p4, v1

    invoke-direct {p0, p4}, Lcom/yanhua/femv2/ui/ChipPinView;->getPinDescInfo(I)Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    move-result-object p4

    if-eqz p4, :cond_6

    .line 581
    invoke-virtual {p4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->getPinState()I

    move-result p4

    if-ne p4, v2, :cond_6

    .line 582
    iget-object p4, p0, Lcom/yanhua/femv2/ui/ChipPinView;->animPinNumRectsSA:Landroid/util/SparseArray;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->leftPinNumPoints:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v2, v1

    invoke-virtual {p4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/graphics/Rect;

    if-eqz p4, :cond_6

    .line 584
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    iget v3, p0, Lcom/yanhua/femv2/ui/ChipPinView;->chipInnerTextWidth:I

    add-int/2addr v2, v3

    iput v2, p4, Landroid/graphics/Rect;->left:I

    .line 585
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->rightPinNumPoints:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    sub-int/2addr v1, v0

    iput v1, p4, Landroid/graphics/Rect;->top:I

    .line 586
    iget v1, p4, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineWidth:I

    add-int/2addr v1, v2

    iput v1, p4, Landroid/graphics/Rect;->right:I

    .line 587
    iget v1, p4, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcom/yanhua/femv2/ui/ChipPinView;->pinLineStrokeWidth:I

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    iput v1, p4, Landroid/graphics/Rect;->bottom:I

    .line 588
    iget-object v1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->refreshPinLinePoints:Ljava/util/List;

    invoke-interface {v1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    move v1, p3

    goto/16 :goto_1

    .line 593
    :cond_7
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ChipPinView;->reDrawView()V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 512
    sget-object p1, Lcom/yanhua/femv2/ui/ChipPinView;->TAG:Ljava/lang/String;

    const-string v0, "surfaceCreated"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    const/4 p1, 0x1

    .line 598
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ChipPinView;->isStop:Z

    .line 599
    sget-object p1, Lcom/yanhua/femv2/ui/ChipPinView;->TAG:Ljava/lang/String;

    const-string v0, "surfaceDestroyed"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
