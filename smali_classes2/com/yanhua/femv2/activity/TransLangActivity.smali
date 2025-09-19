.class public Lcom/yanhua/femv2/activity/TransLangActivity;
.super Landroid/app/Activity;
.source "TransLangActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/common/INetStateInterface;


# static fields
.field private static final LAST_DES_INDEX_KEY:Ljava/lang/String; = "last_des_index_key"

.field private static final SEND_A:I = 0x0

.field private static final SEND_AB:I = 0x2

.field private static final SEND_B:I = 0x1

.field private static final TAG:Ljava/lang/String;

.field public static final TRANS_ARG_MSG:Ljava/lang/String; = "trans_arg_msg"

.field public static final TRANS_ARG_TAG_ID:Ljava/lang/String; = "trans_arg_tag_id"


# instance fields
.field private currentFocusEdit:Landroid/widget/EditText;

.field private editTextA:Landroid/widget/EditText;

.field private editTextB:Landroid/widget/EditText;

.field private editTextDes:Landroid/widget/EditText;

.field private isNetAvailable:Z

.field private isTransfing:Z

.field private lastAIndex:I

.field private lastBIndex:I

.field private mDlg:Landroid/app/Dialog;

.field private mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

.field private netStateText:Landroid/widget/TextView;

.field private tagId:Ljava/lang/String;

.field private textViewA:Landroid/widget/TextView;

.field private textViewB:Landroid/widget/TextView;

.field private translateInfo:Lcom/youdao/sdk/ydtranslate/Translate;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/TransLangActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/TransLangActivity;Landroid/widget/EditText;)Landroid/widget/EditText;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->currentFocusEdit:Landroid/widget/EditText;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/EditText;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mDlg:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/activity/TransLangActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mDlg:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/EditText;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextDes:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->translateInfo:Lcom/youdao/sdk/ydtranslate/Translate;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->netStateText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/EditText;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/bigkoo/pickerview/view/OptionsPickerView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/TransLangActivity;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastAIndex:I

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/TransLangActivity;I)I
    .locals 0

    .line 32
    iput p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastAIndex:I

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/TransLangActivity;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    return p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/activity/TransLangActivity;I)I
    .locals 0

    .line 32
    iput p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getLangAText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewA:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getLangBText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewB:Landroid/widget/TextView;

    return-object p0
.end method

.method private dismissDlg()V
    .locals 1

    .line 314
    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$8;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private exeTransLanguage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "\u81ea\u52a8"

    .line 323
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->exeTransLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private exeTransLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 326
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->showLoadingDlg()V

    .line 327
    invoke-static {p1, p2, p3}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 328
    sget-object p2, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->translateInfo:Lcom/youdao/sdk/ydtranslate/Translate;

    .line 329
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->dismissDlg()V

    .line 330
    new-instance p2, Lcom/yanhua/femv2/activity/TransLangActivity$9;

    invoke-direct {p2, p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity$9;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getLangAText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 280
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    const v0, 0x7f1001fe

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 282
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getLangBText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 285
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    const v0, 0x7f1001ff

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 287
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getSrcTransViewContent(I)Ljava/lang/String;
    .locals 3

    .line 356
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 358
    sget-object v0, Lcom/yanhua/femv2/activity/TransLangActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setContent:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, ""

    return-object p1
.end method

.method private hiddenKeyboard()V
    .locals 3

    .line 364
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->currentFocusEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    const-string v0, "input_method"

    .line 365
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 366
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 367
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 368
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 373
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private initPickView()V
    .locals 4

    .line 235
    :try_start_0
    new-instance v0, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    new-instance v1, Lcom/yanhua/femv2/activity/TransLangActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$5;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/listener/OnOptionsSelectListener;)V

    new-instance v1, Lcom/yanhua/femv2/activity/TransLangActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$4;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    .line 246
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->setOptionsSelectChangeListener(Lcom/bigkoo/pickerview/listener/OnOptionsSelectChangeListener;)Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    move-result-object v0

    const v1, 0x7f0c00f1

    new-instance v2, Lcom/yanhua/femv2/activity/TransLangActivity$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$3;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    .line 261
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->build()Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    .line 270
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v1

    .line 271
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    .line 270
    invoke-virtual {v0, v1, v2, v3}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setNPicker(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 273
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 276
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    iget v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastAIndex:I

    iget v2, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setSelectOptions(II)V

    return-void
.end method

.method private showLoadingDlg()V
    .locals 1

    .line 302
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->dismissDlg()V

    .line 303
    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$7;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showNetErrorDlg()V
    .locals 1

    .line 290
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->dismissDlg()V

    .line 291
    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$6;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showSelectLanguageView()V
    .locals 1

    .line 212
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->hiddenKeyboard()V

    .line 213
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 215
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private textLang2transLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x28

    .line 187
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private trans(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 227
    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f100560

    .line 228
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 231
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->exeTransLanguage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public clearA(Landroid/view/View;)V
    .locals 1

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 192
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public clearB(Landroid/view/View;)V
    .locals 1

    .line 195
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 196
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public goback(Landroid/view/View;)V
    .locals 0

    .line 200
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->finish()V

    return-void
.end method

.method public netConnected()V
    .locals 2

    .line 411
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->netStateText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 412
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    .line 399
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isNetAvailable:Z

    .line 400
    new-instance p1, Lcom/yanhua/femv2/activity/TransLangActivity$11;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$11;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public netDisconnected()V
    .locals 1

    .line 380
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isNetAvailable:Z

    .line 381
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isNetAvailable:Z

    if-nez v0, :cond_1

    .line 382
    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$10;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$10;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 391
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isTransfing:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isNetAvailable:Z

    if-nez v0, :cond_2

    .line 393
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->showNetErrorDlg()V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 64
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isTransfing:Z

    .line 65
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->isNetAvailable:Z

    .line 66
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->setResult(I)V

    .line 67
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v2, -0x1

    const-string v3, "last_des_index_key"

    invoke-virtual {v0, v3, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    .line 68
    iget v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    if-ne v2, v0, :cond_2

    .line 72
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v0

    if-ne v1, v0, :cond_1

    const-string v0, "\u4e2d\u6587"

    goto :goto_1

    :cond_1
    const-string v0, "\u82f1\u6587"

    .line 76
    :goto_1
    :try_start_0
    invoke-static {v0}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLangIndexFromLangName(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 79
    throw p1

    .line 82
    :cond_2
    :goto_2
    iget v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    .line 83
    iput p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastAIndex:I

    const v0, 0x7f0c0059

    .line 84
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->setContentView(I)V

    const v0, 0x7f090275

    .line 85
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->netStateText:Landroid/widget/TextView;

    .line 86
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_3

    .line 87
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->netStateText:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 89
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->netStateText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_3
    const p1, 0x7f090131

    .line 92
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    .line 93
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$1;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const p1, 0x7f090132

    .line 101
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    new-instance v0, Lcom/yanhua/femv2/activity/TransLangActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TransLangActivity$2;-><init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const p1, 0x7f090010

    .line 110
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewA:Landroid/widget/TextView;

    const p1, 0x7f09006b

    .line 111
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewB:Landroid/widget/TextView;

    .line 112
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewA:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewB:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getLangAText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->initPickView()V

    .line 115
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 116
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 117
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "trans_arg_msg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 118
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "trans_arg_tag_id"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->tagId:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextDes:Landroid/widget/EditText;

    .line 122
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->lastBIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->textLang2transLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->exeTransLanguage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public selectALanguage(Landroid/view/View;)V
    .locals 0

    .line 204
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->showSelectLanguageView()V

    return-void
.end method

.method public selectBLanguage(Landroid/view/View;)V
    .locals 0

    .line 208
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->showSelectLanguageView()V

    return-void
.end method

.method public send(I)V
    .locals 3

    const v0, 0x7f100564

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const-string p1, ""

    goto/16 :goto_1

    .line 147
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 148
    iget-object v2, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-array p1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 154
    iget-object v2, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    .line 155
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const-string v0, "%s\r\n%s"

    .line 154
    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    const p1, 0x7f100563

    .line 151
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 139
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 140
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 142
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 131
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 134
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 133
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 160
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_6

    .line 162
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    :cond_6
    const-string v1, "trans_arg_msg"

    .line 163
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->tagId:Ljava/lang/String;

    const-string v1, "trans_arg_tag_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 166
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->setResult(ILandroid/content/Intent;)V

    .line 167
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->finish()V

    return-void
.end method

.method public sendA(Landroid/view/View;)V
    .locals 0

    .line 171
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/TransLangActivity;->hiddenKeyboard()V

    .line 172
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 173
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f10040e

    .line 174
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 177
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->send(I)V

    return-void
.end method

.method public sendAB(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x2

    .line 183
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->send(I)V

    return-void
.end method

.method public sendB(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 180
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->send(I)V

    return-void
.end method

.method public transA2B(Landroid/view/View;)V
    .locals 1

    .line 219
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextDes:Landroid/widget/EditText;

    .line 220
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewB:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->textLang2transLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->trans(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public transB2A(Landroid/view/View;)V
    .locals 1

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextA:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextDes:Landroid/widget/EditText;

    .line 224
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->textViewA:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->textLang2transLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity;->editTextB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->trans(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
