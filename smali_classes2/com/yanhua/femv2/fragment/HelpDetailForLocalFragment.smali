.class public Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;
.super Landroid/support/v4/app/Fragment;
.source "HelpDetailForLocalFragment.java"


# static fields
.field private static HELPTXT:Ljava/lang/String; = null

.field public static final ITEM_ARRAY_KEY:Ljava/lang/String; = "item_array_key"

.field public static final PIN_CONFIG_KEY:Ljava/lang/String; = "pin_config_key"

.field private static RelationPath:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

.field private helpPath:Ljava/lang/String;

.field private itemArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->TAG:Ljava/lang/String;

    const-string v0, ""

    .line 46
    sput-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->HELPTXT:Ljava/lang/String;

    .line 47
    sput-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->RelationPath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->itemArray:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->RelationPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->HELPTXT:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    return-object p0
.end method

.method private getHelpFullPath()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x5

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDP_Web"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 195
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Diagnosis"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->RelationPath:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->HELPTXT:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 194
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 197
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static newInstance(Lcom/yanhua/femv2/xml/mode/PinConfig;)Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;
    .locals 3

    .line 50
    new-instance v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;-><init>()V

    .line 51
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "HELPTXT"

    .line 52
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->HELPTXT:Ljava/lang/String;

    const-string v2, "RelationPath"

    .line 53
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->RelationPath:Ljava/lang/String;

    const-string v2, "pin_config_key"

    .line 54
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 55
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private resetHelpContent()V
    .locals 5

    .line 93
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getHelpFullPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f100218

    .line 98
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->showProcessState(Ljava/lang/String;)V

    .line 99
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 100
    invoke-static {}, Lcom/yanhua/femv2/xml/XmlManager;->clearRootNode()V

    .line 101
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v2

    invoke-static {v0}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    invoke-direct {v4, p0, v0, v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;-><init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v2, v3, v4}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method


# virtual methods
.method public dismissProcessState()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 61
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "HELPTXT"

    .line 63
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->HELPTXT:Ljava/lang/String;

    const-string v0, "RelationPath"

    .line 64
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->RelationPath:Ljava/lang/String;

    .line 65
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->itemArray:Landroid/util/SparseArray;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00ab

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 73
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 74
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->itemArray:Landroid/util/SparseArray;

    const-string v0, "item_array_key"

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 76
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    const-class v0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    .line 77
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p2

    .line 78
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    .line 79
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->resetHelpContent()V

    .line 80
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    const v0, 0x7f0900bb

    invoke-virtual {p2, v0, p3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 81
    const-class p3, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 82
    invoke-virtual {p2}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 89
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 203
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 206
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 207
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 208
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
