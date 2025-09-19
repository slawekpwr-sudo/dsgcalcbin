.class public Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "RealTimeLocationStatusMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x10
    value = "RC:RL"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private latitude:D

.field private longitude:D

.field private realTimeLocationType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 105
    new-instance v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage$1;

    invoke-direct {v0}, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage$1;-><init>()V

    sput-object v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-wide/16 v0, 0x0

    .line 19
    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 20
    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 61
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-wide/16 v0, 0x0

    .line 19
    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 20
    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    return-void
.end method

.method public constructor <init>([B)V
    .locals 5

    const-string v0, "type"

    const-string v1, "longitude"

    const-string v2, "latitude"

    .line 27
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-wide/16 v3, 0x0

    .line 19
    iput-wide v3, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 20
    iput-wide v3, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    const/4 v3, 0x0

    .line 21
    iput v3, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    .line 28
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>([B)V

    .line 30
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 32
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 33
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    iput-wide v2, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 34
    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 35
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    .line 36
    :cond_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 37
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    .line 38
    invoke-static {p1}, Lio/rong/imlib/location/RealTimeLocationType;->valueOf(I)Lio/rong/imlib/location/RealTimeLocationType;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationType;->getValue()I

    move-result p1

    iput p1, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 42
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JSONException"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static obtain(DD)Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;
    .locals 1

    .line 47
    new-instance v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;

    invoke-direct {v0}, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;-><init>()V

    .line 48
    iput-wide p0, v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 49
    iput-wide p2, v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    return-object v0
.end method

.method public static obtain(DDLio/rong/imlib/location/RealTimeLocationType;)Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;
    .locals 1

    .line 54
    new-instance v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;

    invoke-direct {v0}, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;-><init>()V

    .line 55
    iput-wide p0, v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    .line 56
    iput-wide p2, v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    .line 57
    invoke-virtual {p4}, Lio/rong/imlib/location/RealTimeLocationType;->getValue()I

    move-result p0

    iput p0, v0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 4

    .line 93
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "latitude"

    .line 95
    iget-wide v2, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "longitude"

    .line 96
    iget-wide v2, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "type"

    .line 97
    iget v2, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 99
    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JSONException"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0
.end method

.method public getLatitude()D
    .locals 2

    .line 68
    iget-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 72
    iget-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    return-wide v0
.end method

.method public getRealTimeLocationType()Lio/rong/imlib/location/RealTimeLocationType;
    .locals 1

    .line 76
    iget v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    invoke-static {v0}, Lio/rong/imlib/location/RealTimeLocationType;->valueOf(I)Lio/rong/imlib/location/RealTimeLocationType;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 86
    iget-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->latitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 87
    iget-wide v0, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->longitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 88
    iget p2, p0, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->realTimeLocationType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
