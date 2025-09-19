.class public Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;
.super Landroid/app/Activity;
.source "ForgetPassworkActivity.java"


# static fields
.field public static final USER_NAME:Ljava/lang/String; = "user_name"

.field public static final ZONE_CODE:Ljava/lang/String; = "zone_code"


# instance fields
.field captchaEt:Landroid/widget/EditText;

.field private currentFocusView:Landroid/view/View;

.field devCodeRb:Landroid/widget/RadioButton;

.field devCodeTv:Landroid/widget/TextView;

.field private devReceiver:Landroid/content/BroadcastReceiver;

.field deviceName:Landroid/widget/TextView;

.field eyeImg:Landroid/widget/ImageView;

.field eyeImg1:Landroid/widget/ImageView;

.field getCodeTv:Landroid/widget/TextView;

.field isPasswordShown:Z

.field isPasswordShown1:Z

.field mContext:Landroid/content/Context;

.field mTimer:Landroid/os/CountDownTimer;

.field phoneNumberEt:Landroid/widget/EditText;

.field pswEt:Landroid/widget/EditText;

.field registerBtn:Landroid/widget/Button;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field surePswEt:Landroid/widget/EditText;

.field type:I

.field vCodeRb:Landroid/widget/RadioButton;

.field vCodeTv:Landroid/widget/TextView;

.field zoneTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 84
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->type:I

    .line 88
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->dismissProcessState()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->showProcessState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->currentFocusView:Landroid/view/View;

    return-object p1
.end method

.method private addEditTextFocusEvent()V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 435
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 436
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    return-void
.end method

.method private autoSetCodeType(Ljava/lang/String;)V
    .locals 2

    const-string v0, "+86"

    .line 327
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 328
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setEnabled(Z)V

    .line 329
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->codeTypeSMS(Landroid/view/View;)V

    goto :goto_0

    .line 331
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setEnabled(Z)V

    .line 332
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->codeTypeDev(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method private clearFocus()V
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->currentFocusView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 431
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    :cond_0
    return-void
.end method

.method private cutDowm()V
    .locals 7

    .line 396
    new-instance v6, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$5;

    const-wide/32 v2, 0xea60

    const-wide/16 v4, 0x3e8

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;JJ)V

    iput-object v6, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mTimer:Landroid/os/CountDownTimer;

    .line 408
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method private dismissProcessState()V
    .locals 1

    .line 420
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 421
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method private getAccount()Ljava/lang/String;
    .locals 3

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f100111

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 442
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "%s%s"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    :try_start_0
    const-string v0, "input_method"

    .line 456
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 459
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 460
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 462
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 466
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private registerFocusEvent(Landroid/widget/EditText;)V
    .locals 1

    .line 446
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 413
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 415
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 416
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 417
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 472
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public backgroundClick(Landroid/view/View;)V
    .locals 0

    .line 425
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->clearFocus()V

    .line 426
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->currentFocusView:Landroid/view/View;

    invoke-static {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method public codeTypeDev(Landroid/view/View;)V
    .locals 4

    .line 205
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 206
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 207
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    const/16 v1, 0xff

    const/16 v2, 0x37

    const/16 v3, 0x9b

    invoke-static {v1, v2, v3, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 208
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    invoke-virtual {p1}, Landroid/widget/RadioButton;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 209
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    invoke-static {v1, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setTextColor(I)V

    goto :goto_0

    .line 211
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const v1, -0x777778

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setTextColor(I)V

    :goto_0
    const/4 p1, 0x2

    .line 212
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->type:I

    const/4 p1, 0x0

    .line 213
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->backgroundClick(Landroid/view/View;)V

    .line 214
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 215
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    const v0, 0x7f100129

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public codeTypeSMS(Landroid/view/View;)V
    .locals 5

    .line 189
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 190
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    const/16 v2, 0xff

    const/16 v3, 0x37

    const/16 v4, 0x9b

    invoke-static {v2, v3, v4, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 192
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    invoke-static {v2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 193
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->type:I

    const/4 p1, 0x0

    .line 194
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->backgroundClick(Landroid/view/View;)V

    .line 195
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 196
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    const v0, 0x7f1001ea

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 v0, 0x23

    if-ne v0, p1, :cond_0

    const/4 p1, -0x1

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "country_zone_ret_key"

    .line 135
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    if-eqz p1, :cond_0

    .line 137
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    sget-object p3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "+%s"

    invoke-static {p3, p1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->autoSetCodeType(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 175
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->finish()V

    return-void
.end method

.method public onClickGetVCode(Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x0

    .line 219
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->backgroundClick(Landroid/view/View;)V

    .line 221
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 222
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001f0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 226
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0xf

    if-gt v0, v1, :cond_4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 v0, 0x6

    if-ge p1, v0, :cond_1

    goto :goto_1

    .line 230
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getAccount()Ljava/lang/String;

    move-result-object p1

    .line 231
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->type:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v1, v0, :cond_2

    .line 233
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getCodeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 234
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->cutDowm()V

    const v0, 0x7f1001a4

    .line 235
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->showProcessState(Ljava/lang/String;)V

    .line 236
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v3, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getForgetCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 252
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-nez v0, :cond_3

    .line 254
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f100072

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 257
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getCodeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 258
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->cutDowm()V

    const v0, 0x7f1001a5

    .line 259
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->showProcessState(Ljava/lang/String;)V

    .line 260
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    .line 227
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f10026c

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onClickOK(Landroid/view/View;)V
    .locals 5

    const/4 p1, 0x0

    .line 342
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->backgroundClick(Landroid/view/View;)V

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 344
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 345
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001f0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 348
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0xf

    if-gt v0, v1, :cond_7

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    goto/16 :goto_1

    .line 353
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 354
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    goto/16 :goto_0

    .line 358
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 359
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 360
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f10028b

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 363
    :cond_3
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 364
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 365
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001e9

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 368
    :cond_4
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 369
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f100006

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 372
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getAccount()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f1003de

    .line 373
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->showProcessState(Ljava/lang/String;)V

    .line 374
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v3

    .line 375
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;

    invoke-direct {v4, p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/CharSequence;)V

    .line 374
    invoke-virtual {v3, v2, v1, v0, v4}, Lcom/yanhua/rong_yun_server/RongYunServer;->resetLoginPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void

    .line 355
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001de

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 349
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f10026c

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onClickPswEye(Landroid/view/View;)V
    .locals 1

    .line 144
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown:Z

    .line 145
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown:Z

    if-eqz p1, :cond_0

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 149
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 150
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 152
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 153
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 154
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public onClickSurePswEye(Landroid/view/View;)V
    .locals 1

    .line 160
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown1:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown1:Z

    .line 161
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->isPasswordShown1:Z

    if-eqz p1, :cond_0

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 163
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg1:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 165
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg1:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 166
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 168
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 169
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public onCountyZone(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    .line 179
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->backgroundClick(Landroid/view/View;)V

    .line 180
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x23

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 109
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 110
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->setResult(I)V

    const p1, 0x7f0c0033

    .line 111
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->setContentView(I)V

    .line 112
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    .line 113
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerBtn:Landroid/widget/Button;

    const v0, 0x7f100539

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090047

    .line 115
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f100184

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->addEditTextFocusEvent()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 128
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 121
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "udp_dev_bind_event"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 123
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->autoSetCodeType(Ljava/lang/String;)V

    return-void
.end method
