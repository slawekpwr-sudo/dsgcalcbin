.class Lio/rong/imkit/plugin/location/LocationManager$1;
.super Ljava/lang/Object;
.source "LocationManager.java"

# interfaces
.implements Lio/rong/imlib/RongIMClient$RealTimeLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/LocationManager;->bindConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/LocationManager;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/LocationManager;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RealTimeLocationErrorCode errorCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->stopMyLocationInLoop()V

    .line 117
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->access$700(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V

    return-void
.end method

.method public onParticipantsJoin(Ljava/lang/String;)V
    .locals 2

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onParticipantsJoin userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/LocationManager;->access$200(Lio/rong/imkit/plugin/location/LocationManager;)V

    .line 103
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->access$500(Lio/rong/imkit/plugin/location/LocationManager;Ljava/lang/String;)V

    return-void
.end method

.method public onParticipantsQuit(Ljava/lang/String;)V
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onParticipantsQuit userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/LocationManager;->access$200(Lio/rong/imkit/plugin/location/LocationManager;)V

    .line 110
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->access$600(Lio/rong/imkit/plugin/location/LocationManager;Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveLocation(DDLjava/lang/String;)V
    .locals 8

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceiveLocation userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; latitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "; longitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    new-instance v1, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-static {v0, v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$302(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/LatLng;

    .line 96
    :cond_0
    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-static/range {v2 .. v7}, Lio/rong/imkit/plugin/location/LocationManager;->access$400(Lio/rong/imkit/plugin/location/LocationManager;DDLjava/lang/String;)V

    return-void
.end method

.method public onReceiveLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V
    .locals 8

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceiveLocationWithType userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; latitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "; longitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationType;->WGS84:Lio/rong/imlib/location/RealTimeLocationType;

    if-ne p5, v0, :cond_2

    const-wide/16 v0, 0x0

    cmpl-double p5, p1, v0

    if-nez p5, :cond_0

    cmpl-double p5, p3, v0

    if-eqz p5, :cond_2

    .line 72
    :cond_0
    new-instance p5, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {p5, p1, p2, p3, p4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    .line 73
    new-instance p1, Lcom/amap/api/maps2d/CoordinateConverter;

    invoke-direct {p1}, Lcom/amap/api/maps2d/CoordinateConverter;-><init>()V

    .line 74
    sget-object p2, Lcom/amap/api/maps2d/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps2d/CoordinateConverter$CoordType;

    invoke-virtual {p1, p2}, Lcom/amap/api/maps2d/CoordinateConverter;->from(Lcom/amap/api/maps2d/CoordinateConverter$CoordType;)Lcom/amap/api/maps2d/CoordinateConverter;

    .line 75
    invoke-virtual {p1, p5}, Lcom/amap/api/maps2d/CoordinateConverter;->coord(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/CoordinateConverter;

    .line 76
    invoke-virtual {p1}, Lcom/amap/api/maps2d/CoordinateConverter;->convert()Lcom/amap/api/maps2d/model/LatLng;

    move-result-object p1

    .line 77
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 78
    iget-object p2, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    new-instance p3, Lcom/amap/api/maps2d/model/LatLng;

    iget-wide p4, p1, Lcom/amap/api/maps2d/model/LatLng;->latitude:D

    iget-wide v0, p1, Lcom/amap/api/maps2d/model/LatLng;->longitude:D

    invoke-direct {p3, p4, p5, v0, v1}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-static {p2, p3}, Lio/rong/imkit/plugin/location/LocationManager;->access$302(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/LatLng;

    .line 80
    :cond_1
    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    iget-wide v3, p1, Lcom/amap/api/maps2d/model/LatLng;->latitude:D

    iget-wide v5, p1, Lcom/amap/api/maps2d/model/LatLng;->longitude:D

    move-object v7, p6

    invoke-static/range {v2 .. v7}, Lio/rong/imkit/plugin/location/LocationManager;->access$400(Lio/rong/imkit/plugin/location/LocationManager;DDLjava/lang/String;)V

    goto :goto_0

    .line 82
    :cond_2
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p5

    invoke-virtual {p5}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p6, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_3

    .line 83
    iget-object p5, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    new-instance v0, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-static {p5, v0}, Lio/rong/imkit/plugin/location/LocationManager;->access$302(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/LatLng;

    .line 85
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p6

    invoke-static/range {v1 .. v6}, Lio/rong/imkit/plugin/location/LocationManager;->access$400(Lio/rong/imkit/plugin/location/LocationManager;DDLjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onStatusChange(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onStatusChange status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LocationManager"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager$1;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/LocationManager;->access$200(Lio/rong/imkit/plugin/location/LocationManager;)V

    return-void
.end method
