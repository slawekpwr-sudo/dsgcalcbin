.class public Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;
.super Landroid/app/Dialog;
.source "IconTitleDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnNegativeClickListener;,
        Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnCheckClickListener;,
        Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;,
        Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    }
.end annotation


# instance fields
.field private isTvContentShow:Z

.field private mCheckClickListener:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnCheckClickListener;

.field private mClose:Landroid/widget/TextView;

.field private mPositiveListener:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

.field private mTitle:Ljava/lang/String;

.field private mTvContent:Landroid/widget/TextView;

.field private mTvTitleName:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private positiveText:Ljava/lang/String;

.field private sureTextColor:I

.field private titleTextColor:I

.field private tvContentText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f110212

    .line 37
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    return-object p1
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->positiveText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->titleTextColor:I

    return p1
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->sureTextColor:I

    return p1
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->tvContentText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->isTvContentShow:Z

    return p1
.end method

.method private show(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)V
    .locals 3

    .line 62
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->titleTextColor:I

    if-lez v0, :cond_0

    .line 63
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvTitleName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->titleTextColor:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 65
    :cond_0
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->sureTextColor:I

    if-lez v0, :cond_1

    .line 66
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mClose:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->sureTextColor:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 67
    :cond_1
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTypeface:Landroid/graphics/Typeface;

    if-eqz v0, :cond_2

    .line 68
    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mClose:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 69
    :cond_2
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 70
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvTitleName:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    :cond_3
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->positiveText:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 73
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mClose:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->positiveText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    :cond_4
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->tvContentText:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvContent:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->tvContentText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    :cond_5
    iget-boolean v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->isTvContentShow:Z

    if-eqz v0, :cond_6

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvContent:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 81
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvContent:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 83
    :goto_0
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mClose:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;-><init>(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 1

    .line 57
    invoke-super {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 42
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00d1

    .line 43
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->setContentView(I)V

    const p1, 0x7f0904d0

    .line 44
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvTitleName:Landroid/widget/TextView;

    const p1, 0x7f0904c7

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mTvContent:Landroid/widget/TextView;

    const p1, 0x7f0904c5

    .line 46
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->mClose:Landroid/widget/TextView;

    return-void
.end method

.method public show()V
    .locals 0

    .line 51
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 52
    invoke-direct {p0, p0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->show(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)V

    return-void
.end method
