.class public Lcom/yanhua/femv2/ui/indicator/CircleIndicator;
.super Landroid/app/Dialog;
.source "CircleIndicator.java"


# static fields
.field private static final DEF_STYLE:I = 0x7f1100cc


# instance fields
.field private anim:Landroid/graphics/drawable/AnimationDrawable;

.field private contentView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100cc

    .line 28
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 33
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->init(Landroid/content/Context;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 39
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->init(Landroid/content/Context;)V

    return-void
.end method

.method private dismissAnim()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->anim:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->anim:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_0
    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c006b

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->contentView:Landroid/view/View;

    .line 44
    iget-object p1, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->contentView:Landroid/view/View;

    const v0, 0x7f090243

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 45
    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->anim:Landroid/graphics/drawable/AnimationDrawable;

    .line 46
    iget-object p1, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->contentView:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 0

    .line 65
    invoke-super {p0}, Landroid/app/Dialog;->cancel()V

    .line 66
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->dismissAnim()V

    return-void
.end method

.method public dismiss()V
    .locals 0

    .line 59
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 60
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->dismissAnim()V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    .line 82
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->contentView:Landroid/view/View;

    const v1, 0x7f09026c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 84
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public show()V
    .locals 1

    .line 51
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->anim:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->anim:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_1
    :goto_0
    return-void
.end method
