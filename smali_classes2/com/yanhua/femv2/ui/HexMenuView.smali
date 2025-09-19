.class public Lcom/yanhua/femv2/ui/HexMenuView;
.super Landroid/view/View;
.source "HexMenuView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;
    }
.end annotation


# static fields
.field private static final INVALIDATE_POINT_VALUE:I = -0x1

.field private static final MAX_COUNT_TIP_TEXT:Ljava/lang/String; = "99+"

.field private static final MIN_TAP_TIME:I = 0x7d0

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private bottomDivideLineColor:I

.field callback:Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

.field private downPoint:Landroid/graphics/Point;

.field private editTextColorNormal:I

.field private firstRowMenus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/MenuDrawItem;",
            ">;"
        }
    .end annotation
.end field

.field private friendListBmp:Landroid/graphics/Bitmap;

.field private friendListDesRect:Landroid/graphics/Rect;

.field private friendListItemRect:Landroid/graphics/Rect;

.field private friendListSrcRect:Landroid/graphics/Rect;

.field private friendTipBgColor:I

.field private friendTipCenterPoint:Landroid/graphics/Point;

.field private friendTipRadius:I

.field private friendTipRect:Landroid/graphics/Rect;

.field private friendTipTextColor:I

.field private friendTipTextPosition:Landroid/graphics/Point;

.field private friendTipTextSize:F

.field private isCalculateTipTextArgs:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private lastTapTimeMs:J

.field private menuTextHeight:I

.field private paddingBetweenMenus:I

.field private paddingBottom:I

.field private paddingLeft:I

.field private paddingRight:I

.field private paddingTop:I

.field private paint:Landroid/graphics/Paint;

.field private secondRowMenus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/MenuDrawItem;",
            ">;"
        }
    .end annotation
.end field

.field private subMenuTextColorNormal:I

.field private temPoint:Landroid/graphics/Point;

.field private temRect:Landroid/graphics/Rect;

.field private textColorInvalidate:I

.field private textColorNormal:I

.field private textColorPress:I

.field private textSize:F

.field private tipText:Ljava/lang/String;

.field private upPoint:Landroid/graphics/Point;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/HexMenuView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/HexMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 129
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/HexMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/yanhua/femv2/ui/HexMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 3

    .line 137
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 48
    new-instance p2, Ljava/util/ArrayList;

    const/16 p3, 0xa

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    .line 50
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    const/high16 p2, -0x1000000

    .line 65
    iput p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorNormal:I

    const/high16 p2, -0x10000

    .line 66
    iput p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorPress:I

    const p4, -0x777778

    .line 67
    iput p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorInvalidate:I

    const/16 p4, 0xf5

    const/16 v0, 0x7e

    const/16 v1, 0x38

    .line 69
    invoke-static {v1, v0, p4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->editTextColorNormal:I

    .line 71
    invoke-static {v1, v0, p4}, Landroid/graphics/Color;->rgb(III)I

    move-result p4

    iput p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->subMenuTextColorNormal:I

    .line 74
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    .line 76
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListSrcRect:Landroid/graphics/Rect;

    .line 78
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    .line 84
    iput p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipBgColor:I

    const/4 p4, -0x1

    .line 86
    iput p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextColor:I

    .line 88
    invoke-static {p3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    .line 90
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    .line 92
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextPosition:Landroid/graphics/Point;

    .line 94
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    iput-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipCenterPoint:Landroid/graphics/Point;

    .line 99
    iput p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->bottomDivideLineColor:I

    .line 102
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    .line 104
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    .line 105
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temPoint:Landroid/graphics/Point;

    .line 108
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    .line 109
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    .line 122
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->isCalculateTipTextArgs:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 138
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/HexMenuView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->isCalculateTipTextArgs:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/HexMenuView;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    return p0
.end method

.method static synthetic access$204(Lcom/yanhua/femv2/ui/HexMenuView;)F
    .locals 2

    .line 33
    iget v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    return v0
.end method

.method static synthetic access$208(Lcom/yanhua/femv2/ui/HexMenuView;)F
    .locals 2

    .line 33
    iget v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v1, v0

    iput v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    return v0
.end method

.method static synthetic access$210(Lcom/yanhua/femv2/ui/HexMenuView;)F
    .locals 2

    .line 33
    iget v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v0, v1

    iput v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    return v0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Point;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextPosition:Landroid/graphics/Point;

    return-object p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/ui/HexMenuView;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextPosition:Landroid/graphics/Point;

    return-object p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/ui/HexMenuView;Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;
    .locals 0

    .line 33
    invoke-direct/range {p0 .. p5}, Lcom/yanhua/femv2/ui/HexMenuView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method

.method private calculateAllFirstRowMenuTextWidth()I
    .locals 7

    .line 631
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textSize:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 632
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 633
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v3

    .line 634
    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, v0, v5, v6}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 635
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method private calculateTextHeight()I
    .locals 5

    .line 618
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 619
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textSize:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 621
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    .line 622
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "\u3010\u3011"

    .line 626
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v1, v2, v4, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 627
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method private cancelPressState()V
    .locals 5

    .line 542
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 543
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v4

    if-eq v3, v4, :cond_0

    .line 544
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    goto :goto_0

    .line 546
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 547
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v4

    if-eq v3, v4, :cond_2

    .line 548
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    goto :goto_1

    :cond_3
    return-void
.end method

.method private getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;
    .locals 2

    .line 642
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p5, p1, v1, v0, p3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 643
    iget p1, p3, Landroid/graphics/Rect;->top:I

    rsub-int/lit8 p1, p1, 0x0

    iput p1, p4, Landroid/graphics/Point;->y:I

    .line 644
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

    .line 646
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p4
.end method

.method private getPressItemWithPoint(Landroid/graphics/Point;)Lcom/yanhua/femv2/model/hex/MenuDrawItem;
    .locals 3

    .line 595
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 596
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 599
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 600
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private getTextRect(Landroid/graphics/Rect;Ljava/lang/String;)Landroid/graphics/Rect;
    .locals 3

    .line 613
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2, v1, p1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-object p1
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 481
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->initItems(Landroid/content/Context;)V

    .line 482
    instance-of v0, p1, Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

    if-eqz v0, :cond_0

    .line 483
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->callback:Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

    .line 485
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0700b2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textSize:F

    .line 487
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e001d

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    .line 489
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->calculateTextHeight()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->menuTextHeight:I

    .line 491
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0700b1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    .line 492
    iget v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->menuTextHeight:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBottom:I

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    .line 494
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private initItems(Landroid/content/Context;)V
    .locals 6

    .line 498
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100130

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f10020a

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x1

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f1003b9

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x2

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 504
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f1003e3

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x3

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f1003e4

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x4

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f10015b

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x5

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 510
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100082

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x6

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100438

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v5, 0x7

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f10029c

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x8

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100285

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x101

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 519
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f1000ba

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x102

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 521
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100181

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x103

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 523
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100084

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x104

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f10007f

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x105

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f100080

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/16 v5, 0x106

    invoke-direct {v1, v5, v2, v4, v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    const v2, 0x7f1000bf

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/16 v3, 0x107

    invoke-direct {v1, v3, p1, v4, v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;-><init>(ILjava/lang/String;ILandroid/graphics/Rect;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private invalidatePoint(Landroid/graphics/Point;)V
    .locals 1

    const/4 v0, -0x1

    .line 610
    iput v0, p1, Landroid/graphics/Point;->y:I

    iput v0, p1, Landroid/graphics/Point;->x:I

    return-void
.end method

.method private isMenuTap(Landroid/graphics/Point;Landroid/graphics/Point;)Z
    .locals 5

    .line 553
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->isPointValidate(Landroid/graphics/Point;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/ui/HexMenuView;->isPointValidate(Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 554
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 555
    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v2, p2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v3

    .line 561
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 562
    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2, p2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->isPointInRect(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v3

    .line 568
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->isTapFriendItem(Landroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/ui/HexMenuView;->isTapFriendItem(Landroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private isPointValidate(Landroid/graphics/Point;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 607
    iget v0, p1, Landroid/graphics/Point;->x:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget p1, p1, Landroid/graphics/Point;->y:I

    if-le p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isTapFriendItem(Landroid/graphics/Point;)Z
    .locals 2

    .line 574
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-lt v0, v1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-gt v0, v1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-lt v0, v1, :cond_0

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private resetTipTextDrawArgs()V
    .locals 2

    .line 428
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/ui/HexMenuView$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/HexMenuView$1;-><init>(Lcom/yanhua/femv2/ui/HexMenuView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setItemRect(Lcom/yanhua/femv2/model/hex/MenuDrawItem;II)V
    .locals 1

    .line 534
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemRect()Landroid/graphics/Rect;

    move-result-object v0

    .line 535
    iput p2, v0, Landroid/graphics/Rect;->left:I

    .line 536
    iput p3, v0, Landroid/graphics/Rect;->top:I

    .line 537
    iget p2, v0, Landroid/graphics/Rect;->left:I

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->getTextRect(Landroid/graphics/Rect;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    add-int/2addr p2, p1

    iget p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingLeft:I

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p2, p1

    iput p2, v0, Landroid/graphics/Rect;->right:I

    .line 538
    iget p1, v0, Landroid/graphics/Rect;->top:I

    iget p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->menuTextHeight:I

    add-int/2addr p1, p2

    iget p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method


# virtual methods
.method public getItemTitle(I)Ljava/lang/String;
    .locals 3

    .line 392
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuItem;

    .line 393
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 394
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemTitle()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 397
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuItem;

    .line 398
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemId()I

    move-result v2

    if-ne v2, p1, :cond_2

    .line 399
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemTitle()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTipText()Ljava/lang/String;
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 208
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorNormal:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 211
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->getWidth()I

    move-result v0

    .line 213
    iget v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingLeft:I

    .line 214
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textSize:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v8, 0x0

    move v9, v1

    const/4 v1, 0x0

    .line 216
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ge v1, v2, :cond_3

    .line 221
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v3

    if-ne v10, v3, :cond_0

    .line 222
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorInvalidate:I

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v3

    if-ne v11, v3, :cond_1

    .line 223
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorPress:I

    goto :goto_1

    :cond_1
    const/4 v3, 0x5

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemId()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 224
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->editTextColorNormal:I

    goto :goto_1

    :cond_2
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorNormal:I

    .line 221
    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temPoint:Landroid/graphics/Point;

    iget-object v7, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    move-object v2, p0

    move v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/yanhua/femv2/ui/HexMenuView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v2

    .line 240
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/yanhua/femv2/ui/HexMenuView;->getTextRect(Landroid/graphics/Rect;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    .line 241
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v3

    iget v4, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v4, v9

    int-to-float v4, v4

    iget v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v5, v2

    int-to-float v2, v5

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 242
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBetweenMenus:I

    add-int/2addr v2, v3

    add-int/2addr v9, v2

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 248
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListSrcRect:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 250
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 252
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipBgColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipCenterPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipCenterPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRadius:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 255
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextSize:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 256
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextPosition:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipTextPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 265
    :cond_4
    iget v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingLeft:I

    .line 266
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textSize:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 267
    :goto_2
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v8, v2, :cond_7

    .line 272
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v3

    if-ne v10, v3, :cond_5

    .line 273
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorInvalidate:I

    goto :goto_3

    :cond_5
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v3

    if-ne v11, v3, :cond_6

    .line 274
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorPress:I

    goto :goto_3

    :cond_6
    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->textColorNormal:I

    .line 272
    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temPoint:Landroid/graphics/Point;

    iget-object v7, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    move-object v2, p0

    move v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/yanhua/femv2/ui/HexMenuView;->getDrawTextBasePosition(Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v2

    .line 282
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/yanhua/femv2/ui/HexMenuView;->getTextRect(Landroid/graphics/Rect;Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    .line 283
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemTitle()Ljava/lang/String;

    move-result-object v3

    iget v4, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v4, v1

    int-to-float v4, v4

    iget v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    mul-int/lit8 v5, v5, 0x3

    iget v2, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v5, v2

    iget v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->menuTextHeight:I

    add-int/2addr v5, v2

    int-to-float v2, v5

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 284
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->temRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBetweenMenus:I

    add-int/2addr v2, v3

    add-int/2addr v1, v2

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_2

    :cond_7
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 144
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    sub-int/2addr p4, p2

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 149
    iget p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->menuTextHeight:I

    iget p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    add-int p5, p2, p3

    add-int/2addr p2, p3

    .line 151
    invoke-static {p1, p5, p2}, Lcom/yanhua/femv2/utils/BitmapUtils;->zoomImg(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    .line 154
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->calculateAllFirstRowMenuTextWidth()I

    move-result p1

    sub-int p1, p4, p1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    sub-int/2addr p1, p2

    .line 155
    sget-object p2, Lcom/yanhua/femv2/ui/HexMenuView;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "width:"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", TextWidth:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->calculateAllFirstRowMenuTextWidth()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", Bmp.getWidth:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    .line 156
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", freeWidth:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 155
    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    int-to-double p4, p1

    mul-double p4, p4, p2

    .line 157
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    int-to-double p1, p1

    div-double/2addr p4, p1

    const-wide/high16 p1, 0x3fe0000000000000L    # 0.5

    add-double/2addr p4, p1

    double-to-int p1, p4

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBetweenMenus:I

    .line 158
    iget p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBetweenMenus:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingRight:I

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingLeft:I

    .line 163
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 164
    invoke-direct {p0, p4, p3, p2}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemRect(Lcom/yanhua/femv2/model/hex/MenuDrawItem;II)V

    .line 165
    invoke-virtual {p4}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p4

    add-int/2addr p3, p4

    goto :goto_0

    .line 169
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 170
    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 171
    iget p3, p1, Landroid/graphics/Rect;->left:I

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    add-int/2addr p3, p4

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingBetweenMenus:I

    add-int/2addr p3, p4

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    div-int/lit8 p4, p4, 0x2

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->top:I

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    add-int/2addr p3, p4

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    .line 175
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingLeft:I

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 176
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingTop:I

    div-int/lit8 p3, p3, 0x2

    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 177
    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListItemRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->right:I

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->paddingRight:I

    sub-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 178
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->top:I

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    .line 180
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListSrcRect:Landroid/graphics/Rect;

    iput p2, p1, Landroid/graphics/Rect;->top:I

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 181
    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 182
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListSrcRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRadius:I

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->right:I

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRadius:I

    mul-int/lit8 p4, p4, 0x2

    sub-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 187
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->left:I

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRadius:I

    mul-int/lit8 p4, p4, 0x2

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 188
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendListDesRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 189
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/Rect;->top:I

    iget p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRadius:I

    mul-int/lit8 p4, p4, 0x2

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipCenterPoint:Landroid/graphics/Point;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p4

    div-int/lit8 p4, p4, 0x2

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Point;->x:I

    .line 192
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipCenterPoint:Landroid/graphics/Point;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexMenuView;->friendTipRect:Landroid/graphics/Rect;

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    div-int/lit8 p4, p4, 0x2

    add-int/2addr p3, p4

    iput p3, p1, Landroid/graphics/Point;->y:I

    .line 195
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemRect()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 197
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    .line 200
    :goto_1
    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 201
    invoke-direct {p0, p4, p2, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->setItemRect(Lcom/yanhua/femv2/model/hex/MenuDrawItem;II)V

    .line 202
    invoke-virtual {p4}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p4

    add-int/2addr p2, p4

    goto :goto_2

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 298
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/yanhua/femv2/ui/HexMenuView;->lastTapTimeMs:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 299
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 300
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_1

    .line 348
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    iput v3, v0, Landroid/graphics/Point;->x:I

    .line 320
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Point;->y:I

    .line 321
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->getPressItemWithPoint(Landroid/graphics/Point;)Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    move-result-object p1

    const/4 v0, -0x1

    if-nez p1, :cond_2

    .line 324
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->isTapFriendItem(Landroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->isTapFriendItem(Landroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/16 p1, 0x100

    goto :goto_0

    .line 327
    :cond_2
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v3

    if-ne v1, v3, :cond_3

    return v2

    :cond_3
    const/4 v1, 0x0

    .line 329
    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    .line 330
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    invoke-direct {p0, v1, v3}, Lcom/yanhua/femv2/ui/HexMenuView;->isMenuTap(Landroid/graphics/Point;Landroid/graphics/Point;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 331
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemId()I

    move-result p1

    goto :goto_0

    :cond_4
    const/4 p1, -0x1

    :goto_0
    if-le p1, v0, :cond_6

    .line 334
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->performClick()Z

    .line 335
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->callback:Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

    if-eqz v0, :cond_5

    .line 336
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;->onMenuItemTap(I)V

    .line 338
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->lastTapTimeMs:J

    goto :goto_1

    .line 340
    :cond_6
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->cancelPressState()V

    .line 343
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidatePoint(Landroid/graphics/Point;)V

    .line 344
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->upPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidatePoint(Landroid/graphics/Point;)V

    .line 345
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    return v2

    .line 302
    :cond_7
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    iput v3, v0, Landroid/graphics/Point;->x:I

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Point;->y:I

    .line 305
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->downPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/HexMenuView;->getPressItemWithPoint(Landroid/graphics/Point;)Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    move-result-object p1

    if-nez p1, :cond_8

    return v2

    .line 312
    :cond_8
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemState()I

    move-result v0

    if-ne v1, v0, :cond_9

    return v2

    .line 314
    :cond_9
    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    .line 316
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    return v2
.end method

.method public performClick()Z
    .locals 1

    .line 293
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public setCallback(Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;)V
    .locals 0

    .line 354
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->callback:Lcom/yanhua/femv2/ui/HexMenuView$IMenuItemTap;

    return-void
.end method

.method public setItemState(II)V
    .locals 3

    .line 358
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 359
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 360
    invoke-virtual {v1, p2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    .line 361
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    return-void

    .line 365
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuDrawItem;

    .line 366
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->getItemId()I

    move-result v2

    if-ne v2, p1, :cond_2

    .line 367
    invoke-virtual {v1, p2}, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->setItemState(I)V

    .line 368
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setItemTitle(Ljava/lang/String;I)V
    .locals 3

    .line 375
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->firstRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuItem;

    .line 376
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemId()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 377
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/model/hex/MenuItem;->setItemTitle(Ljava/lang/String;)V

    .line 378
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    return-void

    .line 382
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->secondRowMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/MenuItem;

    .line 383
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/hex/MenuItem;->getItemId()I

    move-result v2

    if-ne v2, p2, :cond_2

    .line 384
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/model/hex/MenuItem;->setItemTitle(Ljava/lang/String;)V

    .line 385
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setTipText(Ljava/lang/String;)V
    .locals 2

    .line 411
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->isCalculateTipTextArgs:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0xc8

    .line 413
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 415
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 418
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView;->isCalculateTipTextArgs:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 419
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView;->tipText:Ljava/lang/String;

    .line 422
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HexMenuView;->resetTipTextDrawArgs()V

    return-void
.end method
