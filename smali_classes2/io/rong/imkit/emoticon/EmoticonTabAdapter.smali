.class public Lio/rong/imkit/emoticon/EmoticonTabAdapter;
.super Ljava/lang/Object;
.source "EmoticonTabAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;
    }
.end annotation


# instance fields
.field private extraTabBarItem:Landroid/view/View;

.field private mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

.field private mAddEnabled:Z

.field private mContainer:Landroid/view/View;

.field private mCurrentTab:Lio/rong/imkit/emoticon/IEmoticonTab;

.field private mEmoticonClickListener:Lio/rong/imkit/emoticon/IEmoticonClickListener;

.field private mEmotionTabs:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;>;"
        }
    .end annotation
.end field

.field private mInitialized:Z

.field private mScrollTab:Landroid/view/ViewGroup;

.field private mTabAdd:Landroid/view/View;

.field private mTabBarEnabled:Z

.field private mViewPager:Landroid/support/v4/view/ViewPager;

.field private selected:I

.field private tabClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    const/4 v1, 0x1

    .line 33
    iput-boolean v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabBarEnabled:Z

    .line 35
    iput-boolean v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAddEnabled:Z

    .line 312
    new-instance v0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;

    invoke-direct {v0, p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;-><init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V

    iput-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->tabClickListener:Landroid/view/View$OnClickListener;

    .line 41
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Lio/rong/imkit/emoticon/IEmoticonClickListener;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmoticonClickListener:Lio/rong/imkit/emoticon/IEmoticonClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)I
    .locals 0

    .line 25
    iget p0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    return p0
.end method

.method static synthetic access$202(Lio/rong/imkit/emoticon/EmoticonTabAdapter;I)I
    .locals 0

    .line 25
    iput p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    return p1
.end method

.method static synthetic access$300(Lio/rong/imkit/emoticon/EmoticonTabAdapter;II)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->onPageChanged(II)V

    return-void
.end method

.method static synthetic access$400(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Landroid/view/ViewGroup;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Landroid/support/v4/view/ViewPager;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Ljava/util/List;
    .locals 0

    .line 25
    invoke-direct {p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getAllTabs()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/emoticon/EmoticonTabAdapter;I)Lio/rong/imkit/emoticon/IEmoticonTab;
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTab(I)Lio/rong/imkit/emoticon/IEmoticonTab;

    move-result-object p0

    return-object p0
.end method

.method private getAllTabs()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 142
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_0

    .line 143
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 144
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I
    .locals 1

    .line 136
    invoke-direct {p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getAllTabs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method private getTab(I)Lio/rong/imkit/emoticon/IEmoticonTab;
    .locals 1

    .line 151
    invoke-direct {p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getAllTabs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/emoticon/IEmoticonTab;

    return-object p1
.end method

.method private getTabIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/view/View;
    .locals 3

    .line 269
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$layout;->rc_ext_emoticon_tab_item:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 270
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v1

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {v2}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    sget v0, Lio/rong/imkit/R$id;->rc_emoticon_tab_iv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 272
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 273
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->tabClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private getTabIcon(Landroid/content/Context;Lio/rong/imkit/emoticon/IEmoticonTab;)Landroid/view/View;
    .locals 0

    .line 264
    invoke-interface {p2, p1}, Lio/rong/imkit/emoticon/IEmoticonTab;->obtainTabDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 265
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTabIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private initView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 202
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_ext_emoticon_tab_container:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 203
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lio/rong/imkit/R$dimen;->rc_extension_board_height:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 204
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, -0x1

    invoke-direct {v3, v4, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    sget v1, Lio/rong/imkit/R$id;->rc_view_pager:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager;

    iput-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    .line 206
    sget v1, Lio/rong/imkit/R$id;->rc_emotion_scroll_tab:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    .line 207
    sget v1, Lio/rong/imkit/R$id;->rc_emoticon_tab_add:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabAdd:Landroid/view/View;

    .line 208
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabAdd:Landroid/view/View;

    iget-boolean v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAddEnabled:Z

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 209
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabAdd:Landroid/view/View;

    new-instance v3, Lio/rong/imkit/emoticon/EmoticonTabAdapter$1;

    invoke-direct {v3, p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$1;-><init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    sget v1, Lio/rong/imkit/R$id;->rc_emotion_tab_bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 218
    iget-boolean v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabBarEnabled:Z

    if-eqz v3, :cond_1

    .line 219
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 220
    iget-object v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->extraTabBarItem:Landroid/view/View;

    if-eqz v3, :cond_2

    iget-boolean v5, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAddEnabled:Z

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    .line 221
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_1

    .line 224
    :cond_1
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 227
    :cond_2
    :goto_1
    invoke-direct {p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getAllTabs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/emoticon/IEmoticonTab;

    .line 228
    invoke-direct {p0, p1, v3}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTabIcon(Landroid/content/Context;Lio/rong/imkit/emoticon/IEmoticonTab;)Landroid/view/View;

    move-result-object v3

    .line 229
    iget-object v5, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 231
    :cond_3
    new-instance p1, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    invoke-direct {p1, p0, v2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;-><init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;Lio/rong/imkit/emoticon/EmoticonTabAdapter$1;)V

    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    .line 232
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 233
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 234
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lio/rong/imkit/emoticon/EmoticonTabAdapter$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$2;-><init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 252
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mCurrentTab:Lio/rong/imkit/emoticon/IEmoticonTab;

    if-eqz p1, :cond_4

    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result p1

    if-ltz p1, :cond_4

    .line 253
    iput-object v2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mCurrentTab:Lio/rong/imkit/emoticon/IEmoticonTab;

    .line 254
    invoke-direct {p0, v4, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->onPageChanged(II)V

    .line 255
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    goto :goto_3

    .line 257
    :cond_4
    invoke-direct {p0, v4, v6}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->onPageChanged(II)V

    .line 259
    :goto_3
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private onPageChanged(II)V
    .locals 7

    .line 278
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_4

    if-ge p2, v0, :cond_4

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    .line 281
    iget-object v2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 282
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    :cond_0
    if-ltz p2, :cond_4

    .line 285
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/16 v2, 0xd7

    .line 286
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 287
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result p1

    if-eqz p1, :cond_4

    .line 289
    invoke-static {}, Lio/rong/imkit/utilities/RongUtils;->getScreenWidth()I

    move-result v2

    .line 290
    iget-boolean v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAddEnabled:Z

    if-eqz v3, :cond_1

    .line 291
    iget-object v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabAdd:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v2, v3

    .line 294
    :cond_1
    iget-object v3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/HorizontalScrollView;

    .line 295
    invoke-virtual {v3}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v4

    .line 296
    div-int v5, v4, p1

    mul-int v5, v5, p1

    sub-int v5, v4, v5

    mul-int v6, p2, p1

    if-ge v6, v4, :cond_3

    if-nez v5, :cond_2

    neg-int p1, p1

    goto :goto_0

    :cond_2
    neg-int p1, v5

    .line 298
    :goto_0
    invoke-virtual {v3, p1, v1}, Landroid/widget/HorizontalScrollView;->smoothScrollBy(II)V

    goto :goto_1

    :cond_3
    sub-int/2addr v6, v4

    sub-int/2addr v2, p1

    if-le v6, v2, :cond_4

    sub-int/2addr p1, v5

    .line 300
    invoke-virtual {v3, p1, v1}, Landroid/widget/HorizontalScrollView;->smoothScrollBy(II)V

    :cond_4
    :goto_1
    if-ltz p2, :cond_5

    if-ge p2, v0, :cond_5

    .line 306
    invoke-direct {p0, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTab(I)Lio/rong/imkit/emoticon/IEmoticonTab;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 307
    invoke-interface {p1, p2}, Lio/rong/imkit/emoticon/IEmoticonTab;->onTableSelected(I)V

    :cond_5
    return-void
.end method


# virtual methods
.method public addExtraTab(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 197
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTabIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->extraTabBarItem:Landroid/view/View;

    .line 198
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->extraTabBarItem:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public addTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V
    .locals 2

    .line 107
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 113
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    :goto_0
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result p2

    .line 116
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    if-eqz v0, :cond_2

    .line 117
    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTabIcon(Landroid/content/Context;Lio/rong/imkit/emoticon/IEmoticonTab;)Landroid/view/View;

    move-result-object p1

    .line 118
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 119
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->notifyDataSetChanged()V

    .line 120
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    iget v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    if-gt p2, v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    :cond_2
    return-void
.end method

.method public addTab(ILio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z
    .locals 1

    .line 84
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 86
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 87
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p3, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 90
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p3

    if-gt p1, p3, :cond_3

    .line 92
    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 96
    :goto_0
    invoke-direct {p0, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result p1

    .line 97
    iget-object p3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    if-eqz p3, :cond_2

    iget-object p3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    if-eqz p3, :cond_2

    .line 98
    invoke-virtual {p3}, Landroid/support/v4/view/ViewPager;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p0, p3, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getTabIcon(Landroid/content/Context;Lio/rong/imkit/emoticon/IEmoticonTab;)Landroid/view/View;

    move-result-object p2

    .line 99
    iget-object p3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {p3, p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 100
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    invoke-virtual {p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->notifyDataSetChanged()V

    .line 101
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    iget p3, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    if-gt p1, p3, :cond_1

    add-int/lit8 p3, p3, 0x1

    :cond_1
    invoke-virtual {p2, p3}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public bindView(Landroid/view/ViewGroup;)V
    .locals 1

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mInitialized:Z

    .line 67
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->initView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mContainer:Landroid/view/View;

    return-void
.end method

.method public getTagTabIndex(Ljava/lang/String;)I
    .locals 2

    .line 129
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 130
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 131
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 132
    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getTagTabs(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getVisibility()I
    .locals 1

    .line 182
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mContainer:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    return v0
.end method

.method public initTabs(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mInitialized:Z

    return v0
.end method

.method public refreshTabIcon(Lio/rong/imkit/emoticon/IEmoticonTab;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 75
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 77
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 78
    sget v0, Lio/rong/imkit/R$id;->rc_emoticon_tab_iv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 79
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public removeTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)Z
    .locals 2

    .line 155
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 157
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 158
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result v0

    .line 159
    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 160
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mScrollTab:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 161
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;->notifyDataSetChanged()V

    const/4 v1, 0x1

    .line 163
    iget p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    if-ne p1, v0, :cond_1

    .line 164
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    const/4 p1, -0x1

    .line 165
    iget p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->selected:I

    invoke-direct {p0, p1, p2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->onPageChanged(II)V

    :cond_1
    return v1
.end method

.method public setAddEnable(Z)V
    .locals 1

    .line 190
    iput-boolean p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAddEnabled:Z

    .line 191
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabAdd:Landroid/view/View;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 192
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setCurrentTab(Lio/rong/imkit/emoticon/IEmoticonTab;Ljava/lang/String;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmotionTabs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 54
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mCurrentTab:Lio/rong/imkit/emoticon/IEmoticonTab;

    .line 55
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mAdapter:Lio/rong/imkit/emoticon/EmoticonTabAdapter$TabPagerAdapter;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    if-eqz p2, :cond_0

    .line 56
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->getIndex(Lio/rong/imkit/emoticon/IEmoticonTab;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 58
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    const/4 p1, 0x0

    .line 59
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mCurrentTab:Lio/rong/imkit/emoticon/IEmoticonTab;

    :cond_0
    return-void
.end method

.method public setOnEmoticonClickListener(Lio/rong/imkit/emoticon/IEmoticonClickListener;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mEmoticonClickListener:Lio/rong/imkit/emoticon/IEmoticonClickListener;

    return-void
.end method

.method public setTabViewEnable(Z)V
    .locals 0

    .line 186
    iput-boolean p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mTabBarEnabled:Z

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 172
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->mContainer:Landroid/view/View;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 174
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 176
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
