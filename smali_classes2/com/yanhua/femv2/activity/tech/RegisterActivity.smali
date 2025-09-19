.class public Lcom/yanhua/femv2/activity/tech/RegisterActivity;
.super Landroid/app/Activity;
.source "RegisterActivity.java"


# static fields
.field private static final AUTH_DEV_ID:I = 0x1

.field private static final AUTH_DEV_VC:I = 0x2

.field private static final AUTH_NET_VC:I = 0x4

.field private static final AUTH_PHONE_VC:I = 0x3

.field public static final COUNTRY_ZONE_REQ_CODE:I = 0x23

.field public static final ENCRYPT_TYPE_DISABLE:I = 0x0

.field public static final ENCRYPT_TYPE_ENABLE:I = 0x1

.field public static final REG_TYPE_DEV:I = 0x2

.field public static final REG_TYPE_PHONE:I = 0x1

.field private static final TAG:Ljava/lang/String;


# instance fields
.field addressEt:Landroid/widget/EditText;

.field authList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field cDeviveTv:Landroid/widget/TextView;

.field callNameEt:Landroid/widget/EditText;

.field checkBox:Landroid/widget/CheckBox;

.field companyEt:Landroid/widget/EditText;

.field connectDeviceLayout:Landroid/widget/LinearLayout;

.field private countryZoneNo:Ljava/lang/String;

.field private currentFocusView:Landroid/view/View;

.field devIMEI:Landroid/widget/EditText;

.field devNameEt:Landroid/widget/EditText;

.field deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

.field eyeImg:Landroid/widget/ImageView;

.field eyeImg1:Landroid/widget/ImageView;

.field getvcodeTv:Landroid/widget/TextView;

.field imeiLayout:Landroid/widget/LinearLayout;

.field internetVerifyCodeImg:Landroid/widget/ImageView;

.field private isFirstIn:Z

.field isPasswordShown:Z

.field isPasswordShown1:Z

.field mContext:Landroid/content/Context;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field mTimer:Landroid/os/CountDownTimer;

.field mTimerDev:Landroid/os/CountDownTimer;

.field mailEt:Landroid/widget/EditText;

.field phoneCodeHelpLayout:Landroid/widget/LinearLayout;

.field phoneCodeSel:Landroid/widget/RadioButton;

.field phoneNumberEt:Landroid/widget/EditText;

.field pswEt:Landroid/widget/EditText;

.field registerBtn:Landroid/widget/Button;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field stepLayout:Landroid/widget/LinearLayout;

.field surePswEt:Landroid/widget/EditText;

.field type:I

.field vCodeEt:Landroid/widget/EditText;

.field verifyCodeLayout:Landroid/widget/LinearLayout;

.field zoneNumberTv:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 61
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 133
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    const/4 v0, 0x0

    .line 135
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isFirstIn:Z

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    .line 142
    new-instance v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 61
    sget-object v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->showProcessState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->dismissProcessState()V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->intoMainActivity()V

    return-void
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->currentFocusView:Landroid/view/View;

    return-object p1
.end method

.method private addEditTextFocusEvent()V
    .locals 1

    .line 725
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 726
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 727
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 728
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->callNameEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 729
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mailEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 730
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->companyEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 731
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->addressEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 732
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devNameEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 733
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devIMEI:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    .line 734
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V

    return-void
.end method

.method private clearEvFocus()V
    .locals 1

    .line 709
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->currentFocusView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 710
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    .line 711
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->hiddenSoftKeyBoard()V

    return-void
.end method

.method private cutDowm()V
    .locals 7

    .line 637
    new-instance v6, Lcom/yanhua/femv2/activity/tech/RegisterActivity$7;

    const-wide/32 v2, 0xea60

    const-wide/16 v4, 0x3e8

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$7;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;JJ)V

    iput-object v6, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimer:Landroid/os/CountDownTimer;

    .line 649
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method private cutDowmForDev()V
    .locals 7

    .line 653
    new-instance v6, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;

    const-wide/32 v2, 0xea60

    const-wide/16 v4, 0x3e8

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;JJ)V

    iput-object v6, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimerDev:Landroid/os/CountDownTimer;

    .line 665
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimerDev:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method private dismissProcessState()V
    .locals 1

    .line 632
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method private getCaptcha(Ljava/lang/String;IILjava/lang/Runnable;)V
    .locals 2

    .line 608
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;

    invoke-direct {v1, p0, p4}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getRegCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private hiddenSoftKeyBoard()V
    .locals 3

    :try_start_0
    const-string v0, "input_method"

    .line 715
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 716
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->currentFocusView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 717
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->currentFocusView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    .line 718
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->currentFocusView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 721
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private intoMainActivity()V
    .locals 2

    .line 260
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 261
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->startActivity(Landroid/content/Intent;)V

    .line 262
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 263
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->clear()V

    return-void
.end method

.method private registerFocusEvent(Landroid/widget/EditText;)V
    .locals 1

    .line 738
    new-instance v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$9;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private setAuthType(Landroid/view/View;)V
    .locals 4

    .line 688
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 689
    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 690
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060039

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_1

    .line 691
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060084

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 689
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 624
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 625
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 627
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 628
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 629
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 749
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public backgroundClick(Landroid/view/View;)V
    .locals 0

    .line 675
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->clearEvFocus()V

    return-void
.end method

.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLoginType()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 463
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getZone()I
    .locals 3

    .line 454
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "+"

    .line 455
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onAcdpIdHelp(Landroid/view/View;)V
    .locals 1

    .line 696
    sget-object p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    const-string v0, "onAcdpIdHelp"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onAcdpVerifyCodeHelp(Landroid/view/View;)V
    .locals 1

    .line 699
    sget-object p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    const-string v0, "onAcdpVerifyCodeHelp"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const-string v0, " "

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x23

    if-ne v3, p1, :cond_4

    const/4 p1, -0x1

    if-ne p1, p2, :cond_3

    if-eqz p3, :cond_3

    const-string p1, "country_zone_ret_key"

    .line 218
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    if-eqz p1, :cond_3

    .line 220
    sget-object p2, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    const p3, 0x7f1000f4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 222
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v3

    if-ne v1, v3, :cond_0

    .line 223
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryCn()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryEn()Ljava/lang/String;

    move-result-object v3

    :goto_0
    aput-object v3, v0, v2

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 221
    invoke-virtual {p0, p3, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "+"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->countryZoneNo:Ljava/lang/String;

    .line 226
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeHelpLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    const/16 v0, 0x8

    const/16 v1, 0x56

    if-ne v1, p3, :cond_1

    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    const/16 p3, 0x8

    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 227
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeSel:Landroid/widget/RadioButton;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne v1, p1, :cond_2

    const/4 v0, 0x0

    :cond_2
    invoke-virtual {p2, v0}, Landroid/widget/RadioButton;->setVisibility(I)V

    :cond_3
    return-void

    .line 234
    :cond_4
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/google/zxing/integration/android/IntentIntegrator;->parseActivityResult(IILandroid/content/Intent;)Lcom/google/zxing/integration/android/IntentResult;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 236
    invoke-virtual {v3}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\s+"

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 237
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devNameEt:Landroid/widget/EditText;

    aget-object p3, p1, v2

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devIMEI:Landroid/widget/EditText;

    aget-object p1, p1, v1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 240
    :cond_5
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 243
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public onAuthSelect(Landroid/view/View;)V
    .locals 5

    .line 297
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->clearEvFocus()V

    .line 298
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->setAuthType(Landroid/view/View;)V

    .line 299
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f1000ca

    const-string v1, ""

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x8

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const/4 p1, 0x3

    .line 328
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    .line 329
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 330
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 331
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 332
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 333
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 335
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    :sswitch_1
    const/4 p1, 0x4

    .line 318
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    .line 319
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 320
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 322
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 323
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 324
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 325
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    :sswitch_2
    const/4 p1, 0x2

    .line 308
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    .line 309
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 310
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 311
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 312
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 313
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    const v0, 0x7f100129

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 315
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 301
    :sswitch_3
    iput v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    .line 302
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 303
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 304
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 305
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090019 -> :sswitch_3
        0x7f09001a -> :sswitch_2
        0x7f090277 -> :sswitch_1
        0x7f0902aa -> :sswitch_0
    .end sparse-switch
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 256
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->finish()V

    return-void
.end method

.method public onClickGetVCode(Landroid/view/View;)V
    .locals 3

    .line 341
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 342
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1001f0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 346
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->countryZoneNo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "+000"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 347
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 432
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 433
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cutDowm()V

    .line 434
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getRegNetCaptchaIcon(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 349
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 350
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cutDowm()V

    const/4 v0, 0x1

    .line 351
    new-instance v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getCaptcha(Ljava/lang/String;IILjava/lang/Runnable;)V

    goto :goto_0

    .line 360
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-nez v0, :cond_4

    goto :goto_1

    .line 364
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 365
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cutDowmForDev()V

    const v0, 0x7f1001a5

    .line 366
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->showProcessState(Ljava/lang/String;)V

    .line 367
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    .line 361
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f100072

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onClickJumpStep(Landroid/view/View;)V
    .locals 0

    .line 253
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->intoMainActivity()V

    return-void
.end method

.method public onClickLoginStep(Landroid/view/View;)V
    .locals 2

    .line 248
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 249
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 250
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickPswEye(Landroid/view/View;)V
    .locals 1

    .line 267
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown:Z

    .line 268
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown:Z

    if-eqz p1, :cond_0

    .line 269
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 270
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 272
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 273
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 275
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 276
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 277
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public onClickRegister(Landroid/view/View;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 470
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 471
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 472
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001ed

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 475
    :cond_0
    new-instance v1, Lcom/yanhua/femv2/model/tech/RegisterInfo;

    invoke-direct {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;-><init>()V

    .line 476
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->countryZoneNo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setZone(Ljava/lang/String;)V

    .line 478
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 479
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 480
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001f0

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 483
    :cond_1
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0xb

    if-gt v3, v4, :cond_15

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x6

    if-ge v3, v4, :cond_2

    goto/16 :goto_5

    .line 487
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "+000"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setUserName(Ljava/lang/String;)V

    .line 489
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 490
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 491
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f10028b

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 494
    :cond_3
    iget-object v3, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    .line 495
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 496
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001e9

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 499
    :cond_4
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 500
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f100006

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 503
    :cond_5
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setPassword(Ljava/lang/String;)V

    .line 505
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->callNameEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 506
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 507
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001e6

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 510
    :cond_6
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setNickName(Ljava/lang/String;)V

    .line 512
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mailEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 513
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 514
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001e5

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 517
    :cond_7
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "@"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 518
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f10022a

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 521
    :cond_8
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setEmail(Ljava/lang/String;)V

    .line 523
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->companyEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 524
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setCompany(Ljava/lang/String;)V

    .line 526
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->addressEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 527
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setAddress(Ljava/lang/String;)V

    .line 529
    iget v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_10

    const/4 v3, 0x2

    const v4, 0x7f1001de

    const/4 v5, 0x4

    if-eq v2, v3, :cond_d

    const/4 v3, 0x3

    if-eq v2, v3, :cond_a

    if-ne v2, v5, :cond_9

    goto :goto_0

    .line 562
    :cond_9
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u672a\u77e5\u7684\u8ba4\u8bc1\u7c7b\u578b"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 554
    :cond_a
    :goto_0
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, v5, :cond_b

    goto :goto_1

    .line 559
    :cond_b
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setCaptcha(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 556
    :cond_c
    :goto_1
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 543
    :cond_d
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 544
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, v5, :cond_e

    goto :goto_2

    .line 548
    :cond_e
    iget-object v3, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setDevId(Ljava/lang/String;)V

    .line 549
    iget-object v3, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setDevName(Ljava/lang/String;)V

    .line 550
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setCaptcha(Ljava/lang/String;)V

    goto :goto_3

    .line 545
    :cond_f
    :goto_2
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 531
    :cond_10
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devNameEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 532
    iget-object v4, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devIMEI:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 533
    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_14

    invoke-static {v4}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11

    goto/16 :goto_4

    :cond_11
    const-string v5, "ACDP-"

    .line 537
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_12

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v3, v5

    const-string v2, "ACDP-%s"

    .line 538
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 539
    :cond_12
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setDevName(Ljava/lang/String;)V

    .line 540
    invoke-virtual {v1, v4}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setDevIMEI(Ljava/lang/String;)V

    .line 565
    :goto_3
    iget v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->type:I

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->setAuthType(I)V

    .line 567
    iget-object v2, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->checkBox:Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-nez v2, :cond_13

    .line 568
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f100289

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_13
    const v2, 0x7f1003ca

    .line 571
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->showProcessState(Ljava/lang/String;)V

    .line 572
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v3

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getZone()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getUserName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getPassword()Ljava/lang/String;

    move-result-object v6

    .line 573
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getCaptcha()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getNickName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getEmail()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getCompany()Ljava/lang/String;

    move-result-object v10

    .line 574
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getAddress()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getAuthType()I

    move-result v12

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getDevId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getDevName()Ljava/lang/String;

    move-result-object v14

    .line 575
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getDevIMEI()Ljava/lang/String;

    move-result-object v15

    new-instance v2, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    invoke-direct {v2, v0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Lcom/yanhua/femv2/model/tech/RegisterInfo;)V

    move-object/from16 v16, v2

    .line 572
    invoke-virtual/range {v3 .. v16}, Lcom/yanhua/rong_yun_server/RongYunServer;->userRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void

    .line 534
    :cond_14
    :goto_4
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1001e1

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 484
    :cond_15
    :goto_5
    iget-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f10026c

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onClickSurePswEye(Landroid/view/View;)V
    .locals 1

    .line 282
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown1:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown1:Z

    .line 283
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isPasswordShown1:Z

    if-eqz p1, :cond_0

    .line 284
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 285
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg1:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 287
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg1:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 288
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 290
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 291
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 292
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public onCountyZone(Landroid/view/View;)V
    .locals 1

    .line 669
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->clearEvFocus()V

    .line 670
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x23

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 164
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 165
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "udp_dev_bind_event"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 167
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const p1, 0x7f0c0046

    .line 168
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 169
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1003c5

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 171
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 172
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isFirstIn:Z

    .line 173
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isFirstIn:Z

    if-nez p1, :cond_1

    .line 174
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stepLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 175
    :cond_1
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->isFirstIn:Z

    if-eqz p1, :cond_2

    .line 176
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 178
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz p1, :cond_3

    .line 179
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cDeviveTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    const v1, 0x7f090019

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    const v1, 0x7f09001a

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    const v1, 0x7f090277

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->authList:Ljava/util/List;

    const v1, 0x7f0902aa

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->addEditTextFocusEvent()V

    const p1, 0x7f100111

    .line 195
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->countryZoneNo:Ljava/lang/String;

    .line 196
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    const v2, 0x7f1000f4

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const v4, 0x7f100578

    .line 197
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v4, "+"

    const-string v5, ""

    .line 198
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v0

    .line 196
    invoke-virtual {p0, v2, v3}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 209
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onInternetGraphicCodeHelp(Landroid/view/View;)V
    .locals 1

    .line 702
    sget-object p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    const-string v0, "onInternetGraphicCodeHelp"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPhoneCodeHelp(Landroid/view/View;)V
    .locals 1

    .line 705
    sget-object p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    const-string v0, "onPhoneCodeHelp"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onQRScan(Landroid/view/View;)V
    .locals 2

    .line 679
    sget-object p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->TAG:Ljava/lang/String;

    const-string v0, "onQRScan"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    new-instance p1, Lcom/google/zxing/integration/android/IntentIntegrator;

    invoke-direct {p1, p0}, Lcom/google/zxing/integration/android/IntentIntegrator;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x0

    .line 681
    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setOrientationLocked(Z)Lcom/google/zxing/integration/android/IntentIntegrator;

    move-result-object p1

    const-string v0, "SCAN_FORMATS"

    const-string v1, "QR_CODE"

    .line 682
    invoke-virtual {p1, v0, v1}, Lcom/google/zxing/integration/android/IntentIntegrator;->addExtra(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/zxing/integration/android/IntentIntegrator;

    move-result-object p1

    const-class v0, Lcom/yanhua/femv2/activity/QRScannerActivity;

    .line 683
    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setCaptureActivity(Ljava/lang/Class;)Lcom/google/zxing/integration/android/IntentIntegrator;

    move-result-object p1

    .line 684
    invoke-virtual {p1}, Lcom/google/zxing/integration/android/IntentIntegrator;->initiateScan()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 203
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 204
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    return-void
.end method
