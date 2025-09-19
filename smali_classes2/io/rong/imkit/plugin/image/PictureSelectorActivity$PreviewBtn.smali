.class public Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;
.super Landroid/widget/LinearLayout;
.source "PictureSelectorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PreviewBtn"
.end annotation


# instance fields
.field private mText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 786
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public init(Landroid/app/Activity;)V
    .locals 1

    .line 790
    sget v0, Lio/rong/imkit/R$id;->preview_text:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 811
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 812
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 817
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 814
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 822
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setEnabled(Z)V
    .locals 2

    .line 803
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    if-eqz p1, :cond_0

    .line 804
    sget p1, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_normal:I

    goto :goto_0

    :cond_0
    sget p1, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_disable:I

    .line 806
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public setText(I)V
    .locals 1

    .line 794
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 798
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->mText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
