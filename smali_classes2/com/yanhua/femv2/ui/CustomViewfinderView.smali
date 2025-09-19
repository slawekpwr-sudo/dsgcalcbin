.class public Lcom/yanhua/femv2/ui/CustomViewfinderView;
.super Lcom/journeyapps/barcodescanner/ViewfinderView;
.source "CustomViewfinderView.java"


# instance fields
.field private borderLineLen:I

.field private borderLineWidth:I

.field private lineOffset:I

.field private scanLineBlueBmp:Landroid/graphics/Bitmap;

.field private scanLineHeight:I

.field private scanLineMoveSpeed:I

.field private scanLineRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/journeyapps/barcodescanner/ViewfinderView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x5

    .line 20
    iput p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    const/16 p1, 0x1e

    .line 21
    iput p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    const/16 p1, 0x14

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->scanLineHeight:I

    const/16 p1, 0xf

    .line 23
    iput p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->scanLineMoveSpeed:I

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->lineOffset:I

    .line 26
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->scanLineRect:Landroid/graphics/Rect;

    .line 29
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/CustomViewfinderView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0e0062

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/CustomViewfinderView;->scanLineBlueBmp:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v7, p0

    .line 34
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/CustomViewfinderView;->refreshSizes()V

    .line 35
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/CustomViewfinderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/ScanLayout;

    iget-object v1, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->framingRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ScanLayout;->notifySizeChangeOK(Landroid/graphics/Rect;)V

    .line 36
    iget-object v0, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->framingRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_3

    iget-object v0, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->previewFramingRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 40
    :cond_0
    iget-object v0, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->framingRect:Landroid/graphics/Rect;

    .line 41
    iget-object v1, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->previewFramingRect:Landroid/graphics/Rect;

    .line 43
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    .line 44
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    .line 46
    iget-object v3, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    const v4, -0x783106

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 48
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    add-int/2addr v3, v4

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    add-int/2addr v3, v4

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 49
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    add-int/2addr v3, v4

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    add-int/2addr v3, v4

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 51
    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    sub-int/2addr v3, v4

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    add-int/2addr v3, v4

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 52
    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    sub-int/2addr v3, v4

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    add-int/2addr v3, v4

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 54
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    sub-int/2addr v3, v4

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    add-int/2addr v3, v4

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 55
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    sub-int/2addr v3, v4

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    add-int/2addr v3, v4

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 57
    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    sub-int/2addr v3, v4

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    sub-int/2addr v3, v4

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 58
    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineWidth:I

    sub-int/2addr v3, v4

    int-to-float v9, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->borderLineLen:I

    sub-int/2addr v3, v4

    int-to-float v10, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v11, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 62
    iget-object v3, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    iget-object v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->resultBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1

    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->resultColor:I

    goto :goto_0

    :cond_1
    iget v4, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->maskColor:I

    :goto_0
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    int-to-float v1, v1

    .line 63
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v12, v3

    iget-object v13, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v11, v1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v15, 0x0

    .line 64
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    iget-object v6, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v14, p1

    move/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v19, v6

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 65
    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v12, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v13, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v15, v3

    iget-object v3, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move v14, v1

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v12, 0x0

    .line 66
    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v3

    int-to-float v15, v2

    iget-object v2, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v16, v2

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 68
    iget-object v1, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->resultBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 70
    iget-object v1, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xa0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 71
    iget-object v1, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->resultBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, v7, Lcom/yanhua/femv2/ui/CustomViewfinderView;->paint:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual {v4, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_1

    :cond_2
    const-wide/16 v1, 0x50

    .line 136
    iget v3, v0, Landroid/graphics/Rect;->left:I

    add-int/lit8 v3, v3, -0x6

    iget v4, v0, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, -0x6

    iget v5, v0, Landroid/graphics/Rect;->right:I

    add-int/lit8 v5, v5, 0x6

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v6, v0, 0x6

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/yanhua/femv2/ui/CustomViewfinderView;->postInvalidateDelayed(JIIII)V

    :cond_3
    :goto_1
    return-void
.end method
