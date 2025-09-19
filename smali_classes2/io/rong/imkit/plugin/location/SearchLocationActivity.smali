.class public Lio/rong/imkit/plugin/location/SearchLocationActivity;
.super Landroid/app/Activity;
.source "SearchLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;,
        Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;
    }
.end annotation


# instance fields
.field private final PAGE_COUNT:I

.field private cityCode:Ljava/lang/String;

.field private currentPage:I

.field private filterString:Ljava/lang/String;

.field private mPressBackImageView:Landroid/widget/ImageView;

.field private mSearchEditText:Landroid/widget/EditText;

.field private onScrollListener:Landroid/widget/AbsListView$OnScrollListener;

.field private searchListAdapter:Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

.field private searchListView:Landroid/widget/ListView;

.field private searchNoResult:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0x14

    .line 46
    iput v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->PAGE_COUNT:I

    const/4 v0, 0x1

    .line 47
    iput v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->currentPage:I

    const-string v0, ""

    .line 48
    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->cityCode:Ljava/lang/String;

    .line 119
    new-instance v0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->onScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->filterString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 38
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->filterString:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchLocationByKeyword(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/EditText;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListAdapter:Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    return-object p0
.end method

.method static synthetic access$302(Lio/rong/imkit/plugin/location/SearchLocationActivity;Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;
    .locals 0

    .line 38
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListAdapter:Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    return-object p1
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchNextPageByKeyword(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/TextView;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchNoResult:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->setLocationTitle(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->setLocationAddress(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 60
    sget v0, Lio/rong/imkit/R$id;->rc_et_search:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    .line 61
    sget v0, Lio/rong/imkit/R$id;->rc_iv_press_back:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mPressBackImageView:Landroid/widget/ImageView;

    .line 62
    sget v0, Lio/rong/imkit/R$id;->rc_filtered_location_list:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListView:Landroid/widget/ListView;

    .line 63
    sget v0, Lio/rong/imkit/R$id;->rc_tv_search_no_results:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchNoResult:Landroid/widget/TextView;

    .line 64
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/plugin/location/SearchLocationActivity$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$1;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 81
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    new-instance v1, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 96
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListView:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 108
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mPressBackImageView:Landroid/widget/ImageView;

    new-instance v1, Lio/rong/imkit/plugin/location/SearchLocationActivity$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$4;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchListView:Landroid/widget/ListView;

    iget-object v1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->onScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method private searchLocationByKeyword(Ljava/lang/String;)V
    .locals 3

    .line 137
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->cityCode:Ljava/lang/String;

    .line 138
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "010"

    .line 141
    :cond_0
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x14

    .line 142
    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    const/4 v0, 0x1

    .line 143
    iput v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->currentPage:I

    .line 144
    iget v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->currentPage:I

    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    .line 145
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    .line 146
    new-instance v1, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 181
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V

    return-void
.end method

.method private searchNextPageByKeyword(Ljava/lang/String;)V
    .locals 3

    .line 185
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->cityCode:Ljava/lang/String;

    .line 186
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "010"

    .line 189
    :cond_0
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x14

    .line 190
    invoke-virtual {v1, p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    .line 191
    iget p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->currentPage:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->currentPage:I

    invoke-virtual {v1, p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    .line 192
    new-instance p1, Lcom/amap/api/services/poisearch/PoiSearch;

    invoke-direct {p1, p0, v1}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    .line 193
    new-instance v0, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V

    invoke-virtual {p1, v0}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 218
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V

    return-void
.end method

.method private setLocationAddress(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 326
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 327
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 328
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    .line 330
    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$color;->rc_map_search_highlight_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-direct {p2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 331
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p3, v2

    const/16 v3, 0x11

    .line 330
    invoke-virtual {v1, p2, v2, p3, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 332
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 333
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 336
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private setLocationTitle(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 312
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 313
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 314
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    .line 316
    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$color;->rc_map_search_highlight_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-direct {p2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 317
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p3, v2

    const/16 v3, 0x11

    .line 316
    invoke-virtual {v1, p2, v2, p3, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 318
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 319
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 321
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    sget p1, Lio/rong/imkit/R$layout;->rc_location_search_activity:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->setContentView(I)V

    .line 54
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "city code"

    .line 55
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->cityCode:Ljava/lang/String;

    .line 56
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->initView()V

    return-void
.end method

.method protected onPause()V
    .locals 3

    const-string v0, "input_method"

    .line 243
    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 244
    iget-object v1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 245
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 235
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    const-string v0, "input_method"

    .line 236
    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 237
    iget-object v1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 238
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 223
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p1, "input_method"

    .line 227
    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 228
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    move-result p1

    return p1

    .line 230
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
