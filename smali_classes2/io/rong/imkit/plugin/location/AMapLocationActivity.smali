.class public Lio/rong/imkit/plugin/location/AMapLocationActivity;
.super Lio/rong/imkit/RongBaseActivity;
.source "AMapLocationActivity.java"

# interfaces
.implements Lcom/amap/api/maps2d/LocationSource;
.implements Lcom/amap/api/maps2d/AMap$OnCameraChangeListener;
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;
.implements Lio/rong/imkit/plugin/location/IMyLocationChangedListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;,
        Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;,
        Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;
    }
.end annotation


# static fields
.field private static final PAGE_COUNT:I = 0x14

.field private static final REQUEST_CODE_ASK_PERMISSIONS:I = 0x64

.field private static final REQUEST_SEARCH_LOCATION:I = 0x1

.field private static final TAG:Ljava/lang/String; = "AMapLocationActivity"


# instance fields
.field private Y:F

.field animator:Landroid/animation/ValueAnimator;

.field private cityCode:Ljava/lang/String;

.field private currentPage:I

.field private downY:F

.field private flag:I

.field private lastY:F

.field private listLoadingView:Landroid/widget/ProgressBar;

.field private listViewNearby:Landroid/widget/ListView;

.field private mAMap:Lcom/amap/api/maps2d/AMap;

.field private mAMapView:Lcom/amap/api/maps2d/MapView;

.field private mBitmapDescriptor:Lcom/amap/api/maps2d/model/BitmapDescriptor;

.field private mGeocodeSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

.field private mHandler:Landroid/os/Handler;

.field private mLatResult:D

.field private mLngResult:D

.field private mLocationChangedListener:Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;

.field private mLocationTip:Landroid/widget/TextView;

.field private mMarker:Lcom/amap/api/maps2d/model/Marker;

.field private mMyLat:D

.field private mMyLng:D

.field private mMyPoi:Ljava/lang/String;

.field private mPoiResult:Ljava/lang/String;

.field private mTouchSlop:I

.field private myLocationView:Landroid/widget/ImageView;

.field private nearbyListAdapter:Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

.field private onScrollListener:Landroid/widget/AbsListView$OnScrollListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lio/rong/imkit/RongBaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 76
    iput v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->currentPage:I

    const/4 v0, 0x0

    .line 103
    iput v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    const-string v0, ""

    .line 104
    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->cityCode:Ljava/lang/String;

    .line 683
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$8;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$8;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->onScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/MapView;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/model/Marker;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateNearByView(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationChangedListener:Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lcom/amap/api/maps2d/model/LatLng;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->addLocatedMarker(Lcom/amap/api/maps2d/model/LatLng;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/AMap;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    return-object p0
.end method

.method static synthetic access$1400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->nearbyListAdapter:Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    return-object p0
.end method

.method static synthetic access$1402(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->nearbyListAdapter:Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    return-object p1
.end method

.method static synthetic access$1500(Lio/rong/imkit/plugin/location/AMapLocationActivity;DDLjava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateCheckedMapView(DDLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F
    .locals 0

    .line 64
    iget p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->Y:F

    return p0
.end method

.method static synthetic access$1602(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F
    .locals 0

    .line 64
    iput p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->Y:F

    return p1
.end method

.method static synthetic access$1700(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F
    .locals 0

    .line 64
    iget p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->downY:F

    return p0
.end method

.method static synthetic access$1702(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F
    .locals 0

    .line 64
    iput p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->downY:F

    return p1
.end method

.method static synthetic access$1800(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F
    .locals 0

    .line 64
    iget p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->lastY:F

    return p0
.end method

.method static synthetic access$1802(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F
    .locals 0

    .line 64
    iput p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->lastY:F

    return p1
.end method

.method static synthetic access$1900(Lio/rong/imkit/plugin/location/AMapLocationActivity;)I
    .locals 0

    .line 64
    iget p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mTouchSlop:I

    return p0
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/model/BitmapDescriptor;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mBitmapDescriptor:Lcom/amap/api/maps2d/model/BitmapDescriptor;

    return-object p0
.end method

.method static synthetic access$2000(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;)Z
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->handleScrollState(Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)I
    .locals 0

    .line 64
    iget p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    return p0
.end method

.method static synthetic access$2102(Lio/rong/imkit/plugin/location/AMapLocationActivity;I)I
    .locals 0

    .line 64
    iput p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    return p1
.end method

.method static synthetic access$2200(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/ListView;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$2300(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listLoadingView:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$2400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->loadNextPageNearByView()V

    return-void
.end method

.method static synthetic access$2500(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$302(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D
    .locals 0

    .line 64
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLat:D

    return-wide p1
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D
    .locals 2

    .line 64
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    return-wide v0
.end method

.method static synthetic access$402(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D
    .locals 0

    .line 64
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    return-wide p1
.end method

.method static synthetic access$502(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D
    .locals 0

    .line 64
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLng:D

    return-wide p1
.end method

.method static synthetic access$600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D
    .locals 2

    .line 64
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    return-wide v0
.end method

.method static synthetic access$602(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D
    .locals 0

    .line 64
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    return-wide p1
.end method

.method static synthetic access$700(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$902(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->cityCode:Ljava/lang/String;

    return-object p1
.end method

.method private addLocatedMarker(Lcom/amap/api/maps2d/model/LatLng;Ljava/lang/String;)V
    .locals 2

    .line 226
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_location_marker:I

    invoke-static {v0}, Lcom/amap/api/maps2d/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps2d/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mBitmapDescriptor:Lcom/amap/api/maps2d/model/BitmapDescriptor;

    .line 227
    new-instance v0, Lcom/amap/api/maps2d/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps2d/model/MarkerOptions;-><init>()V

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/model/MarkerOptions;->position(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mBitmapDescriptor:Lcom/amap/api/maps2d/model/BitmapDescriptor;

    invoke-virtual {p1, v0}, Lcom/amap/api/maps2d/model/MarkerOptions;->icon(Lcom/amap/api/maps2d/model/BitmapDescriptor;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object p1

    .line 228
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    if-eqz v0, :cond_0

    .line 229
    invoke-virtual {v0}, Lcom/amap/api/maps2d/model/Marker;->remove()V

    .line 231
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/AMap;->addMarker(Lcom/amap/api/maps2d/model/MarkerOptions;)Lcom/amap/api/maps2d/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    .line 232
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v1}, Lcom/amap/api/maps2d/MapView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/maps2d/model/Marker;->setPositionByPixels(II)V

    .line 233
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "%s"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private animMarker()V
    .locals 6

    .line 240
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-le v0, v1, :cond_1

    .line 241
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 242
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v1, v0, [F

    const/4 v2, 0x0

    .line 246
    iget-object v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v3}, Lcom/amap/api/maps2d/MapView;->getHeight()I

    move-result v3

    div-int/2addr v3, v0

    int-to-float v3, v3

    aput v3, v1, v2

    iget-object v2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v2}, Lcom/amap/api/maps2d/MapView;->getHeight()I

    move-result v2

    div-int/2addr v2, v0

    add-int/lit8 v2, v2, -0x1e

    int-to-float v2, v2

    const/4 v3, 0x1

    aput v2, v1, v3

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    .line 247
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 248
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x96

    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 249
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 250
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 251
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$1;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 260
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$2;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 266
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    return-void
.end method

.method private getMapUrl(DD)Ljava/lang/String;
    .locals 3

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://restapi.amap.com/v3/staticmap?location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "&zoom=16&scale=2&size=408*240&markers=mid,,A:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "&key=e09af6a2b26c02086e9216bd07c960ae"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private handleMyLocation()V
    .locals 5

    .line 701
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 702
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps2d/AMap$OnCameraChangeListener;)V

    .line 703
    new-instance v0, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLat:D

    iget-wide v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLng:D

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-static {v0}, Lcom/amap/api/maps2d/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object v0

    .line 704
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    new-instance v2, Lio/rong/imkit/plugin/location/AMapLocationActivity$9;

    invoke-direct {v2, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$9;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v1, v0, v2}, Lcom/amap/api/maps2d/AMap;->animateCamera(Lcom/amap/api/maps2d/CameraUpdate;Lcom/amap/api/maps2d/AMap$CancelableCallback;)V

    .line 715
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 716
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLat:D

    iput-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    .line 717
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyLng:D

    iput-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    .line 718
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    .line 719
    new-instance v0, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-wide v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 720
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMyPoi:Ljava/lang/String;

    invoke-direct {p0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateNearByView(Ljava/lang/String;)V

    .line 721
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    if-eqz v1, :cond_1

    .line 722
    invoke-virtual {v1, v0}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    goto :goto_0

    .line 725
    :cond_0
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->updateMyLocation()V

    :cond_1
    :goto_0
    return-void
.end method

.method private handleOkButton()V
    .locals 5

    .line 730
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 731
    sget v0, Lio/rong/imkit/R$string;->rc_location_temp_failed:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 734
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 735
    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-wide v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    invoke-direct {p0, v1, v2, v3, v4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getMapUrl(DD)Ljava/lang/String;

    move-result-object v1

    const-string v2, "thumb"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 736
    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    const-string v3, "lat"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 737
    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    const-string v3, "lng"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 738
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    const-string v2, "poi"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 739
    invoke-virtual {p0, v1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->setResult(ILandroid/content/Intent;)V

    .line 740
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->finish()V

    return-void
.end method

.method private handleScrollState(Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;)Z
    .locals 3

    .line 519
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$dimen;->rc_ext_location_nearby_list_min_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 520
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$dimen;->rc_ext_location_nearby_list_max_height:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    .line 521
    sget-object v2, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_DOWN:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    if-ne p1, v2, :cond_0

    .line 522
    invoke-direct {p0, v1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateListViewHeight(II)Z

    move-result p1

    return p1

    .line 524
    :cond_0
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateListViewHeight(II)Z

    move-result p1

    return p1
.end method

.method private initMap()V
    .locals 3

    .line 145
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->getMap()Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    .line 146
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps2d/AMap;->setLocationSource(Lcom/amap/api/maps2d/LocationSource;)V

    .line 147
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setMyLocationEnabled(Z)V

    .line 148
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/AMap;->getUiSettings()Lcom/amap/api/maps2d/UiSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps2d/UiSettings;->setZoomControlsEnabled(Z)V

    .line 149
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/AMap;->getUiSettings()Lcom/amap/api/maps2d/UiSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps2d/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 150
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setMapType(I)V

    .line 152
    new-instance v0, Lcom/amap/api/maps2d/model/MyLocationStyle;

    invoke-direct {v0}, Lcom/amap/api/maps2d/model/MyLocationStyle;-><init>()V

    .line 153
    sget v1, Lio/rong/imkit/R$drawable;->rc_ext_my_locator:I

    invoke-static {v1}, Lcom/amap/api/maps2d/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps2d/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/model/MyLocationStyle;->myLocationIcon(Lcom/amap/api/maps2d/model/BitmapDescriptor;)Lcom/amap/api/maps2d/model/MyLocationStyle;

    const/4 v1, 0x0

    .line 154
    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/model/MyLocationStyle;->strokeWidth(F)Lcom/amap/api/maps2d/model/MyLocationStyle;

    .line 155
    sget v1, Lio/rong/imkit/R$color;->rc_main_theme:I

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/model/MyLocationStyle;->strokeColor(I)Lcom/amap/api/maps2d/model/MyLocationStyle;

    .line 156
    invoke-virtual {v0, v2}, Lcom/amap/api/maps2d/model/MyLocationStyle;->radiusFillColor(I)Lcom/amap/api/maps2d/model/MyLocationStyle;

    .line 157
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v1, v0}, Lcom/amap/api/maps2d/AMap;->setMyLocationStyle(Lcom/amap/api/maps2d/model/MyLocationStyle;)V

    .line 159
    new-instance v0, Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-direct {v0, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mGeocodeSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    .line 160
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mGeocodeSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-virtual {v0, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V

    .line 161
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/imkit/plugin/location/LocationManager;->setMyLocationChangedListener(Lio/rong/imkit/plugin/location/IMyLocationChangedListener;)V

    return-void
.end method

.method private initNearbyView()V
    .locals 2

    .line 454
    sget v0, Lio/rong/imkit/R$id;->rc_list_nearby:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    .line 455
    sget v0, Lio/rong/imkit/R$id;->rc_ext_loading:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listLoadingView:Landroid/widget/ProgressBar;

    .line 456
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 457
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listLoadingView:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 458
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mTouchSlop:I

    .line 459
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->onScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 460
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 478
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private loadNextPageNearByView()V
    .locals 8

    .line 630
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    const-string v1, ""

    const-string v2, "\u6c7d\u8f66\u670d\u52a1|\u6c7d\u8f66\u9500\u552e|\u6c7d\u8f66\u7ef4\u4fee|\u6469\u6258\u8f66\u670d\u52a1|\u9910\u996e\u670d\u52a1|\u8d2d\u7269\u670d\u52a1|\u751f\u6d3b\u670d\u52a1|\u4f53\u80b2\u4f11\u95f2\u670d\u52a1|\u533b\u7597\u4fdd\u5065\u670d\u52a1|\u4f4f\u5bbf\u670d\u52a1|\u98ce\u666f\u540d\u80dc|\u5546\u52a1\u4f4f\u5b85|\u653f\u5e9c\u673a\u6784\u53ca\u793e\u4f1a\u56e2\u4f53|\u79d1\u6559\u6587\u5316\u670d\u52a1|\u4ea4\u901a\u8bbe\u65bd\u670d\u52a1|\u91d1\u878d\u4fdd\u9669\u670d\u52a1|\u516c\u53f8\u4f01\u4e1a|\u9053\u8def\u9644\u5c5e\u8bbe\u65bd|\u5730\u540d\u5730\u5740\u4fe1\u606f|\u516c\u5171\u8bbe\u65bd"

    invoke-direct {v0, v1, v2, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x14

    .line 631
    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    .line 632
    iget v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->currentPage:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    .line 633
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearch;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    .line 634
    iget-wide v2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    iget-wide v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    const-wide/16 v6, 0x0

    cmpl-double v0, v4, v6

    if-eqz v0, :cond_0

    cmpl-double v0, v2, v6

    if-eqz v0, :cond_0

    .line 636
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    new-instance v6, Lcom/amap/api/services/core/LatLonPoint;

    invoke-direct {v6, v4, v5, v2, v3}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    const/16 v2, 0x1770

    invoke-direct {v0, v6, v2}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;-><init>(Lcom/amap/api/services/core/LatLonPoint;I)V

    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch;->setBound(Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;)V

    .line 638
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$7;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$7;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 663
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V

    goto :goto_0

    .line 665
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_location_fail:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 666
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private resetViewHeight()V
    .locals 5

    .line 757
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    if-eqz v0, :cond_0

    .line 758
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$dimen;->rc_ext_location_nearby_list_min_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 759
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 760
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 761
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41a00000    # 20.0f

    .line 769
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v2

    .line 770
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v3

    .line 771
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v1

    const/4 v4, 0x0

    .line 772
    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 773
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    new-instance v2, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;

    invoke-direct {v2, p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updateCheckedMapView(DDLjava/lang/String;)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    .line 812
    invoke-direct/range {v0 .. v6}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateToPosition(DDLjava/lang/String;Z)V

    return-void
.end method

.method private updateListViewHeight(II)Z
    .locals 8

    .line 529
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getHeight()I

    move-result v0

    .line 531
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 534
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_1

    .line 535
    iget v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->Y:F

    iget v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->downY:F

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mTouchSlop:I

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_1

    iget v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    if-nez v1, :cond_1

    if-ne v0, p1, :cond_1

    .line 536
    iput v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    .line 538
    :cond_1
    iget v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->flag:I

    if-ne v0, v3, :cond_4

    .line 539
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 540
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 541
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 542
    new-instance v0, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-wide v6, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    invoke-direct {v0, v4, v5, v6, v7}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 543
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    if-eqz v1, :cond_2

    .line 544
    invoke-virtual {v1, v0}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    .line 546
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41a00000    # 20.0f

    if-ge p1, p2, :cond_3

    const/high16 p1, 0x40400000    # 3.0f

    .line 552
    invoke-static {p1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result p1

    .line 553
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result p2

    .line 554
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v1

    .line 555
    invoke-virtual {v0, p2, p1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 556
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 558
    :cond_3
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result p1

    .line 559
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result p2

    .line 560
    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v1

    .line 561
    invoke-virtual {v0, p2, p1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 562
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    return v3

    :cond_4
    :goto_1
    return v2
.end method

.method private updateNearByView(Ljava/lang/String;)V
    .locals 8

    .line 571
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    const-string v1, ""

    const-string v2, "\u6c7d\u8f66\u670d\u52a1|\u6c7d\u8f66\u9500\u552e|\u6c7d\u8f66\u7ef4\u4fee|\u6469\u6258\u8f66\u670d\u52a1|\u9910\u996e\u670d\u52a1|\u8d2d\u7269\u670d\u52a1|\u751f\u6d3b\u670d\u52a1|\u4f53\u80b2\u4f11\u95f2\u670d\u52a1|\u533b\u7597\u4fdd\u5065\u670d\u52a1|\u4f4f\u5bbf\u670d\u52a1|\u98ce\u666f\u540d\u80dc|\u5546\u52a1\u4f4f\u5b85|\u653f\u5e9c\u673a\u6784\u53ca\u793e\u4f1a\u56e2\u4f53|\u79d1\u6559\u6587\u5316\u670d\u52a1|\u4ea4\u901a\u8bbe\u65bd\u670d\u52a1|\u91d1\u878d\u4fdd\u9669\u670d\u52a1|\u516c\u53f8\u4f01\u4e1a|\u9053\u8def\u9644\u5c5e\u8bbe\u65bd|\u5730\u540d\u5730\u5740\u4fe1\u606f|\u516c\u5171\u8bbe\u65bd"

    invoke-direct {v0, v1, v2, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x14

    .line 572
    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    const/4 v1, 0x1

    .line 573
    iput v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->currentPage:I

    .line 574
    iget v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    .line 575
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearch;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    .line 577
    iget-wide v2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    iget-wide v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    const-wide/16 v6, 0x0

    cmpl-double v0, v4, v6

    if-eqz v0, :cond_0

    cmpl-double v0, v2, v6

    if-eqz v0, :cond_0

    .line 579
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    new-instance v6, Lcom/amap/api/services/core/LatLonPoint;

    invoke-direct {v6, v4, v5, v2, v3}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    const/16 v2, 0x1770

    invoke-direct {v0, v6, v2}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;-><init>(Lcom/amap/api/services/core/LatLonPoint;I)V

    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch;->setBound(Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;)V

    .line 581
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;

    invoke-direct {v0, p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 620
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V

    goto :goto_0

    .line 622
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listViewNearby:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 623
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->listLoadingView:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 624
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lio/rong/imkit/R$string;->rc_location_fail:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 625
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private updateToPosition(DDLjava/lang/String;Z)V
    .locals 0

    if-eqz p5, :cond_1

    .line 784
    iput-wide p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    .line 785
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    .line 786
    iput-object p5, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    .line 787
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p6, :cond_0

    .line 789
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateNearByView(Ljava/lang/String;)V

    .line 791
    :cond_0
    new-instance p1, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-wide p4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 792
    invoke-static {p1}, Lcom/amap/api/maps2d/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object p2

    .line 793
    iget-object p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Lcom/amap/api/maps2d/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps2d/AMap$OnCameraChangeListener;)V

    .line 794
    iget-object p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    new-instance p4, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;

    invoke-direct {p4, p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lcom/amap/api/maps2d/model/LatLng;)V

    invoke-virtual {p3, p2, p4}, Lcom/amap/api/maps2d/AMap;->animateCamera(Lcom/amap/api/maps2d/CameraUpdate;Lcom/amap/api/maps2d/AMap$CancelableCallback;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public activate(Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationChangedListener:Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;

    return-void
.end method

.method public deactivate()V
    .locals 0

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    .line 745
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/RongBaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x0

    const-string v0, "longitude"

    .line 747
    invoke-virtual {p3, v0, p1, p2}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    const-string v0, "latitude"

    .line 748
    invoke-virtual {p3, v0, p1, p2}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide p1

    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    const-string p1, "poi"

    .line 749
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    .line 750
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->resetViewHeight()V

    .line 751
    iget-wide v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    iget-wide v3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-object v5, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    const/4 v6, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateToPosition(DDLjava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onCameraChange(Lcom/amap/api/maps2d/model/CameraPosition;)V
    .locals 2

    const-string v0, "AMapLocationActivity"

    const-string v1, "onCameraChange"

    .line 208
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_0

    .line 210
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    iget-object p1, p1, Lcom/amap/api/maps2d/model/CameraPosition;->target:Lcom/amap/api/maps2d/model/LatLng;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    :cond_0
    return-void
.end method

.method public onCameraChangeFinish(Lcom/amap/api/maps2d/model/CameraPosition;)V
    .locals 5

    const-string v0, "AMapLocationActivity"

    const-string v1, "onCameraChangeFinish"

    .line 216
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    new-instance v0, Lcom/amap/api/services/core/LatLonPoint;

    iget-object v1, p1, Lcom/amap/api/maps2d/model/CameraPosition;->target:Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v1, v1, Lcom/amap/api/maps2d/model/LatLng;->latitude:D

    iget-object p1, p1, Lcom/amap/api/maps2d/model/CameraPosition;->target:Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v3, p1, Lcom/amap/api/maps2d/model/LatLng;->longitude:D

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    .line 218
    new-instance p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    const/high16 v1, 0x42480000    # 50.0f

    const-string v2, "autonavi"

    invoke-direct {p1, v0, v1, v2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 219
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mGeocodeSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-virtual {v0, p1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V

    .line 220
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    if-eqz p1, :cond_0

    .line 221
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->animMarker()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 672
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lio/rong/imkit/R$id;->rc_ext_my_location:I

    if-ne v0, v1, :cond_0

    .line 673
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->handleMyLocation()V

    goto :goto_0

    .line 674
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lio/rong/imkit/R$id;->rc_action_bar_ok:I

    if-ne v0, v1, :cond_1

    .line 675
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->handleOkButton()V

    goto :goto_0

    .line 676
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lio/rong/imkit/R$id;->rc_search:I

    if-ne p1, v0, :cond_2

    .line 677
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 678
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->cityCode:Ljava/lang/String;

    const-string v1, "city code"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 679
    invoke-virtual {p0, p1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 108
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 109
    sget v0, Lio/rong/imkit/R$layout;->rc_plugin_location_activity:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->setContentView(I)V

    .line 110
    sget v0, Lio/rong/imkit/R$id;->rc_ext_amap:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps2d/MapView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    .line 111
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->initNearbyView()V

    .line 112
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mHandler:Landroid/os/Handler;

    .line 113
    sget v0, Lio/rong/imkit/R$id;->rc_ext_location_marker:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    .line 114
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->searchButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->searchButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    sget v0, Lio/rong/imkit/R$id;->rc_ext_my_location:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->myLocationView:Landroid/widget/ImageView;

    .line 117
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->myLocationView:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    sget v0, Lio/rong/imkit/R$id;->rc_action_bar_ok:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 119
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$string;->rc_ext_send:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 120
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 121
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    sget v0, Lio/rong/imkit/R$id;->rc_action_bar_title:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 123
    sget v1, Lio/rong/imkit/R$string;->rc_plugin_location:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 124
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 125
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->initMap()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 272
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->onDestroy()V

    .line 273
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/LocationManager;->setMyLocationChangedListener(Lio/rong/imkit/plugin/location/IMyLocationChangedListener;)V

    .line 274
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onDestroy()V

    return-void
.end method

.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0

    return-void
.end method

.method public onMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V
    .locals 2

    const-string v0, "AMapLocationActivity"

    const-string v1, "onLocationChanged"

    .line 279
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationChangedListener:Lcom/amap/api/maps2d/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$3;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$3;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 4

    const-string p2, "AMapLocationActivity"

    const-string v0, "onRegeocodeSearched"

    .line 166
    invoke-static {p2, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1

    .line 168
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p2

    .line 169
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeQuery()Lcom/amap/api/services/geocoder/RegeocodeQuery;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    .line 170
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeQuery()Lcom/amap/api/services/geocoder/RegeocodeQuery;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    .line 171
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    .line 172
    invoke-virtual {p2}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getProvince()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getCity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getDistrict()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    .line 173
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLocationTip:Landroid/widget/TextView;

    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    new-instance p1, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLatResult:D

    iget-wide v2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mLngResult:D

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 176
    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mMarker:Lcom/amap/api/maps2d/model/Marker;

    if-eqz p2, :cond_0

    .line 177
    invoke-virtual {p2, p1}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    .line 179
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity;->mPoiResult:Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateNearByView(Ljava/lang/String;)V

    goto :goto_0

    .line 181
    :cond_1
    sget p1, Lio/rong/imkit/R$string;->rc_location_fail:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    .line 140
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/RongBaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 132
    aget p3, p3, p1

    if-nez p3, :cond_1

    .line 134
    aget-object p1, p2, p1

    const-string p2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 135
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->initMap()V

    :cond_1
    :goto_0
    return-void
.end method
