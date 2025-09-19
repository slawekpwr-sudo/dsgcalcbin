.class public Lcom/yanhua/femv2/ui/CustomProgressDialog;
.super Landroid/app/Dialog;
.source "CustomProgressDialog.java"


# static fields
.field private static customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 29
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->context:Landroid/content/Context;

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->context:Landroid/content/Context;

    return-void
.end method

.method public static createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 2

    .line 38
    new-instance v0, Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const v1, 0x7f1100cc

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;-><init>(Landroid/content/Context;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 39
    sget-object p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const v0, 0x7f0c0072

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setContentView(I)V

    .line 40
    sget-object p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const/16 v0, 0x11

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 42
    sget-object p0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p0
.end method


# virtual methods
.method public dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 1

    const v0, 0x7f090243

    if-eqz p1, :cond_0

    .line 86
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 89
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 93
    :goto_0
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 47
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090243

    .line 51
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 52
    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 53
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void
.end method

.method public setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 2

    .line 75
    sget-object v0, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const v1, 0x7f0901c3

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p1
.end method

.method public setTitile(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 0

    .line 64
    sget-object p1, Lcom/yanhua/femv2/ui/CustomProgressDialog;->customProgressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p1
.end method
