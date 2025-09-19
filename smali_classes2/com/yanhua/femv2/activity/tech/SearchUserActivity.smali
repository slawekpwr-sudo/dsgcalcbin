.class public Lcom/yanhua/femv2/activity/tech/SearchUserActivity;
.super Landroid/app/Activity;
.source "SearchUserActivity.java"


# static fields
.field public static final NEXT_STEP_ADD_NEW_FRIEND:I = 0x1

.field public static final NEXT_STEP_KEY:Ljava/lang/String; = "next_step_key"

.field public static final NEXT_STEP_NO:I = 0x0

.field public static final USER_INFO_KEY:Ljava/lang/String; = "user_info_key"


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/SearchUserAdapter;

.field private isFront:Z

.field private nextStep:I

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private userList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;"
        }
    .end annotation
.end field

.field private zoneTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->userList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Landroid/widget/TextView;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->zoneTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->userList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Lcom/yanhua/femv2/adapter/SearchUserAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->adapter:Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->searchFromServer(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->nextStep:I

    return p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->isFront:Z

    return p0
.end method

.method private searchFromServer(Ljava/lang/String;)V
    .locals 2

    .line 130
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)V

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->searchUser(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 218
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dismissProcessState()V
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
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

    .line 177
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    if-eqz p1, :cond_0

    .line 179
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->zoneTextView:Landroid/widget/TextView;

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

    :cond_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 188
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->finish()V

    return-void
.end method

.method public onCountyZone(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    .line 183
    invoke-static {p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->hiddenSoftKeyBoard(Landroid/app/Activity;Landroid/view/View;)V

    .line 184
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x23

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 58
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "next_step_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->nextStep:I

    const p1, 0x7f0c004a

    .line 60
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->setContentView(I)V

    .line 61
    new-instance p1, Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->adapter:Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    const p1, 0x7f090526

    .line 62
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->zoneTextView:Landroid/widget/TextView;

    const p1, 0x7f090047

    .line 63
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v1, 0x7f1003f7

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "android:id/search_mag_icon"

    invoke-virtual {p1, v2, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const v1, 0x7f0903f4

    .line 66
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SearchView;

    .line 70
    invoke-virtual {v1, p1}, Landroid/widget/SearchView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 71
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance p1, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;

    invoke-direct {p1, p0, v1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;Landroid/widget/SearchView;)V

    invoke-virtual {v1, p1}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    const p1, 0x7f090236

    .line 104
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->adapter:Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 106
    new-instance v0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 212
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    .line 213
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->isFront:Z

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 206
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    .line 207
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->isFront:Z

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 193
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 196
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 197
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
