.class synthetic Lio/rong/imkit/plugin/location/LocationManager$2;
.super Ljava/lang/Object;
.source "LocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/LocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$rong$imlib$location$RealTimeLocationConstant$RealTimeLocationStatus:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 162
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->values()[Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/rong/imkit/plugin/location/LocationManager$2;->$SwitchMap$io$rong$imlib$location$RealTimeLocationConstant$RealTimeLocationStatus:[I

    :try_start_0
    sget-object v0, Lio/rong/imkit/plugin/location/LocationManager$2;->$SwitchMap$io$rong$imlib$location$RealTimeLocationConstant$RealTimeLocationStatus:[I

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    invoke-virtual {v1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lio/rong/imkit/plugin/location/LocationManager$2;->$SwitchMap$io$rong$imlib$location$RealTimeLocationConstant$RealTimeLocationStatus:[I

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_INCOMING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    invoke-virtual {v1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
