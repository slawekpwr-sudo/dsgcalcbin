.class Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MapNearbyInfo"
.end annotation


# instance fields
.field address:Ljava/lang/String;

.field checked:Z

.field latitude:D

.field longitude:D

.field name:Ljava/lang/String;

.field poi:Ljava/lang/String;

.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 400
    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->name:Ljava/lang/String;

    .line 401
    iput-object p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->address:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 417
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getChecked()Z
    .locals 1

    .line 449
    iget-boolean v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->checked:Z

    return v0
.end method

.method public getLatitude()D
    .locals 2

    .line 429
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->latitude:D

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 421
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->longitude:D

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 409
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPoi()Ljava/lang/String;
    .locals 1

    .line 437
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->poi:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->address:Ljava/lang/String;

    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    .line 445
    iput-boolean p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->checked:Z

    return-void
.end method

.method public setLatitude(D)V
    .locals 0

    .line 433
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->latitude:D

    return-void
.end method

.method public setLongitude(D)V
    .locals 0

    .line 425
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->longitude:D

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 405
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setPoi(Ljava/lang/String;)V
    .locals 0

    .line 441
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->poi:Ljava/lang/String;

    return-void
.end method
