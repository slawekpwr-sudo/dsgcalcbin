.class public Lio/rong/imkit/emoticon/EmojiTab;
.super Ljava/lang/Object;
.source "EmojiTab.java"

# interfaces
.implements Lio/rong/imkit/emoticon/IEmoticonTab;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;,
        Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;,
        Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;
    }
.end annotation


# instance fields
.field private mEmojiCountPerPage:I

.field private mIndicator:Landroid/widget/LinearLayout;

.field private mLayoutInflater:Landroid/view/LayoutInflater;

.field private mOnItemClickListener:Lio/rong/imkit/emoticon/IEmojiItemClickListener;

.field private mUserId:Ljava/lang/String;

.field private selected:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lio/rong/imkit/emoticon/EmojiTab;->selected:I

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/emoticon/EmojiTab;)Ljava/lang/String;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mUserId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/emoticon/EmojiTab;)I
    .locals 0

    .line 20
    iget p0, p0, Lio/rong/imkit/emoticon/EmojiTab;->selected:I

    return p0
.end method

.method static synthetic access$102(Lio/rong/imkit/emoticon/EmojiTab;I)I
    .locals 0

    .line 20
    iput p1, p0, Lio/rong/imkit/emoticon/EmojiTab;->selected:I

    return p1
.end method

.method static synthetic access$200(Lio/rong/imkit/emoticon/EmojiTab;II)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/emoticon/EmojiTab;->onIndicatorChanged(II)V

    return-void
.end method

.method static synthetic access$300(Lio/rong/imkit/emoticon/EmojiTab;)Landroid/view/LayoutInflater;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mLayoutInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/emoticon/EmojiTab;)I
    .locals 0

    .line 20
    iget p0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mEmojiCountPerPage:I

    return p0
.end method

.method static synthetic access$500(Lio/rong/imkit/emoticon/EmojiTab;)Lio/rong/imkit/emoticon/IEmojiItemClickListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mOnItemClickListener:Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    return-object p0
.end method

.method private initIndicator(ILandroid/widget/LinearLayout;)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 204
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_indicator:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 205
    sget v2, Lio/rong/imkit/R$drawable;->rc_ext_indicator:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 206
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initView(Landroid/content/Context;)Landroid/view/View;
    .locals 6

    .line 53
    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->getEmojiSize()I

    move-result v0

    .line 56
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "rc_extension_emoji_count_per_page"

    const-string v4, "integer"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mEmojiCountPerPage:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/16 v1, 0x14

    .line 58
    iput v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mEmojiCountPerPage:I

    .line 61
    :goto_0
    iget v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mEmojiCountPerPage:I

    div-int v2, v0, v1

    rem-int/2addr v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    add-int/2addr v2, v0

    .line 63
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v3, Lio/rong/imkit/R$layout;->rc_ext_emoji_pager:I

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 64
    sget v3, Lio/rong/imkit/R$id;->rc_view_pager:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/support/v4/view/ViewPager;

    .line 65
    sget v4, Lio/rong/imkit/R$id;->rc_indicator:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    iput-object v4, p0, Lio/rong/imkit/emoticon/EmojiTab;->mIndicator:Landroid/widget/LinearLayout;

    .line 66
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    iput-object v4, p0, Lio/rong/imkit/emoticon/EmojiTab;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 68
    new-instance v4, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    invoke-direct {v4, p0, v2}, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;-><init>(Lio/rong/imkit/emoticon/EmojiTab;I)V

    invoke-virtual {v3, v4}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 69
    new-instance v4, Lio/rong/imkit/emoticon/EmojiTab$1;

    invoke-direct {v4, p0, p1}, Lio/rong/imkit/emoticon/EmojiTab$1;-><init>(Lio/rong/imkit/emoticon/EmojiTab;Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 87
    invoke-virtual {v3, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 89
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mIndicator:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v1}, Lio/rong/imkit/emoticon/EmojiTab;->initIndicator(ILandroid/widget/LinearLayout;)V

    .line 90
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mUserId:Ljava/lang/String;

    invoke-static {p1, v1}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->getEmojiPosition(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 91
    invoke-virtual {v3, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    const/4 v1, -0x1

    .line 92
    invoke-direct {p0, v1, p1}, Lio/rong/imkit/emoticon/EmojiTab;->onIndicatorChanged(II)V

    return-object v0
.end method

.method private onIndicatorChanged(II)V
    .locals 1

    .line 211
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    if-ge p1, v0, :cond_1

    if-ge p2, v0, :cond_1

    if-ltz p1, :cond_0

    .line 214
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 215
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_indicator:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    if-ltz p2, :cond_1

    .line 218
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mIndicator:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 219
    sget p2, Lio/rong/imkit/R$drawable;->rc_ext_indicator_hover:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public obtainTabDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$drawable;->rc_tab_emoji:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTabPager(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 43
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab;->mUserId:Ljava/lang/String;

    .line 44
    invoke-direct {p0, p1}, Lio/rong/imkit/emoticon/EmojiTab;->initView(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onTableSelected(I)V
    .locals 0

    return-void
.end method

.method public setOnItemClickListener(Lio/rong/imkit/emoticon/IEmojiItemClickListener;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab;->mOnItemClickListener:Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    return-void
.end method
