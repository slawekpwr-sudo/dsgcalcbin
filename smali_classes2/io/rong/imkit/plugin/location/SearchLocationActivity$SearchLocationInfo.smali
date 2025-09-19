.class Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchLocationInfo"
.end annotation


# instance fields
.field address:Ljava/lang/String;

.field latitude:D

.field longitude:D

.field name:Ljava/lang/String;

.field poi:Ljava/lang/String;

.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    iput-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->name:Ljava/lang/String;

    .line 349
    iput-object p3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->address:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 365
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getLatitude()D
    .locals 2

    .line 377
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->latitude:D

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 369
    iget-wide v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->longitude:D

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 357
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPoi()Ljava/lang/String;
    .locals 1

    .line 385
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->poi:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->address:Ljava/lang/String;

    return-void
.end method

.method public setLatitude(D)V
    .locals 0

    .line 381
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->latitude:D

    return-void
.end method

.method public setLongitude(D)V
    .locals 0

    .line 373
    iput-wide p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->longitude:D

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 353
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setPoi(Ljava/lang/String;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->poi:Ljava/lang/String;

    return-void
.end method
