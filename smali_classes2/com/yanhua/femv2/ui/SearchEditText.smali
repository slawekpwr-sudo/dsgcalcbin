.class public Lcom/yanhua/femv2/ui/SearchEditText;
.super Landroid/widget/EditText;
.source "SearchEditText.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SearchEditText"


# instance fields
.field private drawableDel:Landroid/graphics/drawable/Drawable;

.field private drawableLeft:Landroid/graphics/drawable/Drawable;

.field private drawables:[Landroid/graphics/drawable/Drawable;

.field private eventX:I

.field private eventY:I

.field private isIconLeft:Z

.field private listener:Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;

.field private pressSearch:Z

.field private rect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/SearchEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x101006e

    .line 57
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/SearchEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 58
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->isIconLeft:Z

    .line 31
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->pressSearch:Z

    .line 64
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->init()V

    return-void
.end method

.method private init()V
    .locals 0

    .line 68
    invoke-virtual {p0, p0}, Lcom/yanhua/femv2/ui/SearchEditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 69
    invoke-virtual {p0, p0}, Lcom/yanhua/femv2/ui/SearchEditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 70
    invoke-virtual {p0, p0}, Lcom/yanhua/femv2/ui/SearchEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->length()I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p1, 0x0

    .line 150
    iput-object p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 152
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e0022

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 76
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->isIconLeft:Z

    if-eqz v0, :cond_1

    .line 77
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 78
    iput-object v2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableLeft:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, v2, v1, v2}, Lcom/yanhua/femv2/ui/SearchEditText;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 81
    invoke-super {p0, p1}, Landroid/widget/EditText;->onDraw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 83
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawables:[Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawables:[Landroid/graphics/drawable/Drawable;

    .line 84
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableLeft:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawables:[Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableLeft:Landroid/graphics/drawable/Drawable;

    .line 85
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getHint()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 86
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getCompoundDrawablePadding()I

    move-result v1

    .line 87
    iget-object v2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableLeft:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 89
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getPaddingRight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 90
    invoke-super {p0, p1}, Landroid/widget/EditText;->onDraw(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    .line 98
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->pressSearch:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 99
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->isIconLeft:Z

    :cond_0
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x42

    if-ne p2, v2, :cond_0

    .line 105
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->pressSearch:Z

    .line 106
    iget-boolean p2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->pressSearch:Z

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->listener:Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;

    if-eqz p2, :cond_2

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "input_method"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    .line 109
    invoke-virtual {p2}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object p3

    invoke-virtual {p2, p3, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 112
    :cond_1
    iget-object p2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->listener:Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;->onSearchClick(Landroid/view/View;)V

    return v0

    :cond_2
    return v1
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 122
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventX:I

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventY:I

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/SearchEditText;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventX:I

    iget v2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventY:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    .line 128
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/SearchEditText;->setText(Ljava/lang/CharSequence;)V

    .line 132
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f0e0022

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    .line 133
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventX:I

    .line 134
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventY:I

    .line 135
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    if-nez v0, :cond_2

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    .line 136
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/SearchEditText;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->rect:Landroid/graphics/Rect;

    iget v2, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventX:I

    iget v3, p0, Lcom/yanhua/femv2/ui/SearchEditText;->eventY:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 139
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 141
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SearchEditText;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/SearchEditText;->drawableDel:Landroid/graphics/drawable/Drawable;

    .line 143
    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/EditText;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnSearchClickListener(Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/ui/SearchEditText;->listener:Lcom/yanhua/femv2/ui/SearchEditText$OnSearchClickListener;

    return-void
.end method
