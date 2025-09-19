.class public Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;
.super Landroid/support/v4/app/Fragment;
.source "LoopViewPagerFragment.java"


# instance fields
.field private adapter:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

.field indicator:Lme/relex/circleindicator/CircleIndicator;

.field private itemArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private ls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->ls:Ljava/util/List;

    return-void
.end method

.method private arr2list(Landroid/util/SparseArray;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_1

    .line 76
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 77
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 78
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static newInstance(Landroid/util/SparseArray;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)",
            "Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;"
        }
    .end annotation

    .line 28
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;-><init>()V

    .line 29
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "item_array_key"

    .line 30
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 37
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "item_array_key"

    .line 38
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->itemArray:Landroid/util/SparseArray;

    .line 39
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->itemArray:Landroid/util/SparseArray;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->ls:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->arr2list(Landroid/util/SparseArray;Ljava/util/List;)V

    .line 40
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->ls:Ljava/util/List;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->adapter:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00af

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    const p2, 0x7f09050d

    .line 53
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    const p2, 0x7f0901d0

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lme/relex/circleindicator/CircleIndicator;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->indicator:Lme/relex/circleindicator/CircleIndicator;

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->adapter:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->indicator:Lme/relex/circleindicator/CircleIndicator;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-virtual {p1, p2}, Lme/relex/circleindicator/CircleIndicator;->setViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 57
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->notifyItemSelected()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 59
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public resetData(Landroid/util/SparseArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->itemArray:Landroid/util/SparseArray;

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->ls:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->arr2list(Landroid/util/SparseArray;Ljava/util/List;)V

    .line 66
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->adapter:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->ls:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->setList(Ljava/util/List;)V

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->setCurrentItem(IZ)V

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->indicator:Lme/relex/circleindicator/CircleIndicator;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-virtual {p1, v0}, Lme/relex/circleindicator/CircleIndicator;->setViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->viewpager:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->notifyItemSelected()V

    return-void
.end method
