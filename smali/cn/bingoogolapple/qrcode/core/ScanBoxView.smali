.class public Lcn/bingoogolapple/qrcode/core/ScanBoxView;
.super Landroid/view/View;
.source "ScanBoxView.java"


# instance fields
.field private mAnimDelayTime:I

.field private mAnimTime:I

.field private mBarCodeTipText:Ljava/lang/String;

.field private mBarcodeRectHeight:I

.field private mBorderColor:I

.field private mBorderSize:I

.field private mCornerColor:I

.field private mCornerLength:I

.field private mCornerSize:I

.field private mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

.field private mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

.field private mFramingRect:Landroid/graphics/Rect;

.field private mGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mGridScanLineBottom:F

.field private mGridScanLineRight:F

.field private mHalfCornerSize:F

.field private mIsBarcode:Z

.field private mIsCenterVertical:Z

.field private mIsOnlyDecodeScanBoxArea:Z

.field private mIsScanLineReverse:Z

.field private mIsShowDefaultGridScanLineDrawable:Z

.field private mIsShowDefaultScanLineDrawable:Z

.field private mIsShowTipBackground:Z

.field private mIsShowTipTextAsSingleLine:Z

.field private mIsTipTextBelowRect:Z

.field private mMaskColor:I

.field private mMoveStepDistance:I

.field private mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

.field private mPaint:Landroid/graphics/Paint;

.field private mQRCodeTipText:Ljava/lang/String;

.field private mRectHeight:I

.field private mRectWidth:I

.field private mScanLineBitmap:Landroid/graphics/Bitmap;

.field private mScanLineColor:I

.field private mScanLineLeft:F

.field private mScanLineMargin:I

.field private mScanLineSize:I

.field private mScanLineTop:F

.field private mTipBackgroundColor:I

.field private mTipBackgroundRadius:I

.field private mTipPaint:Landroid/text/TextPaint;

.field private mTipText:Ljava/lang/String;

.field private mTipTextColor:I

.field private mTipTextMargin:I

.field private mTipTextSize:I

.field private mTipTextSl:Landroid/text/StaticLayout;

.field private mToolbarHeight:I

.field private mTopOffset:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 81
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 82
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    .line 83
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const-string v0, "#33FFFFFF"

    .line 84
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    const/4 v0, -0x1

    .line 85
    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    const/high16 v2, 0x41a00000    # 20.0f

    .line 86
    invoke-static {p1, v2}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    const/high16 v3, 0x40400000    # 3.0f

    .line 87
    invoke-static {p1, v3}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    const/high16 v3, 0x3f800000    # 1.0f

    .line 88
    invoke-static {p1, v3}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 89
    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    const/high16 v4, 0x42b40000    # 90.0f

    .line 90
    invoke-static {p1, v4}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    const/high16 v4, 0x43480000    # 200.0f

    .line 91
    invoke-static {p1, v4}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    const/high16 v4, 0x430c0000    # 140.0f

    .line 92
    invoke-static {p1, v4}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    const/4 v4, 0x0

    .line 93
    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    .line 94
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    const/4 v5, 0x0

    .line 95
    iput-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    .line 96
    iput-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    .line 97
    invoke-static {p1, v3}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    .line 98
    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    const/16 v3, 0x3e8

    .line 99
    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    .line 100
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    .line 101
    iput v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    .line 102
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v3, 0x40000000    # 2.0f

    .line 103
    invoke-static {p1, v3}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    .line 104
    iput-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    .line 105
    invoke-static {p1, v3}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->sp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    .line 106
    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    .line 107
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    .line 108
    invoke-static {p1, v2}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    .line 109
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    const-string v0, "#22000000"

    .line 110
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    .line 111
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    .line 112
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    .line 113
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    .line 115
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    .line 116
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 118
    invoke-static {p1, v0}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    .line 120
    iput-boolean v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    return-void
.end method

.method private afterInitCustomAttrs()V
    .locals 3

    .line 201
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 202
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 204
    :cond_0
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 205
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/bingoogolapple/qrcode/core/R$mipmap;->qrcode_default_grid_scan_line:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 206
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-static {v0, v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->makeTintBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 208
    :cond_1
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    const/16 v1, 0x5a

    invoke-static {v0, v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 209
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 210
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 213
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 214
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 216
    :cond_2
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 217
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcn/bingoogolapple/qrcode/core/R$mipmap;->qrcode_default_scan_line:I

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 218
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-static {v0, v2}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->makeTintBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 220
    :cond_3
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 222
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    add-int/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 223
    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    iput v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    .line 225
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 226
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 228
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    invoke-virtual {p0, v0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    return-void
.end method

.method private calFramingRect()V
    .locals 5

    .line 485
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getWidth()I

    move-result v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 486
    new-instance v2, Landroid/graphics/Rect;

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    add-int/2addr v1, v0

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    add-int/2addr v4, v3

    invoke-direct {v2, v0, v3, v1, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    .line 488
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_0

    .line 489
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    goto :goto_0

    .line 491
    :cond_0
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    :goto_0
    return-void
.end method

.method private drawBorderLine(Landroid/graphics/Canvas;)V
    .locals 2

    .line 282
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    if-lez v0, :cond_0

    .line 283
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 284
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 285
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 286
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawCornerLine(Landroid/graphics/Canvas;)V
    .locals 8

    .line 296
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 297
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 298
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 299
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 300
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v0

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 301
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 302
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v0

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 303
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 305
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 306
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 307
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 308
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawMask(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 263
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    .line 264
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    .line 266
    iget v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    if-eqz v3, :cond_0

    .line 267
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 268
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    int-to-float v1, v1

    .line 269
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v9, v3

    iget-object v10, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    move v8, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v12, 0x0

    .line 270
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v13, v3

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v14, v3

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v15, v3

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 271
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v9, v3

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v12, v3

    iget-object v13, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v11, v1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v9, 0x0

    .line 272
    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v10, v3

    int-to-float v12, v2

    iget-object v13, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawScanLine(Landroid/graphics/Canvas;)V
    .locals 8

    .line 318
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 319
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 320
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v2, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-direct {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 322
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    sub-float/2addr v2, v4

    float-to-int v2, v2

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 324
    iget v2, v1, Landroid/graphics/Rect;->left:I

    if-gez v2, :cond_0

    .line 325
    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 326
    iget v2, v0, Landroid/graphics/RectF;->right:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 329
    :cond_0
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 330
    :cond_1
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 331
    new-instance v0, Landroid/graphics/RectF;

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v3, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 332
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 334
    :cond_2
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 335
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 336
    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    add-float v4, v0, v1

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    sub-float v6, v0, v1

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 339
    :cond_3
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    .line 340
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v1, v4

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v4, v5

    add-float/2addr v4, v2

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v5, v5

    sub-float/2addr v2, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    invoke-direct {v0, v1, v4, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 342
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v2, v4

    float-to-int v2, v2

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v1, v3, v2, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 344
    iget v2, v1, Landroid/graphics/Rect;->top:I

    if-gez v2, :cond_4

    .line 345
    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 346
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 349
    :cond_4
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 350
    :cond_5
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    .line 351
    new-instance v0, Landroid/graphics/RectF;

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v2, v3

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v4, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 352
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 354
    :cond_6
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 355
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 356
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    add-float v3, v0, v1

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    int-to-float v1, v1

    add-float v6, v0, v1

    iget-object v7, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method private drawTipText(Landroid/graphics/Canvas;)V
    .locals 7

    .line 367
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 371
    :cond_0
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 372
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    if-eqz v0, :cond_2

    .line 373
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_1

    .line 376
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 377
    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 378
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 379
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v4, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v0, v5

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v5, v6

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v3, v1, v4, v0, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 381
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v3, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v5, v6

    iget-object v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v3, v1

    int-to-float v1, v1

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 385
    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 386
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_3

    .line 387
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_1

    .line 389
    :cond_3
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 391
    :goto_1
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 392
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_4

    .line 394
    :cond_4
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    if-eqz v0, :cond_6

    .line 395
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 396
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 398
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_5

    .line 399
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 400
    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 401
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 402
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    iget v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v0, v5

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v3, v1, v4, v0, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 404
    :cond_5
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    iget v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget-object v5, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v3, v1

    int-to-float v1, v1

    iget-object v4, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 408
    :cond_6
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 409
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_7

    .line 410
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_3

    .line 412
    :cond_7
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 414
    :goto_3
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 415
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_8
    :goto_4
    return-void
.end method

.method private initCustomAttr(ILandroid/content/res/TypedArray;)V
    .locals 1

    .line 135
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_topOffset:I

    if-ne p1, v0, :cond_0

    .line 136
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    goto/16 :goto_0

    .line 137
    :cond_0
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_cornerSize:I

    if-ne p1, v0, :cond_1

    .line 138
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    goto/16 :goto_0

    .line 139
    :cond_1
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_cornerLength:I

    if-ne p1, v0, :cond_2

    .line 140
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    goto/16 :goto_0

    .line 141
    :cond_2
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_scanLineSize:I

    if-ne p1, v0, :cond_3

    .line 142
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    goto/16 :goto_0

    .line 143
    :cond_3
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_rectWidth:I

    if-ne p1, v0, :cond_4

    .line 144
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    goto/16 :goto_0

    .line 145
    :cond_4
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_maskColor:I

    if-ne p1, v0, :cond_5

    .line 146
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    goto/16 :goto_0

    .line 147
    :cond_5
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_cornerColor:I

    if-ne p1, v0, :cond_6

    .line 148
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    goto/16 :goto_0

    .line 149
    :cond_6
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_scanLineColor:I

    if-ne p1, v0, :cond_7

    .line 150
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    goto/16 :goto_0

    .line 151
    :cond_7
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_scanLineMargin:I

    if-ne p1, v0, :cond_8

    .line 152
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    goto/16 :goto_0

    .line 153
    :cond_8
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isShowDefaultScanLineDrawable:I

    if-ne p1, v0, :cond_9

    .line 154
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    goto/16 :goto_0

    .line 155
    :cond_9
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_customScanLineDrawable:I

    if-ne p1, v0, :cond_a

    .line 156
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_0

    .line 157
    :cond_a
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_borderSize:I

    if-ne p1, v0, :cond_b

    .line 158
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    goto/16 :goto_0

    .line 159
    :cond_b
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_borderColor:I

    if-ne p1, v0, :cond_c

    .line 160
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    goto/16 :goto_0

    .line 161
    :cond_c
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_animTime:I

    if-ne p1, v0, :cond_d

    .line 162
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    goto/16 :goto_0

    .line 163
    :cond_d
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isCenterVertical:I

    if-ne p1, v0, :cond_e

    .line 164
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    goto/16 :goto_0

    .line 165
    :cond_e
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_toolbarHeight:I

    if-ne p1, v0, :cond_f

    .line 166
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    goto/16 :goto_0

    .line 167
    :cond_f
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_barcodeRectHeight:I

    if-ne p1, v0, :cond_10

    .line 168
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    goto/16 :goto_0

    .line 169
    :cond_10
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isBarcode:I

    if-ne p1, v0, :cond_11

    .line 170
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    goto/16 :goto_0

    .line 171
    :cond_11
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_barCodeTipText:I

    if-ne p1, v0, :cond_12

    .line 172
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    goto/16 :goto_0

    .line 173
    :cond_12
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_qrCodeTipText:I

    if-ne p1, v0, :cond_13

    .line 174
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    goto/16 :goto_0

    .line 175
    :cond_13
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_tipTextSize:I

    if-ne p1, v0, :cond_14

    .line 176
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    goto/16 :goto_0

    .line 177
    :cond_14
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_tipTextColor:I

    if-ne p1, v0, :cond_15

    .line 178
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    goto/16 :goto_0

    .line 179
    :cond_15
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isTipTextBelowRect:I

    if-ne p1, v0, :cond_16

    .line 180
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    goto :goto_0

    .line 181
    :cond_16
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_tipTextMargin:I

    if-ne p1, v0, :cond_17

    .line 182
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    goto :goto_0

    .line 183
    :cond_17
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isShowTipTextAsSingleLine:I

    if-ne p1, v0, :cond_18

    .line 184
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    goto :goto_0

    .line 185
    :cond_18
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isShowTipBackground:I

    if-ne p1, v0, :cond_19

    .line 186
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    goto :goto_0

    .line 187
    :cond_19
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_tipBackgroundColor:I

    if-ne p1, v0, :cond_1a

    .line 188
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    goto :goto_0

    .line 189
    :cond_1a
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isScanLineReverse:I

    if-ne p1, v0, :cond_1b

    .line 190
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    goto :goto_0

    .line 191
    :cond_1b
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isShowDefaultGridScanLineDrawable:I

    if-ne p1, v0, :cond_1c

    .line 192
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    goto :goto_0

    .line 193
    :cond_1c
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_customGridScanLineDrawable:I

    if-ne p1, v0, :cond_1d

    .line 194
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 195
    :cond_1d
    sget v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView_qrcv_isOnlyDecodeScanBoxArea:I

    if-ne p1, v0, :cond_1e

    .line 196
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    :cond_1e
    :goto_0
    return-void
.end method

.method private moveScanLine()V
    .locals 8

    .line 423
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_4

    .line 424
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 426
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    .line 427
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 428
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 429
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 432
    :cond_0
    iget-boolean v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    if-eqz v2, :cond_2

    .line 433
    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-gtz v0, :cond_1

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    .line 434
    :cond_1
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    neg-int v0, v0

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    goto/16 :goto_0

    .line 437
    :cond_2
    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    int-to-float v0, v0

    add-float/2addr v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v3

    cmpl-float v0, v2, v0

    if-lez v0, :cond_9

    .line 438
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineLeft:F

    goto/16 :goto_0

    .line 443
    :cond_3
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    .line 444
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    .line 445
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    goto/16 :goto_0

    .line 449
    :cond_4
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8

    .line 451
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    .line 452
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 453
    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_5

    .line 454
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 457
    :cond_5
    iget-boolean v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    if-eqz v2, :cond_7

    .line 458
    iget v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-gtz v0, :cond_6

    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    .line 459
    :cond_6
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    neg-int v0, v0

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    goto :goto_0

    .line 462
    :cond_7
    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    int-to-float v0, v0

    add-float/2addr v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v3

    cmpl-float v0, v2, v0

    if-lez v0, :cond_9

    .line 463
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineTop:F

    goto :goto_0

    .line 468
    :cond_8
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    .line 469
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    iget-object v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    iget v3, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    .line 470
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v2, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    .line 475
    :cond_9
    :goto_0
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    int-to-long v2, v0

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v6, v0, Landroid/graphics/Rect;->right:I

    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->postInvalidateDelayed(JIIII)V

    return-void
.end method


# virtual methods
.method public getAnimTime()I
    .locals 1

    .line 691
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    return v0
.end method

.method public getBarCodeTipText()Ljava/lang/String;
    .locals 1

    .line 723
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    return-object v0
.end method

.method public getBarcodeRectHeight()I
    .locals 1

    .line 611
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    return v0
.end method

.method public getBorderColor()I
    .locals 1

    .line 683
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    return v0
.end method

.method public getBorderSize()I
    .locals 1

    .line 675
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    return v0
.end method

.method public getCornerColor()I
    .locals 1

    .line 571
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    return v0
.end method

.method public getCornerLength()I
    .locals 1

    .line 579
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    return v0
.end method

.method public getCornerSize()I
    .locals 1

    .line 587
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    return v0
.end method

.method public getCustomScanLineDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 659
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getHalfCornerSize()F
    .locals 1

    .line 811
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    return v0
.end method

.method public getIsBarcode()Z
    .locals 1

    .line 559
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    return v0
.end method

.method public getMaskColor()I
    .locals 1

    .line 563
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    return v0
.end method

.method public getQRCodeTipText()Ljava/lang/String;
    .locals 1

    .line 715
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    return-object v0
.end method

.method public getRectHeight()I
    .locals 1

    .line 603
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    return v0
.end method

.method public getRectWidth()I
    .locals 1

    .line 595
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    return v0
.end method

.method public getScanBoxAreaRect(I)Landroid/graphics/Rect;
    .locals 2

    .line 496
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    if-eqz v0, :cond_0

    .line 497
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float p1, p1

    mul-float p1, p1, v1

    .line 498
    invoke-virtual {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    .line 499
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 500
    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 501
    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 502
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getScanLineBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 667
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getScanLineColor()I
    .locals 1

    .line 635
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    return v0
.end method

.method public getScanLineMargin()I
    .locals 1

    .line 643
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    return v0
.end method

.method public getScanLineSize()I
    .locals 1

    .line 627
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    return v0
.end method

.method public getTipBackgroundColor()I
    .locals 1

    .line 787
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    return v0
.end method

.method public getTipBackgroundRadius()I
    .locals 1

    .line 827
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    return v0
.end method

.method public getTipText()Ljava/lang/String;
    .locals 1

    .line 731
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    return-object v0
.end method

.method public getTipTextColor()I
    .locals 1

    .line 739
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    return v0
.end method

.method public getTipTextMargin()I
    .locals 1

    .line 763
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    return v0
.end method

.method public getTipTextSize()I
    .locals 1

    .line 747
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    return v0
.end method

.method public getTipTextSl()Landroid/text/StaticLayout;
    .locals 1

    .line 819
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    return-object v0
.end method

.method public getToolbarHeight()I
    .locals 1

    .line 707
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    return v0
.end method

.method public getTopOffset()I
    .locals 1

    .line 619
    iget v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    return v0
.end method

.method public initCustomAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 124
    sget-object v0, Lcn/bingoogolapple/qrcode/core/R$styleable;->QRCodeView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 125
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 127
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    invoke-direct {p0, v1, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->initCustomAttr(ILandroid/content/res/TypedArray;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 131
    invoke-direct {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->afterInitCustomAttrs()V

    return-void
.end method

.method public isCenterVertical()Z
    .locals 1

    .line 699
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    return v0
.end method

.method public isOnlyDecodeScanBoxArea()Z
    .locals 1

    .line 835
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    return v0
.end method

.method public isScanLineReverse()Z
    .locals 1

    .line 795
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    return v0
.end method

.method public isShowDefaultGridScanLineDrawable()Z
    .locals 1

    .line 803
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    return v0
.end method

.method public isShowDefaultScanLineDrawable()Z
    .locals 1

    .line 651
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    return v0
.end method

.method public isShowTipBackground()Z
    .locals 1

    .line 779
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    return v0
.end method

.method public isShowTipTextAsSingleLine()Z
    .locals 1

    .line 771
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    return v0
.end method

.method public isTipTextBelowRect()Z
    .locals 1

    .line 755
    iget-boolean v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 233
    iget-object v0, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-direct {p0, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->drawMask(Landroid/graphics/Canvas;)V

    .line 241
    invoke-direct {p0, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->drawBorderLine(Landroid/graphics/Canvas;)V

    .line 244
    invoke-direct {p0, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->drawCornerLine(Landroid/graphics/Canvas;)V

    .line 247
    invoke-direct {p0, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->drawScanLine(Landroid/graphics/Canvas;)V

    .line 250
    invoke-direct {p0, p1}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->drawTipText(Landroid/graphics/Canvas;)V

    .line 253
    invoke-direct {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->moveScanLine()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 480
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 481
    invoke-direct {p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->calFramingRect()V

    return-void
.end method

.method public setAnimTime(I)V
    .locals 0

    .line 695
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    return-void
.end method

.method public setBarCodeTipText(Ljava/lang/String;)V
    .locals 0

    .line 727
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    return-void
.end method

.method public setBarcodeRectHeight(I)V
    .locals 0

    .line 615
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    return-void
.end method

.method public setBorderColor(I)V
    .locals 0

    .line 687
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderColor:I

    return-void
.end method

.method public setBorderSize(I)V
    .locals 0

    .line 679
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBorderSize:I

    return-void
.end method

.method public setCenterVertical(Z)V
    .locals 0

    .line 703
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    return-void
.end method

.method public setCornerColor(I)V
    .locals 0

    .line 575
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerColor:I

    return-void
.end method

.method public setCornerLength(I)V
    .locals 0

    .line 583
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerLength:I

    return-void
.end method

.method public setCornerSize(I)V
    .locals 0

    .line 591
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCornerSize:I

    return-void
.end method

.method public setCustomScanLineDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 663
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setHalfCornerSize(F)V
    .locals 0

    .line 815
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    return-void
.end method

.method public setIsBarcode(Z)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 510
    iput-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    .line 512
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    if-eqz v1, :cond_5

    .line 519
    :cond_1
    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    if-eqz v1, :cond_2

    .line 520
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 522
    :cond_2
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 513
    :cond_3
    :goto_0
    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    if-eqz v1, :cond_4

    .line 514
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 516
    :cond_4
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 526
    :cond_5
    :goto_1
    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_6

    .line 527
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    .line 528
    iget v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    .line 529
    iget v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    int-to-float v1, v1

    mul-float v1, v1, v2

    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    goto :goto_2

    .line 531
    :cond_6
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    .line 532
    iget v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    .line 533
    iget v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimTime:I

    int-to-float v1, v1

    mul-float v1, v1, v2

    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    .line 536
    :goto_2
    iget-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 537
    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v1, :cond_7

    .line 538
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    iget-object v4, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->getScreenResolution(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v2

    iget v5, v2, Landroid/graphics/Point;->x:I

    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    goto :goto_3

    .line 540
    :cond_7
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v11, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    iget-object v12, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    iget v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v3, v3, 0x2

    sub-int v13, v2, v3

    sget-object v14, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const/16 v17, 0x1

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    iput-object v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    .line 544
    :cond_8
    :goto_3
    iget-boolean v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    if-eqz v1, :cond_a

    .line 545
    invoke-virtual/range {p0 .. p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcn/bingoogolapple/qrcode/core/BGAQRCodeUtil;->getScreenResolution(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 546
    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    if-nez v2, :cond_9

    .line 547
    iget v2, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    goto :goto_4

    .line 549
    :cond_9
    iget v3, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iput v1, v0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    .line 553
    :cond_a
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->calFramingRect()V

    .line 555
    invoke-virtual/range {p0 .. p0}, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->postInvalidate()V

    return-void
.end method

.method public setMaskColor(I)V
    .locals 0

    .line 567
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mMaskColor:I

    return-void
.end method

.method public setOnlyDecodeScanBoxArea(Z)V
    .locals 0

    .line 839
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    return-void
.end method

.method public setQRCodeTipText(Ljava/lang/String;)V
    .locals 0

    .line 719
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    return-void
.end method

.method public setRectHeight(I)V
    .locals 0

    .line 607
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectHeight:I

    return-void
.end method

.method public setRectWidth(I)V
    .locals 0

    .line 599
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mRectWidth:I

    return-void
.end method

.method public setScanLineBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 671
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setScanLineColor(I)V
    .locals 0

    .line 639
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineColor:I

    return-void
.end method

.method public setScanLineMargin(I)V
    .locals 0

    .line 647
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineMargin:I

    return-void
.end method

.method public setScanLineReverse(Z)V
    .locals 0

    .line 799
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    return-void
.end method

.method public setScanLineSize(I)V
    .locals 0

    .line 631
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mScanLineSize:I

    return-void
.end method

.method public setShowDefaultGridScanLineDrawable(Z)V
    .locals 0

    .line 807
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    return-void
.end method

.method public setShowDefaultScanLineDrawable(Z)V
    .locals 0

    .line 655
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    return-void
.end method

.method public setShowTipBackground(Z)V
    .locals 0

    .line 783
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    return-void
.end method

.method public setShowTipTextAsSingleLine(Z)V
    .locals 0

    .line 775
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    return-void
.end method

.method public setTipBackgroundColor(I)V
    .locals 0

    .line 791
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    return-void
.end method

.method public setTipBackgroundRadius(I)V
    .locals 0

    .line 831
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    return-void
.end method

.method public setTipText(Ljava/lang/String;)V
    .locals 0

    .line 735
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    return-void
.end method

.method public setTipTextBelowRect(Z)V
    .locals 0

    .line 759
    iput-boolean p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    return-void
.end method

.method public setTipTextColor(I)V
    .locals 0

    .line 743
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextColor:I

    return-void
.end method

.method public setTipTextMargin(I)V
    .locals 0

    .line 767
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextMargin:I

    return-void
.end method

.method public setTipTextSize(I)V
    .locals 0

    .line 751
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSize:I

    return-void
.end method

.method public setTipTextSl(Landroid/text/StaticLayout;)V
    .locals 0

    .line 823
    iput-object p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    return-void
.end method

.method public setToolbarHeight(I)V
    .locals 0

    .line 711
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mToolbarHeight:I

    return-void
.end method

.method public setTopOffset(I)V
    .locals 0

    .line 623
    iput p1, p0, Lcn/bingoogolapple/qrcode/core/ScanBoxView;->mTopOffset:I

    return-void
.end method
