.class Lcom/yanhua/femv2/ui/HexMenuView$1;
.super Ljava/lang/Object;
.source "HexMenuView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/HexMenuView;->resetTipTextDrawArgs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/HexMenuView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/HexMenuView;)V
    .locals 0

    .line 428
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 431
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 432
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->access$100(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 436
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_1

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    const-string v3, "99+"

    invoke-static {v0, v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$002(Lcom/yanhua/femv2/ui/HexMenuView;Ljava/lang/String;)Ljava/lang/String;

    .line 440
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$200(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 441
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 442
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v5}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 443
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    :goto_0
    invoke-static {v3}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v3

    .line 444
    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v4, v3

    .line 445
    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v5}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    sub-int/2addr v5, v3

    .line 446
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-le v3, v4, :cond_4

    .line 447
    :goto_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-le v3, v4, :cond_3

    .line 448
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$210(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 449
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v7}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v3, v6, v1, v7, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_1

    .line 451
    :cond_3
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$204(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_3

    .line 453
    :cond_4
    :goto_2
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-ge v3, v4, :cond_5

    .line 454
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$208(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 455
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v7}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v3, v6, v1, v7, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_2

    .line 457
    :cond_5
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$210(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 461
    :goto_3
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v3, v4, v1, v6, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 462
    :goto_4
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-le v3, v5, :cond_6

    .line 463
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$210(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 464
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v3, v4, v1, v6, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_4

    .line 466
    :cond_6
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$200(Lcom/yanhua/femv2/ui/HexMenuView;)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 468
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$000(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/lang/String;

    move-result-object v5

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    .line 469
    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$500(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Point;

    move-result-object v8

    iget-object v4, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$300(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Paint;

    move-result-object v9

    move-object v4, v3

    move-object v7, v0

    .line 468
    invoke-static/range {v4 .. v9}, Lcom/yanhua/femv2/ui/HexMenuView;->access$600(Lcom/yanhua/femv2/ui/HexMenuView;Ljava/lang/String;ILandroid/graphics/Rect;Landroid/graphics/Point;Landroid/graphics/Paint;)Landroid/graphics/Point;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/yanhua/femv2/ui/HexMenuView;->access$502(Lcom/yanhua/femv2/ui/HexMenuView;Landroid/graphics/Point;)Landroid/graphics/Point;

    .line 470
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$500(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Point;

    move-result-object v3

    iget v4, v3, Landroid/graphics/Point;->x:I

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v5}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->left:I

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    sub-int/2addr v6, v7

    div-int/2addr v6, v2

    add-int/2addr v5, v6

    add-int/2addr v4, v5

    iput v4, v3, Landroid/graphics/Point;->x:I

    .line 471
    iget-object v3, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v3}, Lcom/yanhua/femv2/ui/HexMenuView;->access$500(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Point;

    move-result-object v3

    iget v4, v3, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v5}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget-object v6, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v6}, Lcom/yanhua/femv2/ui/HexMenuView;->access$400(Lcom/yanhua/femv2/ui/HexMenuView;)Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v6, v0

    div-int/2addr v6, v2

    add-int/2addr v5, v6

    add-int/2addr v4, v5

    iput v4, v3, Landroid/graphics/Point;->y:I

    .line 473
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->postInvalidate()V

    .line 475
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HexMenuView$1;->this$0:Lcom/yanhua/femv2/ui/HexMenuView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->access$100(Lcom/yanhua/femv2/ui/HexMenuView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
