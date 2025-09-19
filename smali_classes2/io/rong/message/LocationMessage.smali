.class public final Lio/rong/message/LocationMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "LocationMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    messageHandler = Lio/rong/message/LocationMessageHandler;
    value = "RC:LBSMsg"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/LocationMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected extra:Ljava/lang/String;

.field mBase64:Ljava/lang/String;

.field mImgUri:Landroid/net/Uri;

.field mLat:D

.field mLng:D

.field mPoi:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 257
    new-instance v0, Lio/rong/message/LocationMessage$1;

    invoke-direct {v0}, Lio/rong/message/LocationMessage$1;-><init>()V

    sput-object v0, Lio/rong/message/LocationMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(DDLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 121
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 122
    iput-wide p1, p0, Lio/rong/message/LocationMessage;->mLat:D

    .line 123
    iput-wide p3, p0, Lio/rong/message/LocationMessage;->mLng:D

    .line 124
    iput-object p5, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    .line 125
    iput-object p6, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 244
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 245
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/LocationMessage;->extra:Ljava/lang/String;

    .line 246
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readDoubleFromParcel(Landroid/os/Parcel;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/message/LocationMessage;->mLat:D

    .line 247
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readDoubleFromParcel(Landroid/os/Parcel;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/message/LocationMessage;->mLng:D

    .line 248
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    .line 249
    const-class v0, Landroid/net/Uri;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    .line 250
    const-class v0, Lio/rong/imlib/model/UserInfo;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    invoke-virtual {p0, p1}, Lio/rong/message/LocationMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 5

    const-string v0, "user"

    const-string v1, "extra"

    const-string v2, "content"

    .line 83
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 85
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>([B)V

    .line 88
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "latitude"

    .line 90
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lio/rong/message/LocationMessage;->setLat(D)V

    const-string v3, "longitude"

    .line 91
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lio/rong/message/LocationMessage;->setLng(D)V

    .line 93
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 94
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lio/rong/message/LocationMessage;->setBase64(Ljava/lang/String;)V

    .line 97
    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 98
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/rong/message/LocationMessage;->setExtra(Ljava/lang/String;)V

    :cond_1
    const-string v1, "poi"

    .line 99
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/rong/message/LocationMessage;->setPoi(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 102
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/message/LocationMessage;->parseJsonToUserInfo(Lorg/json/JSONObject;)Lio/rong/imlib/model/UserInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/message/LocationMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 104
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JSONException"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static obtain(DDLjava/lang/String;Landroid/net/Uri;)Lio/rong/message/LocationMessage;
    .locals 8

    .line 118
    new-instance v7, Lio/rong/message/LocationMessage;

    move-object v0, v7

    move-wide v1, p0

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lio/rong/message/LocationMessage;-><init>(DDLjava/lang/String;Landroid/net/Uri;)V

    return-object v7
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 4

    .line 49
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 52
    :try_start_0
    iget-object v1, p0, Lio/rong/message/LocationMessage;->mBase64:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "content"

    if-nez v1, :cond_0

    .line 53
    :try_start_1
    iget-object v1, p0, Lio/rong/message/LocationMessage;->mBase64:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 57
    :cond_0
    iget-object v1, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    if-eqz v1, :cond_1

    .line 58
    iget-object v1, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    :goto_0
    const-string v1, "latitude"

    .line 61
    iget-wide v2, p0, Lio/rong/message/LocationMessage;->mLat:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "longitude"

    .line 62
    iget-wide v2, p0, Lio/rong/message/LocationMessage;->mLng:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 64
    invoke-virtual {p0}, Lio/rong/message/LocationMessage;->getExtra()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "extra"

    .line 65
    invoke-virtual {p0}, Lio/rong/message/LocationMessage;->getExtra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    :cond_2
    iget-object v1, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "poi"

    .line 68
    iget-object v2, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    :cond_3
    invoke-virtual {p0}, Lio/rong/message/LocationMessage;->getJSONUserInfo()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string v1, "user"

    .line 71
    invoke-virtual {p0}, Lio/rong/message/LocationMessage;->getJSONUserInfo()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 75
    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JSONException"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    const/4 v1, 0x0

    .line 78
    iput-object v1, p0, Lio/rong/message/LocationMessage;->mBase64:Ljava/lang/String;

    .line 80
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0
.end method

.method public getBase64()Ljava/lang/String;
    .locals 1

    .line 188
    iget-object v0, p0, Lio/rong/message/LocationMessage;->mBase64:Ljava/lang/String;

    return-object v0
.end method

.method public getExtra()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lio/rong/message/LocationMessage;->extra:Ljava/lang/String;

    return-object v0
.end method

.method public getImgUri()Landroid/net/Uri;
    .locals 1

    .line 206
    iget-object v0, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getLat()D
    .locals 2

    .line 134
    iget-wide v0, p0, Lio/rong/message/LocationMessage;->mLat:D

    return-wide v0
.end method

.method public getLng()D
    .locals 2

    .line 152
    iget-wide v0, p0, Lio/rong/message/LocationMessage;->mLng:D

    return-wide v0
.end method

.method public getPoi()Ljava/lang/String;
    .locals 1

    .line 170
    iget-object v0, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    return-object v0
.end method

.method public setBase64(Ljava/lang/String;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lio/rong/message/LocationMessage;->mBase64:Ljava/lang/String;

    return-void
.end method

.method public setExtra(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lio/rong/message/LocationMessage;->extra:Ljava/lang/String;

    return-void
.end method

.method public setImgUri(Landroid/net/Uri;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    return-void
.end method

.method public setLat(D)V
    .locals 0

    .line 143
    iput-wide p1, p0, Lio/rong/message/LocationMessage;->mLat:D

    return-void
.end method

.method public setLng(D)V
    .locals 0

    .line 161
    iput-wide p1, p0, Lio/rong/message/LocationMessage;->mLng:D

    return-void
.end method

.method public setPoi(Ljava/lang/String;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 236
    iget-object p2, p0, Lio/rong/message/LocationMessage;->extra:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 237
    iget-wide v0, p0, Lio/rong/message/LocationMessage;->mLat:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Double;)V

    .line 238
    iget-wide v0, p0, Lio/rong/message/LocationMessage;->mLng:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Double;)V

    .line 239
    iget-object p2, p0, Lio/rong/message/LocationMessage;->mPoi:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 240
    iget-object p2, p0, Lio/rong/message/LocationMessage;->mImgUri:Landroid/net/Uri;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 241
    invoke-virtual {p0}, Lio/rong/message/LocationMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    return-void
.end method
