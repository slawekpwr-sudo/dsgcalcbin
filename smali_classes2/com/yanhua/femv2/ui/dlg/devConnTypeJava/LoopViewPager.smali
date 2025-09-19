.class public Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;
.super Landroid/support/v4/view/ViewPager;
.source "LoopViewPager.java"


# instance fields
.field private mOnPageChangeListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v4/view/ViewPager$OnPageChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private onPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 142
    invoke-direct {p0, p1}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;-><init>(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->onPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 143
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 147
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 158
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;-><init>(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->onPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 148
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 0

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->onPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    if-eqz p1, :cond_0

    .line 153
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->removeOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 155
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->onPageChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method public static toRealPosition(II)I
    .locals 0

    add-int/lit8 p0, p0, -0x1

    if-gez p0, :cond_0

    add-int/2addr p0, p1

    goto :goto_0

    .line 45
    :cond_0
    rem-int/2addr p0, p1

    :goto_0
    return p0
.end method


# virtual methods
.method public addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearOnPageChangeListeners()V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 137
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public getCurrentItem()I
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public notifyItemSelected()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 63
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 64
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    if-eqz v1, :cond_0

    .line 66
    invoke-interface {v1, v0}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 130
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setBoundaryCaching(Z)V
    .locals 0

    return-void
.end method

.method public setBoundaryLooping(Z)V
    .locals 0

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    .line 109
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->getCurrentItem()I

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    .line 110
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->setCurrentItem(IZ)V

    :cond_0
    return-void
.end method

.method public setCurrentItem(IZ)V
    .locals 0

    .line 104
    invoke-super {p0, p1, p2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    return-void
.end method

.method public setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V
    .locals 0

    .line 116
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method
