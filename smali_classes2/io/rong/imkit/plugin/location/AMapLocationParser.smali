.class public Lio/rong/imkit/plugin/location/AMapLocationParser;
.super Ljava/lang/Object;
.source "AMapLocationParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parserApsJsonResp(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapLocationInfo;
    .locals 4

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 12
    :cond_0
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationInfo;

    invoke-direct {v0}, Lio/rong/imkit/plugin/location/AMapLocationInfo;-><init>()V

    .line 14
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "status"

    .line 15
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "0"

    .line 16
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "info"

    .line 17
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 18
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setErrorInfo(Ljava/lang/String;)V

    const-string p1, "infocode"

    .line 19
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 20
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 21
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setErrorCode(I)V

    return-object v0

    :cond_1
    const/4 p1, 0x0

    .line 24
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setErrorCode(I)V

    const-string p1, "success"

    .line 25
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setErrorInfo(Ljava/lang/String;)V

    const-string p1, "retype"

    .line 27
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 28
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setRetype(Ljava/lang/String;)V

    const-string p1, "rdesc"

    .line 29
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 30
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setRdesc(Ljava/lang/String;)V

    const-string p1, "adcode"

    .line 31
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 32
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setAdcode(Ljava/lang/String;)V

    const-string p1, "citycode"

    .line 33
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 34
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setCitycode(Ljava/lang/String;)V

    const-string p1, "coord"

    .line 35
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setCoord(Ljava/lang/String;)V

    const-string p1, "desc"

    .line 37
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setDesc(Ljava/lang/String;)V

    const-string p1, "apiTime"

    .line 39
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 40
    invoke-virtual {v0, v2, v3}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setTime(J)V

    const-string p1, "location"

    .line 43
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "radius"

    .line 45
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    .line 46
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setAccuracy(F)V

    const-string v2, "cenx"

    .line 47
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 48
    invoke-virtual {v0, v2, v3}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setLon(D)V

    const-string v2, "ceny"

    .line 49
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 50
    invoke-virtual {v0, v2, v3}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setLat(D)V

    :cond_2
    const-string p1, "revergeo"

    .line 54
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v2, "country"

    .line 56
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 57
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setCountry(Ljava/lang/String;)V

    const-string v2, "province"

    .line 58
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 59
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setProvince(Ljava/lang/String;)V

    const-string v2, "city"

    .line 60
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 61
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setCity(Ljava/lang/String;)V

    const-string v2, "district"

    .line 62
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 63
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setDistrict(Ljava/lang/String;)V

    const-string v2, "road"

    .line 64
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 65
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setRoad(Ljava/lang/String;)V

    const-string v2, "street"

    .line 66
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setStreet(Ljava/lang/String;)V

    const-string v2, "number"

    .line 68
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 69
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setNumber(Ljava/lang/String;)V

    const-string v2, "poiname"

    .line 70
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 71
    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setPoiname(Ljava/lang/String;)V

    const-string v2, "aoiname"

    .line 72
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 73
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setAoiname(Ljava/lang/String;)V

    :cond_3
    const-string p1, "indoor"

    .line 77
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string v1, "pid"

    .line 79
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setPoiid(Ljava/lang/String;)V

    const-string v1, "flr"

    .line 81
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->setFloor(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 85
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4
    :goto_0
    return-object v0
.end method
