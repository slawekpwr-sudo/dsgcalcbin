.class public Lcom/yanhua/femv2/ui/dlg/Input2Dlg;
.super Landroid/app/Dialog;
.source "Input2Dlg.java"


# static fields
.field public static final CANCEL_POSITION:I = 0x0

.field public static final OK_POSITION:I = 0x1


# instance fields
.field protected mContentView:Landroid/view/View;

.field protected mContext:Landroid/content/Context;

.field protected mDefFirstValue:Ljava/lang/String;

.field protected mDefSecondValue:Ljava/lang/String;

.field protected mFirstEditText:Landroid/widget/EditText;

.field protected mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

.field protected mSecondEditText:Landroid/widget/EditText;

.field protected mTitle:Ljava/lang/String;

.field protected maxAddrValueStr:Ljava/lang/String;

.field protected minAddrValueStr:Ljava/lang/String;

.field protected textWatcher:Landroid/text/TextWatcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->textWatcher:Landroid/text/TextWatcher;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 44
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->textWatcher:Landroid/text/TextWatcher;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 87
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 44
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->textWatcher:Landroid/text/TextWatcher;

    .line 88
    invoke-virtual {p0, p7}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->setCancelable(Z)V

    .line 90
    iput-object p8, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 91
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mContext:Landroid/content/Context;

    .line 92
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mTitle:Ljava/lang/String;

    .line 93
    iput-object p5, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->minAddrValueStr:Ljava/lang/String;

    .line 94
    iput-object p6, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->maxAddrValueStr:Ljava/lang/String;

    .line 95
    iput-object p3, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mDefFirstValue:Ljava/lang/String;

    .line 96
    iput-object p4, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mDefSecondValue:Ljava/lang/String;

    .line 97
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->init()V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 44
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->textWatcher:Landroid/text/TextWatcher;

    return-void
.end method


# virtual methods
.method protected cancelTap()V
    .locals 2

    .line 157
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 159
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 161
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 162
    invoke-interface {v0, p0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method

.method public getFirstInputValue()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSecondInputValue()Ljava/lang/String;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected hiddenKeyboard()V
    .locals 3

    .line 183
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mContext:Landroid/content/Context;

    const-string v1, "input_method"

    .line 184
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x0

    .line 186
    :try_start_1
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 187
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->clearFocus()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 190
    :catch_0
    :try_start_2
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_1
    move-exception v0

    .line 194
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :catch_2
    :goto_0
    return-void
.end method

.method protected init()V
    .locals 7

    .line 101
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 102
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mContentView:Landroid/view/View;

    const v1, 0x7f0904ae

    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090263

    .line 104
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->minAddrValueStr:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const v5, 0x7f100233

    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090255

    .line 105
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mContext:Landroid/content/Context;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->maxAddrValueStr:Ljava/lang/String;

    aput-object v4, v3, v6

    const v4, 0x7f100230

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090167

    .line 106
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    .line 107
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mDefFirstValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090401

    .line 108
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    .line 109
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mDefSecondValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090292

    .line 110
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0900aa

    .line 116
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    new-instance v2, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$4;-><init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 134
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->setContentView(Landroid/view/View;)V

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->setEditTextChangedListener(Landroid/widget/EditText;)V

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->setEditTextChangedListener(Landroid/widget/EditText;)V

    .line 139
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 142
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 144
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez v1, :cond_1

    return-void

    .line 147
    :cond_1
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 149
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 150
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3fe3333333333333L    # 0.6

    mul-double v2, v2, v4

    double-to-int v2, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    .line 151
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 152
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method protected okTap()V
    .locals 2

    .line 166
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 168
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 170
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 171
    invoke-interface {v0, p0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method

.method protected setEditTextChangedListener(Landroid/widget/EditText;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
