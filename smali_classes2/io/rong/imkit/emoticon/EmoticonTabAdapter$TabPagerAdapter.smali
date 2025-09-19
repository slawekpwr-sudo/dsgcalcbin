.class Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;
.super Landroid/support/v4/view/PagerAdapter;
.source "EmoticonTabAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/emoticon/EmoticonTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;


# direct methods
.method private constructor <init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;Lio/rong/imkit/emoticon/EmoticonTabAdapter$1;)V
    .locals 0

    .line 327
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;-><init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 346
    check-cast p3, Landroid/view/View;

    .line 347
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 331
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-static {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->access$600(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    const/4 p1, -0x2

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 1

    .line 336
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-static {v0, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->access$700(Lio/rong/imkit/emoticon/EmoticonTabAdapter;I)Lio/rong/imkit/emoticon/IEmoticonTab;

    move-result-object p2

    .line 337
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p2, v0}, Lio/rong/imkit/emoticon/IEmoticonTab;->obtainTabPager(Landroid/content/Context;)Landroid/view/View;

    move-result-object p2

    .line 338
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 339
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-object p2
.end method

.method public bridge synthetic instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 0

    .line 327
    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
