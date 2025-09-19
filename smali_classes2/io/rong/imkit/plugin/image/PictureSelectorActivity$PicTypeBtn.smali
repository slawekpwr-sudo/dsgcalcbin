.class public Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;
.super Landroid/widget/LinearLayout;
.source "PictureSelectorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PicTypeBtn"
.end annotation


# instance fields
.field mText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 749
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public init(Landroid/app/Activity;)V
    .locals 1

    .line 753
    sget v0, Lio/rong/imkit/R$id;->type_text:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->mText:Landroid/widget/TextView;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 766
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 767
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 772
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->mText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 769
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->mText:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 777
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 757
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->mText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    .line 761
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->mText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
