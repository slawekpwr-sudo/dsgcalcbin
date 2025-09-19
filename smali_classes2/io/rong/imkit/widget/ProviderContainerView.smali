.class public Lio/rong/imkit/widget/ProviderContainerView;
.super Landroid/widget/FrameLayout;
.source "ProviderContainerView.java"


# instance fields
.field mContentViewMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/imkit/widget/provider/IContainerItemProvider;",
            ">;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field mInflateView:Landroid/view/View;

.field mMaxContainSize:I

.field mViewCounterMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/imkit/widget/provider/IContainerItemProvider;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x3

    .line 22
    iput p1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mMaxContainSize:I

    .line 27
    invoke-virtual {p0}, Lio/rong/imkit/widget/ProviderContainerView;->isInEditMode()Z

    move-result p1

    if-nez p1, :cond_0

    .line 28
    invoke-direct {p0, p2}, Lio/rong/imkit/widget/ProviderContainerView;->init(Landroid/util/AttributeSet;)V

    :cond_0
    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mViewCounterMap:Ljava/util/Map;

    .line 34
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mContentViewMap:Ljava/util/Map;

    return-void
.end method

.method private recycle()V
    .locals 5

    .line 101
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/ProviderContainerView;->getChildCount()I

    move-result v0

    .line 105
    iget v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mMaxContainSize:I

    if-lt v0, v1, :cond_4

    const/4 v0, 0x0

    .line 108
    iget-object v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mViewCounterMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v0, :cond_2

    move-object v0, v2

    .line 112
    :cond_2
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-le v3, v4, :cond_1

    move-object v0, v2

    goto :goto_0

    .line 115
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mViewCounterMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    iget-object v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mContentViewMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 117
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/ProviderContainerView;->removeView(Landroid/view/View;)V

    :cond_4
    return-void
.end method


# virtual methods
.method public containerViewCenter()V
    .locals 2

    .line 93
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 96
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x11

    .line 97
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void
.end method

.method public containerViewLeft()V
    .locals 2

    .line 79
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x13

    .line 82
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void
.end method

.method public containerViewRight()V
    .locals 2

    .line 86
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x15

    .line 89
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void
.end method

.method public getCurrentInflateView()Landroid/view/View;
    .locals 1

    .line 75
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    return-object v0
.end method

.method public inflate(Lio/rong/imkit/widget/provider/IContainerItemProvider;)Landroid/view/View;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lio/rong/imkit/widget/provider/IContainerItemProvider;",
            ">(TT;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 44
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mContentViewMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    iget-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mContentViewMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 46
    iput-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    .line 47
    iget-object v2, p0, Lio/rong/imkit/widget/ProviderContainerView;->mViewCounterMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 51
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-ne p1, v1, :cond_2

    const/4 p1, 0x0

    .line 52
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-object v0

    .line 57
    :cond_3
    invoke-direct {p0}, Lio/rong/imkit/widget/ProviderContainerView;->recycle()V

    .line 59
    invoke-virtual {p0}, Lio/rong/imkit/widget/ProviderContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p1, v0, p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider;->newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 62
    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 63
    iget-object v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mContentViewMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    iget-object v1, p0, Lio/rong/imkit/widget/ProviderContainerView;->mViewCounterMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    :cond_4
    iput-object v0, p0, Lio/rong/imkit/widget/ProviderContainerView;->mInflateView:Landroid/view/View;

    return-object v0
.end method
