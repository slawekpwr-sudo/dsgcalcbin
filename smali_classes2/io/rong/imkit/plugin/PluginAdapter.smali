.class public Lio/rong/imkit/plugin/PluginAdapter;
.super Ljava/lang/Object;
.source "PluginAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;,
        Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PluginAdapter"


# instance fields
.field private currentPage:I

.field private mCustomPager:Landroid/view/View;

.field private mIndicator:Landroid/widget/LinearLayout;

.field private mInitialized:Z

.field private mLayoutInflater:Landroid/view/LayoutInflater;

.field private mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

.field private mPluginClickListener:Lio/rong/imkit/plugin/IPluginClickListener;

.field private mPluginCountPerPage:I

.field private mPluginModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/IPluginModule;",
            ">;"
        }
    .end annotation
.end field

.field private mPluginPager:Landroid/view/ViewGroup;

.field private mViewPager:Landroid/support/v4/view/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->currentPage:I

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/PluginAdapter;)I
    .locals 0

    .line 21
    iget p0, p0, Lio/rong/imkit/plugin/PluginAdapter;->currentPage:I

    return p0
.end method

.method static synthetic access$002(Lio/rong/imkit/plugin/PluginAdapter;I)I
    .locals 0

    .line 21
    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->currentPage:I

    return p1
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/PluginAdapter;II)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/PluginAdapter;->onIndicatorChanged(II)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/PluginAdapter;)Landroid/view/LayoutInflater;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/PluginAdapter;)I
    .locals 0

    .line 21
    iget p0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    return p0
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/PluginAdapter;)Ljava/util/List;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/PluginAdapter;)Lio/rong/imkit/plugin/IPluginClickListener;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginClickListener:Lio/rong/imkit/plugin/IPluginClickListener;

    return-object p0
.end method

.method private initIndicator(ILandroid/widget/LinearLayout;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 272
    iget-object v2, p0, Lio/rong/imkit/plugin/PluginAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v3, Lio/rong/imkit/R$layout;->rc_ext_indicator:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 273
    sget v3, Lio/rong/imkit/R$drawable;->rc_ext_indicator:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 274
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x1

    if-gt p1, v2, :cond_0

    const/4 v2, 0x4

    .line 276
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 278
    :cond_0
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 5

    .line 110
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 111
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v1, Lio/rong/imkit/R$layout;->rc_ext_plugin_pager:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    .line 112
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$dimen;->rc_extension_board_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, -0x1

    invoke-direct {v2, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "rc_extension_plugin_count_per_page"

    const-string v4, "integer"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, v4, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/16 p1, 0x8

    .line 118
    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    .line 120
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 121
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    sget p2, Lio/rong/imkit/R$id;->rc_view_pager:I

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    .line 122
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    sget p2, Lio/rong/imkit/R$id;->rc_indicator:I

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    .line 123
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    new-instance p2, Lio/rong/imkit/plugin/PluginAdapter$1;

    invoke-direct {p2, p0}, Lio/rong/imkit/plugin/PluginAdapter$1;-><init>(Lio/rong/imkit/plugin/PluginAdapter;)V

    invoke-virtual {p1, p2}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 142
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-lez p1, :cond_1

    .line 144
    iget v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    rem-int v1, p1, v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    .line 148
    :cond_0
    iget v2, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    div-int v2, p1, v2

    add-int/2addr v1, v2

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 150
    :goto_1
    new-instance v2, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-direct {v2, p0, v1, p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;-><init>(Lio/rong/imkit/plugin/PluginAdapter;II)V

    iput-object v2, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    .line 151
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    iget-object v2, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {p1, v2}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 152
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, p2}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 153
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, p1}, Lio/rong/imkit/plugin/PluginAdapter;->initIndicator(ILandroid/widget/LinearLayout;)V

    .line 154
    invoke-direct {p0, v3, v0}, Lio/rong/imkit/plugin/PluginAdapter;->onIndicatorChanged(II)V

    return-void
.end method

.method private onIndicatorChanged(II)V
    .locals 1

    .line 295
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    if-ge p1, v0, :cond_1

    if-ge p2, v0, :cond_1

    if-ltz p1, :cond_0

    .line 298
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 299
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_indicator:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    if-ltz p2, :cond_1

    .line 302
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 303
    sget p2, Lio/rong/imkit/R$drawable;->rc_ext_indicator_hover:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method private removeIndicator(ILandroid/widget/LinearLayout;)V
    .locals 2

    .line 284
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-le v0, p1, :cond_0

    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_0

    .line 286
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 287
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/plugin/PluginAdapter;->onIndicatorChanged(II)V

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    const/4 p1, 0x4

    .line 289
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addPager(Landroid/view/View;)V
    .locals 3

    .line 309
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mCustomPager:Landroid/view/View;

    .line 310
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    .line 311
    invoke-virtual {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 312
    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public addPlugin(Lio/rong/imkit/plugin/IPluginModule;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 73
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    if-eqz v0, :cond_1

    if-lez p1, :cond_1

    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    .line 74
    iget v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    rem-int v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    .line 78
    :cond_0
    iget v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    div-int v1, p1, v1

    add-int/2addr v1, v0

    .line 79
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->setPages(I)V

    .line 80
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->setItems(I)V

    .line 81
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->notifyDataSetChanged()V

    .line 82
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, p1}, Lio/rong/imkit/plugin/PluginAdapter;->initIndicator(ILandroid/widget/LinearLayout;)V

    :cond_1
    return-void
.end method

.method public addPlugins(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/IPluginModule;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_0

    .line 65
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 66
    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bindView(Landroid/view/ViewGroup;)V
    .locals 1

    const/4 v0, 0x1

    .line 105
    iput-boolean v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mInitialized:Z

    .line 106
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/rong/imkit/plugin/PluginAdapter;->initView(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public getPager()Landroid/view/View;
    .locals 1

    .line 316
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mCustomPager:Landroid/view/View;

    return-object v0
.end method

.method public getPluginModule(I)Lio/rong/imkit/plugin/IPluginModule;
    .locals 1

    if-ltz p1, :cond_0

    .line 54
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 55
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/IPluginModule;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPluginModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/IPluginModule;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    return-object v0
.end method

.method public getPluginPosition(Lio/rong/imkit/plugin/IPluginModule;)I
    .locals 1

    .line 50
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getVisibility()I
    .locals 1

    .line 165
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    return v0
.end method

.method public isInitialized()Z
    .locals 1

    .line 46
    iget-boolean v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mInitialized:Z

    return v0
.end method

.method public removePager(Landroid/view/View;)V
    .locals 1

    .line 320
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mCustomPager:Landroid/view/View;

    if-eqz v0, :cond_0

    if-ne v0, p1, :cond_0

    .line 321
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 322
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mCustomPager:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public removePlugin(Lio/rong/imkit/plugin/IPluginModule;)V
    .locals 2

    .line 87
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 88
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mViewPager:Landroid/support/v4/view/ViewPager;

    if-eqz p1, :cond_1

    .line 89
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginModules:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    .line 91
    iget v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    rem-int v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    .line 95
    :cond_0
    iget v1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginCountPerPage:I

    div-int v1, p1, v1

    add-int/2addr v1, v0

    .line 96
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->setPages(I)V

    .line 97
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->setItems(I)V

    .line 98
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPagerAdapter:Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->notifyDataSetChanged()V

    .line 99
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mIndicator:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, p1}, Lio/rong/imkit/plugin/PluginAdapter;->removeIndicator(ILandroid/widget/LinearLayout;)V

    :cond_1
    return-void
.end method

.method public setOnPluginClickListener(Lio/rong/imkit/plugin/IPluginClickListener;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginClickListener:Lio/rong/imkit/plugin/IPluginClickListener;

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 158
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter;->mPluginPager:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 159
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 160
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter;->mCustomPager:Landroid/view/View;

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
