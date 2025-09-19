.class public Lcom/yanhua/femv2/ui/SimpleEditor;
.super Landroid/widget/EditText;
.source "SimpleEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;
    }
.end annotation


# static fields
.field private static POINT_MAX_DISTANCE:I = 0x14


# instance fields
.field private end:I

.field private isEditor:Z

.field private mCallback:Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

.field private mDownPoint:Landroid/graphics/Point;

.field private mUpPoint:Landroid/graphics/Point;

.field private off:I

.field private start:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/SimpleEditor;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 18
    iput p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->off:I

    .line 19
    iput p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->start:I

    .line 20
    iput p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->end:I

    .line 21
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->isEditor:Z

    .line 33
    instance-of v0, p1, Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

    if-eqz v0, :cond_0

    .line 34
    check-cast p1, Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mCallback:Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

    .line 35
    :cond_0
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mDownPoint:Landroid/graphics/Point;

    .line 36
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mUpPoint:Landroid/graphics/Point;

    .line 37
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/SimpleEditor;->setLongClickable(Z)V

    .line 38
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/SimpleEditor;->setTextIsSelectable(Z)V

    .line 39
    new-instance p1, Lcom/yanhua/femv2/ui/SimpleEditor$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/SimpleEditor$1;-><init>(Lcom/yanhua/femv2/ui/SimpleEditor;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/SimpleEditor;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    return-void
.end method

.method private proUpEvent(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 6

    .line 144
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget v4, p1, Landroid/graphics/Point;->y:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr v4, p2

    int-to-double v4, v4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    sget p2, Lcom/yanhua/femv2/ui/SimpleEditor;->POINT_MAX_DISTANCE:I

    int-to-double v2, p2

    cmpg-double p2, v0, v2

    if-gez p2, :cond_0

    .line 146
    iget p1, p1, Landroid/graphics/Point;->x:I

    int-to-double p1, p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SimpleEditor;->getWidth()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x4043800000000000L    # 39.0

    div-double/2addr v0, v2

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p1, v0

    double-to-int p1, p1

    .line 147
    const-class p2, Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "charSelIndex:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mCallback:Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

    if-eqz p2, :cond_0

    .line 149
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SimpleEditor;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x26

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-interface {p2, v0, p1}, Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;->selectIndex(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected getDefaultEditable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isEditable()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->isEditor:Z

    return v0
.end method

.method protected onSelectionChanged(II)V
    .locals 3

    .line 81
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "selStart:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",selEnd:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/SimpleEditor;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    if-lt p2, v0, :cond_1

    add-int/lit8 p1, v0, -0x1

    .line 87
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/ui/SimpleEditor;->setSelection(II)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    if-ne p1, p2, :cond_3

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 90
    iput p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->start:I

    .line 91
    iput v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->end:I

    goto :goto_0

    .line 93
    :cond_2
    iput p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->start:I

    add-int/2addr p2, v0

    .line 94
    iput p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->end:I

    .line 96
    :goto_0
    iget p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->start:I

    iget p2, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->end:I

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/SimpleEditor;->setSelection(II)V

    goto :goto_1

    :cond_3
    const/4 v1, 0x4

    if-ne p1, v1, :cond_4

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    .line 98
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/SimpleEditor;->setSelection(II)V

    goto :goto_1

    :cond_4
    add-int/lit8 v1, p1, -0x4

    const/4 v2, 0x5

    if-ge v1, v2, :cond_5

    return-void

    .line 104
    :cond_5
    rem-int/2addr v1, v2

    if-nez v1, :cond_6

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    .line 107
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/SimpleEditor;->setSelection(II)V

    :cond_6
    :goto_1
    return-void
.end method

.method public onTextContextMenuItem(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 127
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mUpPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 134
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mUpPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Point;->y:I

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mDownPoint:Landroid/graphics/Point;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mUpPoint:Landroid/graphics/Point;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/SimpleEditor;->proUpEvent(Landroid/graphics/Point;Landroid/graphics/Point;)V

    goto :goto_0

    .line 129
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mDownPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mDownPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Point;->y:I

    :goto_0
    return v1
.end method

.method public setCallback(Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->mCallback:Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;

    return-void
.end method

.method public setEditable(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/SimpleEditor;->isEditor:Z

    return-void
.end method
