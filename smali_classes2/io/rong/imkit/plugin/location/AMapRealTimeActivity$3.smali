.class Lio/rong/imkit/plugin/location/AMapRealTimeActivity$3;
.super Ljava/lang/Object;
.source "AMapRealTimeActivity.java"

# interfaces
.implements Lio/rong/imkit/plugin/location/IMyLocationChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 104
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$3;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V
    .locals 6

    .line 107
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$3;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->getLat()D

    move-result-wide v1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->getLng()D

    move-result-wide v3

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->access$000(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;DDLjava/lang/String;)V

    return-void
.end method
