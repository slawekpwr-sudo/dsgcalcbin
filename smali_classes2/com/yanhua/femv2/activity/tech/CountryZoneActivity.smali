.class public Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;
.super Landroid/app/Activity;
.source "CountryZoneActivity.java"


# static fields
.field public static final COUNTRY_ZONE_RET_KEY:Ljava/lang/String; = "country_zone_ret_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

.field private listView:Landroid/widget/ListView;

.field private originDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private presenter:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

.field private final searchLock:Ljava/lang/Object;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private temDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 36
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->searchLock:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/lang/Object;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->searchLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/util/Map;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/util/Map;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->originDataMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->originDataMap:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Lcom/yanhua/femv2/presenter/CountryZonePresenter;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->presenter:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->dismissLoadingProgress()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->loadDataFailed()V

    return-void
.end method

.method private dismissLoadingProgress()V
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method private initZoneData()V
    .locals 2

    .line 93
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->readDataFromLocal()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->showLoadingProgress()V

    .line 95
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getZoneList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->resetData(Ljava/util/Map;)V

    :goto_0
    return-void
.end method

.method private loadDataFailed()V
    .locals 2

    const v0, 0x7f100148

    .line 120
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 122
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 126
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->finish()V

    return-void
.end method

.method private readDataFromLocal()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;>;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->presenter:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;->readCountryCodeListString()Ljava/lang/String;

    move-result-object v0

    .line 131
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->presenter:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;->initData(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->originDataMap:Ljava/util/Map;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    return-object v0
.end method

.method private showLoadingProgress()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 137
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const v1, 0x7f100218

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 150
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 43
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->setResult(I)V

    .line 44
    new-instance p1, Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->presenter:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    const p1, 0x7f0c002b

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 46
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1000f3

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f09041d

    .line 47
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 48
    new-instance v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090236

    .line 54
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->listView:Landroid/widget/ListView;

    .line 55
    new-instance p1, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->temDataMap:Ljava/util/Map;

    invoke-direct {p1, p0, v0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 57
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->initZoneData()V

    .line 58
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const p1, 0x7f0903f4

    .line 68
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SearchView;

    .line 69
    new-instance v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    return-void
.end method
