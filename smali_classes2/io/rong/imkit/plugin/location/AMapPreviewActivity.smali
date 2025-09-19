.class public Lio/rong/imkit/plugin/location/AMapPreviewActivity;
.super Lio/rong/imkit/RongBaseActivity;
.source "AMapPreviewActivity.java"


# instance fields
.field private mAMapView:Lcom/amap/api/maps2d/MapView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lio/rong/imkit/RongBaseActivity;-><init>()V

    return-void
.end method

.method private initMap()V
    .locals 9

    .line 35
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->getMap()Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    const/4 v1, 0x1

    .line 36
    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setMyLocationEnabled(Z)V

    .line 37
    invoke-virtual {v0}, Lcom/amap/api/maps2d/AMap;->getUiSettings()Lcom/amap/api/maps2d/UiSettings;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/UiSettings;->setZoomControlsEnabled(Z)V

    .line 38
    invoke-virtual {v0}, Lcom/amap/api/maps2d/AMap;->getUiSettings()Lcom/amap/api/maps2d/UiSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 40
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "location"

    .line 41
    invoke-virtual {v1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lio/rong/message/LocationMessage;

    .line 42
    invoke-virtual {v1}, Lio/rong/message/LocationMessage;->getLat()D

    move-result-wide v3

    .line 43
    invoke-virtual {v1}, Lio/rong/message/LocationMessage;->getLng()D

    move-result-wide v5

    .line 44
    invoke-virtual {v1}, Lio/rong/message/LocationMessage;->getPoi()Ljava/lang/String;

    move-result-object v1

    .line 45
    new-instance v7, Lcom/amap/api/maps2d/model/MarkerOptions;

    invoke-direct {v7}, Lcom/amap/api/maps2d/model/MarkerOptions;-><init>()V

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-virtual {v7, v8, v8}, Lcom/amap/api/maps2d/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object v7

    new-instance v8, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {v8, v3, v4, v5, v6}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 46
    invoke-virtual {v7, v8}, Lcom/amap/api/maps2d/model/MarkerOptions;->position(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object v7

    invoke-virtual {v7, v1}, Lcom/amap/api/maps2d/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 47
    invoke-virtual {v1, v7}, Lcom/amap/api/maps2d/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object v1

    .line 45
    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->addMarker(Lcom/amap/api/maps2d/model/MarkerOptions;)Lcom/amap/api/maps2d/model/Marker;

    .line 48
    new-instance v1, Lcom/amap/api/maps2d/model/CameraPosition$Builder;

    invoke-direct {v1}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;-><init>()V

    new-instance v2, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 49
    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;->target(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/CameraPosition$Builder;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;->zoom(F)Lcom/amap/api/maps2d/model/CameraPosition$Builder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps2d/model/CameraPosition$Builder;

    move-result-object v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps2d/model/CameraPosition$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/maps2d/model/CameraPosition$Builder;->build()Lcom/amap/api/maps2d/model/CameraPosition;

    move-result-object v1

    .line 48
    invoke-static {v1}, Lcom/amap/api/maps2d/CameraUpdateFactory;->newCameraPosition(Lcom/amap/api/maps2d/model/CameraPosition;)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->moveCamera(Lcom/amap/api/maps2d/CameraUpdate;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 23
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    sget v0, Lio/rong/imkit/R$layout;->rc_location_preview_activity:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->setContentView(I)V

    .line 25
    sget v0, Lio/rong/imkit/R$id;->rc_ext_amap:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps2d/MapView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    .line 26
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 27
    sget p1, Lio/rong/imkit/R$id;->rc_action_bar_title:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 28
    sget v0, Lio/rong/imkit/R$string;->rc_plugin_location:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 29
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->initMap()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 54
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapPreviewActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->onDestroy()V

    .line 55
    invoke-super {p0}, Lio/rong/imkit/RongBaseActivity;->onDestroy()V

    return-void
.end method
