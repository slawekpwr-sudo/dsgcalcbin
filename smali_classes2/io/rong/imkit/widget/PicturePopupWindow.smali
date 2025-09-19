.class public Lio/rong/imkit/widget/PicturePopupWindow;
.super Landroid/widget/PopupWindow;
.source "PicturePopupWindow.java"


# instance fields
.field private btn_cancel:Landroid/widget/Button;

.field private btn_save_pic:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .locals 3

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const-string v0, "layout_inflater"

    .line 25
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 26
    sget v1, Lio/rong/imkit/R$layout;->rc_pic_popup_window:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 27
    new-instance v1, Lio/rong/imkit/widget/PicturePopupWindow$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/widget/PicturePopupWindow$1;-><init>(Lio/rong/imkit/widget/PicturePopupWindow;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    sget v1, Lio/rong/imkit/R$id;->rc_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lio/rong/imkit/widget/PicturePopupWindow;->btn_save_pic:Landroid/widget/Button;

    .line 35
    iget-object v1, p0, Lio/rong/imkit/widget/PicturePopupWindow;->btn_save_pic:Landroid/widget/Button;

    new-instance v2, Lio/rong/imkit/widget/PicturePopupWindow$2;

    invoke-direct {v2, p0, p1, p2}, Lio/rong/imkit/widget/PicturePopupWindow$2;-><init>(Lio/rong/imkit/widget/PicturePopupWindow;Landroid/content/Context;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    sget p1, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lio/rong/imkit/widget/PicturePopupWindow;->btn_cancel:Landroid/widget/Button;

    .line 57
    iget-object p1, p0, Lio/rong/imkit/widget/PicturePopupWindow;->btn_cancel:Landroid/widget/Button;

    new-instance p2, Lio/rong/imkit/widget/PicturePopupWindow$3;

    invoke-direct {p2, p0}, Lio/rong/imkit/widget/PicturePopupWindow$3;-><init>(Lio/rong/imkit/widget/PicturePopupWindow;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/PicturePopupWindow;->setContentView(Landroid/view/View;)V

    const/4 p1, -0x1

    .line 64
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/PicturePopupWindow;->setWidth(I)V

    const/4 p1, -0x2

    .line 65
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/PicturePopupWindow;->setHeight(I)V

    const/4 p1, 0x1

    .line 66
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/PicturePopupWindow;->setFocusable(Z)V

    .line 67
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/high16 p2, -0x50000000

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 68
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/PicturePopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
