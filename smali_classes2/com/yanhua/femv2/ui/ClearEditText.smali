.class public Lcom/yanhua/femv2/ui/ClearEditText;
.super Landroid/widget/EditText;
.source "ClearEditText.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/ClearEditText$CallBack;
    }
.end annotation


# instance fields
.field private mCall:Lcom/yanhua/femv2/ui/ClearEditText$CallBack;

.field private mClearDrawable:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/ClearEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x101006e

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/ClearEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->init()V

    return-void
.end method

.method private init()V
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0022

    .line 43
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 46
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/ui/ClearEditText;->setClearIconVisible(Z)V

    .line 47
    invoke-virtual {p0, p0}, Lcom/yanhua/femv2/ui/ClearEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public static shakeAnimation(I)Landroid/view/animation/Animation;
    .locals 3

    .line 111
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v0, v1, v2, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 112
    new-instance v1, Landroid/view/animation/CycleInterpolator;

    int-to-float p0, p0

    invoke-direct {v1, p0}, Landroid/view/animation/CycleInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v1, 0x3e8

    .line 113
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    return-object v0
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 90
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/ClearEditText;->setClearIconVisible(Z)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 52
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    .line 53
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getWidth()I

    move-result v2

    .line 55
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    const-string v0, ""

    .line 58
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/ClearEditText;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mCall:Lcom/yanhua/femv2/ui/ClearEditText$CallBack;

    if-eqz v0, :cond_1

    .line 60
    invoke-interface {v0}, Lcom/yanhua/femv2/ui/ClearEditText$CallBack;->onCall()V

    .line 66
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/EditText;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected setClearIconVisible(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mClearDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 82
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 83
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/ClearEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x3

    aget-object v2, v2, v3

    .line 82
    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/yanhua/femv2/ui/ClearEditText;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setListener(Lcom/yanhua/femv2/ui/ClearEditText$CallBack;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ClearEditText;->mCall:Lcom/yanhua/femv2/ui/ClearEditText$CallBack;

    return-void
.end method

.method public setShakeAnimation()V
    .locals 1

    const/4 v0, 0x5

    .line 106
    invoke-static {v0}, Lcom/yanhua/femv2/ui/ClearEditText;->shakeAnimation(I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/ClearEditText;->setAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
