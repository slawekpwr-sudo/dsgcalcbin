.class public Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;
.super Landroid/support/v4/app/Fragment;
.source "HexDevConnTypeFragment.java"


# static fields
.field public static final ITEM_ARRAY_KEY:Ljava/lang/String; = "item_array_key"

.field public static final PIN_CONFIG_KEY:Ljava/lang/String; = "pin_config_key"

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

.field private pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

.field private segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

.field private sgmIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->sgmIndex:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;I)I
    .locals 0

    .line 41
    iput p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->sgmIndex:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->helpPath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->resetHelpContent()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Landroid/util/SparseArray;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->itemArray:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->getHelpFullPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    return-object p0
.end method

.method private getHelpFullPath()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ICProg"

    .line 194
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->helpPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->helpPath:Ljava/lang/String;

    const-string v4, "Eeprom"

    .line 195
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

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

.method public static newInstance(Lcom/yanhua/femv2/xml/mode/PinConfig;)Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;
    .locals 3

    .line 53
    new-instance v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;-><init>()V

    .line 54
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "pin_config_key"

    .line 55
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 56
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private resetHelpContent()V
    .locals 5

    .line 127
    sget-object v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->TAG:Ljava/lang/String;

    const-string v1, "resetHelpContent"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->getHelpFullPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 131
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/xml/XmlManager;->clearRootNode()V

    .line 133
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v2

    invoke-static {v0}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    invoke-direct {v4, p0, v0, v1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;-><init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v2, v3, v4}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method private setSegmentEvent()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    new-instance v1, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$3;-><init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V

    invoke-virtual {v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setOnSegmentChangedListener(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 62
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 63
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    .line 64
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->itemArray:Landroid/util/SparseArray;

    if-eqz p1, :cond_0

    const-string v0, "pin_config_key"

    .line 65
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/mode/PinConfig;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 66
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    if-eqz p1, :cond_1

    .line 67
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getVoltageInt()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setVoltageIntFlag(I)V

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getVoltageIntFlag()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->sgmIndex:I

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getHelpPathWithVolFlag()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->helpPath:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0087

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090405

    .line 78
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    .line 79
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    iget p3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->sgmIndex:I

    invoke-virtual {p2, p3}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setSelectedIndex(I)V

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->setSegmentEvent()V

    .line 81
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->resetHelpContent()V

    .line 82
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 83
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->itemArray:Landroid/util/SparseArray;

    const-string v0, "item_array_key"

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 84
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    const-class v0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    .line 85
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p2

    const p3, 0x10a0001

    const/high16 v0, 0x10a0000

    .line 86
    invoke-virtual {p2, v0, p3, v0, p3}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(IIII)Landroid/support/v4/app/FragmentTransaction;

    .line 88
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->fragment:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    const v0, 0x7f0900ba

    invoke-virtual {p2, v0, p3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 89
    const-class p3, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 90
    invoke-virtual {p2}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    const p2, 0x7f090281

    .line 92
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$1;-><init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090145

    .line 98
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$2;-><init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
