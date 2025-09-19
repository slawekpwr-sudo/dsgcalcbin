.class Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;
.super Ljava/lang/Object;
.source "PicturePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PicturePreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckButton"
.end annotation


# instance fields
.field private checked:Z

.field private image:Landroid/widget/ImageView;

.field private nor_resId:I

.field private rootView:Landroid/view/View;

.field private sel_resId:I

.field private text:Landroid/widget/TextView;

.field final synthetic this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Landroid/view/View;II)V
    .locals 0

    .line 367
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 363
    iput-boolean p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->checked:Z

    .line 368
    iput-object p2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->rootView:Landroid/view/View;

    .line 369
    sget p1, Lio/rong/imkit/R$id;->image:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->image:Landroid/widget/ImageView;

    .line 370
    sget p1, Lio/rong/imkit/R$id;->text:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->text:Landroid/widget/TextView;

    .line 372
    iput p3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->nor_resId:I

    .line 373
    iput p4, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->sel_resId:I

    .line 374
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->image:Landroid/widget/ImageView;

    iget p2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->nor_resId:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public getChecked()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->checked:Z

    return v0
.end method

.method public setChecked(Z)V
    .locals 1

    .line 378
    iput-boolean p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->checked:Z

    .line 379
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->image:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->checked:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->sel_resId:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->nor_resId:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 395
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->rootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setText(I)V
    .locals 1

    .line 387
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->text:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 391
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->text:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
