.class public Lcom/yanhua/femv2/ui/HexKeyboard;
.super Landroid/widget/LinearLayout;
.source "HexKeyboard.java"

# interfaces
.implements Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;
    }
.end annotation


# static fields
.field private static final INPUT_TYPE_EDIT:I = 0x0

.field private static final INPUT_TYPE_HEX:I = 0x1

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private inputType:I

.field private mCallback:Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

.field private mContext:Landroid/content/Context;

.field private mKeyboard:Landroid/inputmethodservice/Keyboard;

.field private mKeyboardView:Landroid/inputmethodservice/KeyboardView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yanhua/femv2/ui/HexKeyboard;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/HexKeyboard;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/HexKeyboard;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 42
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 43
    iput p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->inputType:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 44
    invoke-direct {p0, p1, v0, v1, p2}, Lcom/yanhua/femv2/ui/HexKeyboard;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/HexKeyboard;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 53
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/yanhua/femv2/ui/HexKeyboard;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 59
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/ui/HexKeyboard;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 3

    .line 64
    :try_start_0
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mContext:Landroid/content/Context;

    .line 65
    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mContext:Landroid/content/Context;

    if-eqz p3, :cond_6

    .line 67
    iget-object p3, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mContext:Landroid/content/Context;

    instance-of p3, p3, Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

    if-eqz p3, :cond_0

    .line 68
    move-object p3, p1

    check-cast p3, Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

    iput-object p3, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mCallback:Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

    :cond_0
    const/4 p3, 0x0

    if-eqz p2, :cond_1

    .line 71
    sget-object p4, Lcom/yanhua/femv2/R$styleable;->HexKeyboard:[I

    invoke-virtual {p1, p2, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 73
    invoke-virtual {p2, p3, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p4

    iput p4, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->inputType:I

    .line 74
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 78
    :cond_1
    iget p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->inputType:I

    const p4, 0x7f130001

    if-eqz p2, :cond_3

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    goto :goto_1

    .line 92
    :cond_2
    new-instance p2, Landroid/inputmethodservice/Keyboard;

    invoke-direct {p2, p1, p4}, Landroid/inputmethodservice/Keyboard;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboard:Landroid/inputmethodservice/Keyboard;

    goto :goto_1

    .line 80
    :cond_3
    new-instance p2, Landroid/inputmethodservice/Keyboard;

    invoke-direct {p2, p1, p4}, Landroid/inputmethodservice/Keyboard;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboard:Landroid/inputmethodservice/Keyboard;

    .line 81
    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboard:Landroid/inputmethodservice/Keyboard;

    invoke-virtual {p2}, Landroid/inputmethodservice/Keyboard;->getKeys()Ljava/util/List;

    move-result-object p2

    const/4 p4, 0x0

    .line 82
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p4, v0, :cond_5

    .line 83
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/inputmethodservice/Keyboard$Key;

    const v1, 0x7f1001fa

    .line 84
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Landroid/inputmethodservice/Keyboard$Key;->label:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 85
    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 97
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00cd

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090211

    .line 98
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/inputmethodservice/KeyboardView;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    .line 99
    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    iget-object p4, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboard:Landroid/inputmethodservice/Keyboard;

    invoke-virtual {p2, p4}, Landroid/inputmethodservice/KeyboardView;->setKeyboard(Landroid/inputmethodservice/Keyboard;)V

    .line 100
    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    invoke-virtual {p2, p3}, Landroid/inputmethodservice/KeyboardView;->setPreviewEnabled(Z)V

    .line 101
    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    invoke-virtual {p2, p0}, Landroid/inputmethodservice/KeyboardView;->setOnKeyboardActionListener(Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;)V

    .line 102
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 105
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/HexKeyboard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 66
    :cond_6
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Context cann\'t be null."

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method


# virtual methods
.method public onKey(I[I)V
    .locals 1

    .line 127
    iget-object p2, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mCallback:Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 128
    invoke-interface {p2, v0, p1}, Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;->onKeyEvent(II)V

    .line 129
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    invoke-virtual {p1}, Landroid/inputmethodservice/KeyboardView;->postInvalidate()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 165
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 166
    sget-object p1, Lcom/yanhua/femv2/ui/HexKeyboard;->TAG:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    sub-int/2addr p4, p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p4, 0x0

    aput-object p2, v0, p4

    sub-int/2addr p5, p3

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    aput-object p2, v0, p3

    const-string p2, "width:%d, height:%d"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 160
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public onPress(I)V
    .locals 0

    return-void
.end method

.method public onRelease(I)V
    .locals 0

    return-void
.end method

.method public onText(Ljava/lang/CharSequence;)V
    .locals 0

    return-void
.end method

.method public setCallback(Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HexKeyboard;->mCallback:Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;

    return-void
.end method

.method public swipeDown()V
    .locals 0

    return-void
.end method

.method public swipeLeft()V
    .locals 0

    return-void
.end method

.method public swipeRight()V
    .locals 0

    return-void
.end method

.method public swipeUp()V
    .locals 0

    return-void
.end method
