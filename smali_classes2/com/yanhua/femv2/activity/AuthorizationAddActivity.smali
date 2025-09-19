.class public Lcom/yanhua/femv2/activity/AuthorizationAddActivity;
.super Landroid/app/Activity;
.source "AuthorizationAddActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final PROGRESS_DLG_MIN_SHOW_TIME:J

.field auth_add_edt:Landroid/widget/EditText;

.field private cardno:Ljava/lang/String;

.field private currentDevId:Ljava/lang/String;

.field currentLanguage:Ljava/lang/String;

.field private isRefresh:Z

.field mAdapter:Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;

.field private mDevInfoLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field

.field progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field private startLoadTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-wide/16 v0, 0x3e8

    .line 44
    iput-wide v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->PROGRESS_DLG_MIN_SHOW_TIME:J

    const-string v0, "-1"

    .line 48
    iput-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->cardno:Ljava/lang/String;

    const-string v0, "cn"

    .line 49
    iput-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentLanguage:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->cardno:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentDevId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;Ljava/lang/String;I)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->showDialog(Ljava/lang/String;I)V

    return-void
.end method

.method private showDialog(Ljava/lang/String;I)V
    .locals 3

    .line 159
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    .line 160
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100066

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 161
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 162
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 163
    new-instance p1, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;

    invoke-direct {p1, p0, p2, v0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;-><init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;ILcom/yanhua/femv2/ui/dlg/AlertDlg;)V

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 143
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getcode(Landroid/view/View;)V
    .locals 1

    .line 129
    new-instance p1, Lcom/google/zxing/integration/android/IntentIntegrator;

    invoke-direct {p1, p0}, Lcom/google/zxing/integration/android/IntentIntegrator;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 130
    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setBeepEnabled(Z)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 132
    const-class v0, Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setCaptureActivity(Ljava/lang/Class;)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 133
    invoke-virtual {p1}, Lcom/google/zxing/integration/android/IntentIntegrator;->initiateScan()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 148
    invoke-static {p1, p2, p3}, Lcom/google/zxing/integration/android/IntentIntegrator;->parseActivityResult(IILandroid/content/Intent;)Lcom/google/zxing/integration/android/IntentResult;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 150
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->auth_add_edt:Landroid/widget/EditText;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 155
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0020

    .line 53
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->setContentView(I)V

    const p1, 0x7f090063

    .line 54
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->auth_add_edt:Landroid/widget/EditText;

    .line 55
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->finish()V

    return-void

    .line 60
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentLanguage:Ljava/lang/String;

    const-string v0, "dev_id"

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentDevId:Ljava/lang/String;

    return-void
.end method

.method public submit(Landroid/view/View;)V
    .locals 2

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->auth_add_edt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->cardno:Ljava/lang/String;

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->cardno:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-ge p1, v1, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f100065

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 75
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f100061

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 76
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;-><init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
