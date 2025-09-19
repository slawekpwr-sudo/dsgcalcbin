.class public Lio/rong/imkit/widget/LinkTextViewMovementMethod;
.super Landroid/text/method/LinkMovementMethod;
.source "LinkTextViewMovementMethod.java"


# instance fields
.field private mLastActionDownTime:J

.field private mListener:Lio/rong/imkit/widget/ILinkClickListener;


# direct methods
.method public constructor <init>(Lio/rong/imkit/widget/ILinkClickListener;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/text/method/LinkMovementMethod;-><init>()V

    .line 19
    iput-object p1, p0, Lio/rong/imkit/widget/LinkTextViewMovementMethod;->mListener:Lio/rong/imkit/widget/ILinkClickListener;

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 24
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {p1, p2, p3}, Landroid/text/method/Touch;->onTouchEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 27
    :cond_1
    :goto_0
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    .line 28
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    .line 30
    invoke-virtual {p1}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v4

    sub-int/2addr v2, v4

    .line 31
    invoke-virtual {p1}, Landroid/widget/TextView;->getTotalPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    .line 33
    invoke-virtual {p1}, Landroid/widget/TextView;->getScrollX()I

    move-result v4

    add-int/2addr v2, v4

    .line 34
    invoke-virtual {p1}, Landroid/widget/TextView;->getScrollY()I

    move-result v4

    add-int/2addr v3, v4

    .line 36
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v4

    .line 37
    invoke-virtual {v4, v3}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v3

    int-to-float v2, v2

    .line 38
    invoke-virtual {v4, v3, v2}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v2

    .line 40
    const-class v3, Landroid/text/style/ClickableSpan;

    invoke-interface {p2, v2, v2, v3}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/ClickableSpan;

    .line 42
    array-length v3, v2

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    if-ne v0, v1, :cond_5

    .line 44
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 45
    iget-wide v5, p0, Lio/rong/imkit/widget/LinkTextViewMovementMethod;->mLastActionDownTime:J

    sub-long/2addr p2, v5

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    int-to-long v5, v0

    cmp-long v0, p2, v5

    if-lez v0, :cond_2

    return v1

    :cond_2
    const/4 p2, 0x0

    .line 49
    aget-object p3, v2, v4

    instance-of p3, p3, Landroid/text/style/URLSpan;

    if-eqz p3, :cond_3

    .line 50
    aget-object p2, v2, v4

    check-cast p2, Landroid/text/style/URLSpan;

    invoke-virtual {p2}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object p2

    .line 51
    :cond_3
    iget-object p3, p0, Lio/rong/imkit/widget/LinkTextViewMovementMethod;->mListener:Lio/rong/imkit/widget/ILinkClickListener;

    if-eqz p3, :cond_4

    invoke-interface {p3, p2}, Lio/rong/imkit/widget/ILinkClickListener;->onLinkClick(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    return v1

    .line 54
    :cond_4
    aget-object p2, v2, v4

    invoke-virtual {p2, p1}, Landroid/text/style/ClickableSpan;->onClick(Landroid/view/View;)V

    goto :goto_1

    :cond_5
    if-nez v0, :cond_6

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lio/rong/imkit/widget/LinkTextViewMovementMethod;->mLastActionDownTime:J

    :cond_6
    :goto_1
    return v1

    .line 60
    :cond_7
    invoke-static {p1, p2, p3}, Landroid/text/method/Touch;->onTouchEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    return v4
.end method
