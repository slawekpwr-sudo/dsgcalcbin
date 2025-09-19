.class Lio/rong/imlib/location/RealTimeLocation$4;
.super Ljava/lang/Object;
.source "RealTimeLocation.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/location/RealTimeLocation;->gpsInit(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/location/RealTimeLocation;


# direct methods
.method constructor <init>(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 3

    .line 238
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocation;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onLocationChanged"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 240
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lio/rong/imlib/location/RealTimeLocation;->access$402(Lio/rong/imlib/location/RealTimeLocation;D)D

    .line 241
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lio/rong/imlib/location/RealTimeLocation;->access$502(Lio/rong/imlib/location/RealTimeLocation;D)D

    :cond_0
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    .line 273
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imlib/location/RealTimeLocation;->access$602(Lio/rong/imlib/location/RealTimeLocation;Z)Z

    .line 274
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xe

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 3

    .line 263
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/rong/imlib/location/RealTimeLocation;->access$602(Lio/rong/imlib/location/RealTimeLocation;Z)Z

    .line 264
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-static {v0}, Lio/rong/imlib/location/RealTimeLocation;->access$700(Lio/rong/imlib/location/RealTimeLocation;)Landroid/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 266
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lio/rong/imlib/location/RealTimeLocation;->access$402(Lio/rong/imlib/location/RealTimeLocation;D)D

    .line 267
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$4;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lio/rong/imlib/location/RealTimeLocation;->access$502(Lio/rong/imlib/location/RealTimeLocation;D)D

    :cond_0
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 247
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocation;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p3, "onStatusChanged"

    invoke-static {p1, p3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocation;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u53ef\u89c1\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 256
    :cond_1
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocation;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u6682\u505c\u670d\u52a1\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 253
    :cond_2
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocation;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u670d\u52a1\u533a\u5916\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
