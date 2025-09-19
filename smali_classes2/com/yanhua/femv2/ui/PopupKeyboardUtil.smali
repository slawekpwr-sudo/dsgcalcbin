.class public Lcom/yanhua/femv2/ui/PopupKeyboardUtil;
.super Ljava/lang/Object;
.source "PopupKeyboardUtil.java"


# instance fields
.field private editText1:Landroid/widget/EditText;

.field private keyboard:Landroid/inputmethodservice/Keyboard;

.field private keyboardView:Landroid/inputmethodservice/KeyboardView;

.field private listener2:Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;

.field private mActivity:Landroid/app/Activity;

.field private mAdapter:Landroid/widget/BaseAdapter;

.field private mKeyboardView:Landroid/view/View;

.field onFocusChangeListener1:Landroid/view/View$OnFocusChangeListener;

.field viewContainer:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;-><init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->onFocusChangeListener1:Landroid/view/View$OnFocusChangeListener;

    .line 161
    new-instance v0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;-><init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->listener2:Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mActivity:Landroid/app/Activity;

    .line 47
    new-instance v0, Landroid/inputmethodservice/Keyboard;

    const v1, 0x7f130003

    invoke-direct {v0, p1, v1}, Landroid/inputmethodservice/Keyboard;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboard:Landroid/inputmethodservice/Keyboard;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/BaseAdapter;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;-><init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->onFocusChangeListener1:Landroid/view/View$OnFocusChangeListener;

    .line 161
    new-instance v0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;-><init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->listener2:Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mActivity:Landroid/app/Activity;

    .line 52
    new-instance v0, Landroid/inputmethodservice/Keyboard;

    const v1, 0x7f130003

    invoke-direct {v0, p1, v1}, Landroid/inputmethodservice/Keyboard;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboard:Landroid/inputmethodservice/Keyboard;

    .line 53
    iput-object p2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mAdapter:Landroid/widget/BaseAdapter;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)Landroid/widget/EditText;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->editText1:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;ILandroid/widget/EditText;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyCode_delect(ILandroid/widget/EditText;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)Landroid/inputmethodservice/KeyboardView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    return-object p0
.end method

.method public static hideSystemSofeKeyboard(Landroid/widget/EditText;)V
    .locals 6

    .line 140
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_0

    .line 143
    :try_start_0
    const-class v0, Landroid/widget/EditText;

    const-string v2, "setShowSoftInputOnFocus"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 145
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 146
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    .line 147
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 154
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 152
    invoke-virtual {p0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p0

    .line 150
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    .line 157
    :cond_0
    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setInputType(I)V

    :goto_0
    return-void
.end method

.method private keyCode_delect(ILandroid/widget/EditText;)V
    .locals 5

    .line 207
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 208
    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    const/4 v2, -0x5

    if-ne p1, v2, :cond_0

    .line 210
    invoke-virtual {p2}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 211
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    if-lez v1, :cond_8

    add-int/lit8 p1, v1, -0x1

    .line 213
    invoke-interface {v0, p1, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    goto/16 :goto_1

    :cond_0
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p1, v2, :cond_3

    if-gtz v1, :cond_1

    return-void

    .line 223
    :cond_1
    rem-int/lit8 p1, v1, 0x5

    if-eqz p1, :cond_2

    add-int/lit8 p1, v1, -0x1

    .line 227
    invoke-virtual {p2, p1, v1}, Landroid/widget/EditText;->setSelection(II)V

    goto :goto_0

    :cond_2
    add-int/lit8 p1, v1, -0x2

    sub-int/2addr v1, v3

    .line 230
    invoke-virtual {p2, p1, v1}, Landroid/widget/EditText;->setSelection(II)V

    .line 232
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mAdapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_8

    .line 233
    instance-of p1, p1, Lcom/yanhua/femv2/adapter/HexAdapter;

    goto/16 :goto_1

    :cond_3
    const/4 v2, -0x2

    if-ne p1, v2, :cond_5

    .line 240
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result p1

    sub-int/2addr p1, v3

    if-lt v1, p1, :cond_4

    return-void

    :cond_4
    add-int/lit8 p1, v1, 0x1

    add-int/lit8 v1, v1, 0x2

    .line 243
    invoke-virtual {p2, p1, v1}, Landroid/widget/EditText;->setSelection(II)V

    .line 244
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mAdapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_8

    .line 245
    instance-of p1, p1, Lcom/yanhua/femv2/adapter/HexAdapter;

    goto :goto_1

    :cond_5
    const/4 v2, -0x3

    if-ne p1, v2, :cond_6

    .line 250
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->hideSoftKeyboard()V

    goto :goto_1

    .line 252
    :cond_6
    instance-of v2, p2, Lcom/yanhua/femv2/ui/SimpleEditor;

    if-eqz v2, :cond_7

    .line 253
    move-object v2, p2

    check-cast v2, Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/SimpleEditor;->isEditable()Z

    move-result v2

    if-nez v2, :cond_7

    .line 255
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->hideSoftKeyboard()V

    return-void

    .line 259
    :cond_7
    invoke-virtual {p2}, Landroid/widget/EditText;->hasFocus()Z

    move-result v2

    if-eqz v2, :cond_8

    add-int/lit8 v2, v1, 0x1

    .line 260
    invoke-interface {v0, v1, v2}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    int-to-char p1, p1

    .line 261
    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 262
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    const/high16 v4, -0x10000

    invoke-direct {p1, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v4, 0x21

    .line 263
    invoke-interface {v0, p1, v1, v2, v4}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 264
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mAdapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_8

    .line 265
    instance-of p1, p1, Lcom/yanhua/femv2/adapter/HexAdapter;

    if-eqz p1, :cond_8

    .line 266
    invoke-virtual {p2}, Landroid/widget/EditText;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 267
    iget-object p2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mAdapter:Landroid/widget/BaseAdapter;

    check-cast p2, Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {p2}, Lcom/yanhua/femv2/adapter/HexAdapter;->getDatas()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/HexMode;

    .line 268
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/HexMode;->getIsChange()Ljava/util/Map;

    move-result-object p1

    .line 269
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_1
    return-void
.end method


# virtual methods
.method public attachTo(Landroid/widget/EditText;Z)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->editText1:Landroid/widget/EditText;

    .line 58
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->editText1:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->hideSystemSofeKeyboard(Landroid/widget/EditText;)V

    .line 59
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->setAutoShowOnFocs(Z)V

    return-void
.end method

.method public declared-synchronized hideSoftKeyboard()V
    .locals 2

    monitor-enter p0

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 118
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isShowing()Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 125
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 126
    monitor-exit p0

    return v0

    .line 127
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 129
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 130
    monitor-exit p0

    return v0

    :goto_0
    monitor-exit p0

    throw v0
.end method

.method public setAutoShowOnFocs(Z)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->editText1:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 66
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->onFocusChangeListener1:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 68
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :goto_0
    return-void
.end method

.method public declared-synchronized showSoftKeyboard()V
    .locals 5

    monitor-enter p0

    .line 86
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mKeyboardView:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    if-nez v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00cd

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 91
    iget-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    const v3, 0x7f090211

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/inputmethodservice/KeyboardView;

    .line 92
    iput-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    .line 93
    iget-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboard:Landroid/inputmethodservice/Keyboard;

    invoke-virtual {v2, v3}, Landroid/inputmethodservice/KeyboardView;->setKeyboard(Landroid/inputmethodservice/Keyboard;)V

    .line 94
    iget-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/inputmethodservice/KeyboardView;->setEnabled(Z)V

    .line 95
    iget-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    invoke-virtual {v2, v1}, Landroid/inputmethodservice/KeyboardView;->setPreviewEnabled(Z)V

    .line 96
    iget-object v2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->keyboardView:Landroid/inputmethodservice/KeyboardView;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->listener2:Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;

    invoke-virtual {v2, v3}, Landroid/inputmethodservice/KeyboardView;->setOnKeyboardActionListener(Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;)V

    .line 98
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x50

    .line 100
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 101
    iget-object v3, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    .line 102
    iget-object v3, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->viewContainer:Landroid/view/View;

    invoke-virtual {v0, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->mKeyboardView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 107
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method
