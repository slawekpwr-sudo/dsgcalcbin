.class public Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;
.super Landroid/app/Dialog;
.source "CheckBoxDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;,
        Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;,
        Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;,
        Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    }
.end annotation


# instance fields
.field private cancelTextColor:I

.field private cancelTextSize:I

.field private checkBox:Landroid/widget/CheckBox;

.field private isCheckShow:Z

.field private isCheckboxShow:Z

.field private isTvContentShow:Z

.field private mCheckClickListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;

.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;

.field private mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;

.field private mTitle:Ljava/lang/String;

.field private mTvCancel:Landroid/widget/TextView;

.field private mTvContent:Landroid/widget/TextView;

.field private mTvSure:Landroid/widget/TextView;

.field private mTvTitleName:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private negativeText:Ljava/lang/String;

.field private positiveText:Ljava/lang/String;

.field private sureTextColor:I

.field private sureTextSize:I

.field private titleGong:Z

.field private titleTextColor:I

.field private titleTextSize:I

.field private tvContentText:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f110212

    .line 55
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleGong:Z

    .line 41
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckShow:Z

    .line 42
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckboxShow:Z

    .line 47
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$1;-><init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->sureTextColor:I

    return p1
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->cancelTextSize:I

    return p1
.end method

.method static synthetic access$1202(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleTextSize:I

    return p1
.end method

.method static synthetic access$1302(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->sureTextSize:I

    return p1
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->tvContentText:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic access$1502(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isTvContentShow:Z

    return p1
.end method

.method static synthetic access$1602(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckboxShow:Z

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mCheckClickListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mCheckClickListener:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;

    return-object p1
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckShow:Z

    return p1
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->positiveText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->negativeText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$702(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleGong:Z

    return p1
.end method

.method static synthetic access$802(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->cancelTextColor:I

    return p1
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I
    .locals 0

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleTextColor:I

    return p1
.end method

.method private show(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
    .locals 4

    .line 82
    iget-boolean v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleGong:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvTitleName:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    :cond_0
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleTextColor:I

    if-lez v0, :cond_1

    .line 85
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvTitleName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleTextColor:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    :cond_1
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->titleTextSize:I

    if-lez v0, :cond_2

    .line 87
    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvTitleName:Landroid/widget/TextView;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    :cond_2
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->cancelTextSize:I

    if-lez v0, :cond_3

    .line 89
    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvCancel:Landroid/widget/TextView;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    :cond_3
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->cancelTextColor:I

    if-lez v0, :cond_4

    .line 91
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvCancel:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->cancelTextColor:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    :cond_4
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->sureTextSize:I

    if-lez v0, :cond_5

    .line 93
    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    :cond_5
    iget v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->sureTextColor:I

    if-lez v0, :cond_6

    .line 95
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->sureTextColor:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    :cond_6
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTypeface:Landroid/graphics/Typeface;

    if-eqz v0, :cond_7

    .line 97
    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 98
    :cond_7
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 99
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvTitleName:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    :cond_8
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvCancel:Landroid/widget/TextView;

    new-instance v2, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;-><init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->negativeText:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 109
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvCancel:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->negativeText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    :cond_9
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    new-instance v2, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$3;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$3;-><init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->positiveText:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 120
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->positiveText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    :cond_a
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->tvContentText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_b

    .line 123
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    :cond_b
    iget-boolean p1, p1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isTvContentShow:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_c

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 128
    :cond_c
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 130
    :goto_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckShow:Z

    if-eqz p1, :cond_d

    .line 131
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_1

    .line 133
    :cond_d
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 136
    :goto_1
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isCheckboxShow:Z

    if-eqz p1, :cond_e

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 139
    :cond_e
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 141
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$4;-><init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 60
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00cf

    .line 61
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->setContentView(I)V

    const p1, 0x7f0904d0

    .line 62
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvTitleName:Landroid/widget/TextView;

    const p1, 0x7f0904c7

    .line 63
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvContent:Landroid/widget/TextView;

    const p1, 0x7f0904c4

    .line 64
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvCancel:Landroid/widget/TextView;

    const p1, 0x7f0904ce

    .line 65
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->mTvSure:Landroid/widget/TextView;

    const p1, 0x7f0900b6

    .line 66
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->checkBox:Landroid/widget/CheckBox;

    return-void
.end method

.method public show()V
    .locals 0

    .line 71
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 72
    invoke-direct {p0, p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    return-void
.end method
