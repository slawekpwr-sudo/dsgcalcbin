.class public Lio/rong/imkit/utilities/PromptPopupDialog;
.super Landroid/app/AlertDialog;
.source "PromptPopupDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mLayoutResId:I

.field private mMessage:Ljava/lang/String;

.field private mPositiveButton:Ljava/lang/String;

.field private mPromptButtonClickedListener:Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;

.field private mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 50
    iput-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mContext:Landroid/content/Context;

    .line 51
    iput-object p2, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 41
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 42
    sget v0, Lio/rong/imkit/R$layout;->rc_dialog_popup_prompt:I

    iput v0, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mLayoutResId:I

    .line 43
    iput-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mContext:Landroid/content/Context;

    .line 44
    iput-object p2, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mTitle:Ljava/lang/String;

    .line 45
    iput-object p3, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/utilities/PromptPopupDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    iput-object p4, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mPositiveButton:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/utilities/PromptPopupDialog;)Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;
    .locals 0

    .line 14
    iget-object p0, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mPromptButtonClickedListener:Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;

    return-object p0
.end method

.method private gePopupWidth()I
    .locals 2

    .line 110
    iget-object v0, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$dimen;->rc_popup_dialog_distance_to_edge:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 111
    invoke-direct {p0}, Lio/rong/imkit/utilities/PromptPopupDialog;->getScreenWidth()I

    move-result v1

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    return v1
.end method

.method private getScreenWidth()I
    .locals 2

    .line 115
    iget-object v0, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    return v0
.end method

.method public static newInstance(Landroid/content/Context;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;
    .locals 1

    .line 28
    new-instance v0, Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-direct {v0, p0, p1}, Lio/rong/imkit/utilities/PromptPopupDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;
    .locals 1

    .line 24
    new-instance v0, Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-direct {v0, p0, p1, p2}, Lio/rong/imkit/utilities/PromptPopupDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;
    .locals 1

    .line 32
    new-instance v0, Lio/rong/imkit/utilities/PromptPopupDialog;

    invoke-direct {v0, p0, p1, p2, p3}, Lio/rong/imkit/utilities/PromptPopupDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method protected onStart()V
    .locals 6

    .line 56
    invoke-super {p0}, Landroid/app/AlertDialog;->onStart()V

    .line 57
    iget-object v0, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mContext:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 58
    iget v1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mLayoutResId:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 59
    sget v1, Lio/rong/imkit/R$id;->popup_dialog_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 60
    sget v2, Lio/rong/imkit/R$id;->popup_dialog_message:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 61
    sget v3, Lio/rong/imkit/R$id;->popup_dialog_button_ok:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 62
    sget v4, Lio/rong/imkit/R$id;->popup_dialog_button_cancel:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 63
    new-instance v5, Lio/rong/imkit/utilities/PromptPopupDialog$1;

    invoke-direct {v5, p0}, Lio/rong/imkit/utilities/PromptPopupDialog$1;-><init>(Lio/rong/imkit/utilities/PromptPopupDialog;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    new-instance v5, Lio/rong/imkit/utilities/PromptPopupDialog$2;

    invoke-direct {v5, p0}, Lio/rong/imkit/utilities/PromptPopupDialog$2;-><init>(Lio/rong/imkit/utilities/PromptPopupDialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object v4, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mTitle:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 79
    iget-object v4, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    .line 80
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mPositiveButton:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 83
    iget-object v1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mPositiveButton:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mMessage:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    invoke-virtual {p0, v0}, Lio/rong/imkit/utilities/PromptPopupDialog;->setContentView(Landroid/view/View;)V

    .line 89
    invoke-virtual {p0}, Lio/rong/imkit/utilities/PromptPopupDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 90
    invoke-direct {p0}, Lio/rong/imkit/utilities/PromptPopupDialog;->gePopupWidth()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 91
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 92
    invoke-virtual {p0}, Lio/rong/imkit/utilities/PromptPopupDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setLayoutRes(I)Lio/rong/imkit/utilities/PromptPopupDialog;
    .locals 0

    .line 101
    iput p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mLayoutResId:I

    return-object p0
.end method

.method public setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;
    .locals 0

    .line 96
    iput-object p1, p0, Lio/rong/imkit/utilities/PromptPopupDialog;->mPromptButtonClickedListener:Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;

    return-object p0
.end method
