.class Lio/rong/imkit/plugin/location/AMapLocationActivity$11;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Lcom/amap/api/maps2d/AMap$CancelableCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateToPosition(DDLjava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

.field final synthetic val$latLng:Lcom/amap/api/maps2d/model/LatLng;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lcom/amap/api/maps2d/model/LatLng;)V
    .locals 0

    .line 794
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->val$latLng:Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onFinish()V
    .locals 2

    .line 797
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1300(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps2d/AMap$OnCameraChangeListener;)V

    .line 798
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 799
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/model/Marker;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$11;->val$latLng:Lcom/amap/api/maps2d/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    :cond_0
    return-void
.end method
