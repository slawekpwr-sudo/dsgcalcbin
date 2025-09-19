.class Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;
.super Ljava/lang/Object;
.source "AMapRealTimeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->createUserTargetById(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 267
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 268
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->access$200(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    .line 269
    iget-object p1, p1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetMarker:Lcom/amap/api/maps2d/model/Marker;

    invoke-virtual {p1}, Lcom/amap/api/maps2d/model/Marker;->getPosition()Lcom/amap/api/maps2d/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 271
    invoke-static {p1}, Lcom/amap/api/maps2d/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object p1

    .line 272
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->access$300(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/amap/api/maps2d/AMap;->animateCamera(Lcom/amap/api/maps2d/CameraUpdate;Lcom/amap/api/maps2d/AMap$CancelableCallback;)V

    :cond_0
    return-void
.end method
