.class public Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;
.super Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;
.source "DevConnTypeDlg.java"


# static fields
.field public static final ARG_KEY:Ljava/lang/String; = "arg_key"


# instance fields
.field private devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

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

.field private segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

.field private sgmIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;-><init>()V

    return-void
.end method

.method public static newInstance(Lcom/yanhua/femv2/model/hex/DevConnInfo;)Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;
    .locals 3

    .line 40
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;-><init>()V

    .line 41
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "arg_key"

    .line 42
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-object v0
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 0

    .line 87
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;->init(Landroid/content/Context;)V

    const/16 p1, 0x101

    .line 89
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->mType:I

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 48
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    .line 50
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->itemArray:Landroid/util/SparseArray;

    if-eqz p1, :cond_0

    const-string v0, "arg_key"

    .line 51
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/hex/DevConnInfo;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

    .line 52
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

    if-eqz p1, :cond_1

    .line 53
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getVoltageInt()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setVoltageIntFlag(I)V

    .line 54
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getVoltageIntFlag()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->sgmIndex:I

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->devConnInfo:Lcom/yanhua/femv2/model/hex/DevConnInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getHelpPathWithVolFlag()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->helpPath:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 63
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c0087

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090405

    .line 64
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    .line 65
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->segmentControlView:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    new-instance p3, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;)V

    invoke-virtual {p2, p3}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setOnSegmentChangedListener(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;)V

    .line 72
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object p2

    .line 73
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p3

    const v0, 0x10a0001

    const/high16 v1, 0x10a0000

    .line 74
    invoke-virtual {p3, v1, v0, v1, v0}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(IIII)Landroid/support/v4/app/FragmentTransaction;

    const v0, 0x7f090181

    .line 76
    invoke-virtual {p3, v0, p2}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 77
    const-class p2, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 78
    invoke-virtual {p3}, Landroid/support/v4/app/FragmentTransaction;->commit()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 80
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p1
.end method
