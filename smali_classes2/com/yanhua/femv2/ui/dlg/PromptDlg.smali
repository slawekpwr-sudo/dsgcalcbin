.class public Lcom/yanhua/femv2/ui/dlg/PromptDlg;
.super Landroid/app/Dialog;
.source "PromptDlg.java"


# static fields
.field private static final DEF_THEME_RES_ID:I = 0x7f1100cb


# instance fields
.field private mBtSplitView:Landroid/view/View;

.field private mContext:Landroid/content/Context;

.field private mLeftButton:Landroid/widget/TextView;

.field private mLeftButtonText:Ljava/lang/String;

.field private mMessage:Ljava/lang/String;

.field private mMsgCopyable:Z

.field private mMsgView:Landroid/widget/TextView;

.field private mRightButton:Landroid/widget/TextView;

.field private mRightButtonText:Ljava/lang/String;

.field private mTitle:Ljava/lang/String;

.field private mTitleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgCopyable:Z

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mContext:Landroid/content/Context;

    .line 36
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const-string p2, ""

    .line 21
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 25
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgCopyable:Z

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mContext:Landroid/content/Context;

    .line 42
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const-string p2, ""

    .line 21
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 25
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgCopyable:Z

    .line 48
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mContext:Landroid/content/Context;

    .line 49
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->init()V

    return-void
.end method

.method public static GetPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 2

    .line 201
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    const v1, 0x7f1100cb

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;-><init>(Landroid/content/Context;I)V

    .line 202
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 203
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 204
    invoke-virtual {p0, p5}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessageCopyable(Z)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 205
    invoke-virtual {p0, p6}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setCancelable(Z)V

    if-eqz p3, :cond_0

    .line 207
    invoke-virtual {v0, p3, p7}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setLeftButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    :cond_0
    if-eqz p4, :cond_1

    .line 209
    invoke-virtual {v0, p4, p8}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setRightButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    :cond_1
    return-object v0
.end method

.method private init()V
    .locals 5

    .line 53
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c017b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ac

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitleView:Landroid/widget/TextView;

    const v1, 0x7f0904a5

    .line 55
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgView:Landroid/widget/TextView;

    const v1, 0x7f09008e

    .line 56
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mBtSplitView:Landroid/view/View;

    const v1, 0x7f09022b

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    const v1, 0x7f0903d8

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    .line 59
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitleView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_0

    .line 62
    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 65
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 67
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 68
    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 71
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 74
    :goto_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mBtSplitView:Landroid/view/View;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 76
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgView:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgCopyable:Z

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 85
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public static showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 8

    .line 148
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f100004

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v2 .. v7}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    return-object p0
.end method

.method public static showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 153
    invoke-static/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    return-object p0
.end method

.method public static showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 2

    .line 183
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    const v1, 0x7f1100cb

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;-><init>(Landroid/content/Context;I)V

    .line 184
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 185
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 186
    invoke-virtual {p0, p5}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessageCopyable(Z)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 187
    invoke-virtual {p0, p6}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setCancelable(Z)V

    if-eqz p3, :cond_0

    .line 189
    invoke-virtual {v0, p3, p7}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setLeftButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    :cond_0
    if-eqz p4, :cond_1

    .line 191
    invoke-virtual {v0, p4, p8}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setRightButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    .line 192
    :cond_1
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->show()V

    return-object v0
.end method

.method public static showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 2

    .line 157
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    const v1, 0x7f1100cb

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;-><init>(Landroid/content/Context;I)V

    .line 158
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 159
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 160
    invoke-virtual {p0, p4}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessageCopyable(Z)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    new-instance p1, Lcom/yanhua/femv2/ui/dlg/PromptDlg$3;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V

    .line 161
    invoke-virtual {p0, p3, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setRightButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    .line 167
    invoke-virtual {p0, p5}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setCancelable(Z)V

    .line 168
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->show()V

    return-object v0
.end method

.method public static showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 9

    const/4 v4, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 175
    invoke-static/range {v0 .. v8}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public setLeftButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 1

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p2, :cond_0

    .line 108
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/PromptDlg$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V

    .line 115
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mBtSplitView:Landroid/view/View;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 1

    .line 96
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    .line 97
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setMessageCopyable(Z)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 1

    .line 141
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgCopyable:Z

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    :cond_0
    return-object p0
.end method

.method public setRightButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 1

    .line 122
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p2, :cond_0

    .line 127
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/PromptDlg$2;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mBtSplitView:Landroid/view/View;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mLeftButtonText:Ljava/lang/String;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mRightButtonText:Ljava/lang/String;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
    .locals 1

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    .line 90
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method
