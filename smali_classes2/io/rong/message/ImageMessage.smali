.class public Lio/rong/message/ImageMessage;
.super Lio/rong/message/MediaMessageContent;
.source "ImageMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    messageHandler = Lio/rong/message/ImageMessageHandler;
    value = "RC:ImgMsg"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/ImageMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBase64:Ljava/lang/String;

.field mIsFull:Z

.field private mThumUri:Landroid/net/Uri;

.field private mUpLoadExp:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 292
    new-instance v0, Lio/rong/message/ImageMessage$1;

    invoke-direct {v0}, Lio/rong/message/ImageMessage$1;-><init>()V

    sput-object v0, Lio/rong/message/ImageMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Lio/rong/message/MediaMessageContent;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;Landroid/net/Uri;)V
    .locals 1

    .line 65
    invoke-direct {p0}, Lio/rong/message/MediaMessageContent;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    .line 66
    iput-object p1, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    .line 67
    invoke-virtual {p0, p2}, Lio/rong/message/ImageMessage;->setLocalPath(Landroid/net/Uri;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;Landroid/net/Uri;Z)V
    .locals 1

    .line 70
    invoke-direct {p0}, Lio/rong/message/MediaMessageContent;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    .line 71
    iput-object p1, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    .line 72
    invoke-virtual {p0, p2}, Lio/rong/message/ImageMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 73
    iput-boolean p3, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 264
    invoke-direct {p0}, Lio/rong/message/MediaMessageContent;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    .line 265
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setExtra(Ljava/lang/String;)V

    .line 266
    const-class v1, Landroid/net/Uri;

    invoke-static {p1, v1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 267
    const-class v1, Landroid/net/Uri;

    invoke-static {p1, v1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setMediaUrl(Landroid/net/Uri;)V

    .line 268
    const-class v1, Landroid/net/Uri;

    invoke-static {p1, v1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    iput-object v1, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    .line 269
    const-class v1, Lio/rong/imlib/model/UserInfo;

    invoke-static {p1, v1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/UserInfo;

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 270
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    return-void
.end method

.method public constructor <init>([B)V
    .locals 8

    const-string v0, "user"

    const-string v1, "full"

    const-string v2, "isFull"

    const-string v3, "extra"

    const-string v4, "content"

    const-string v5, "localPath"

    const-string v6, "imageUri"

    .line 23
    invoke-direct {p0}, Lio/rong/message/MediaMessageContent;-><init>()V

    const/4 v7, 0x0

    .line 19
    iput-boolean v7, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    .line 24
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, p1}, Ljava/lang/String;-><init>([B)V

    .line 27
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 29
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 30
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 31
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 32
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {p0, v6}, Lio/rong/message/ImageMessage;->setRemoteUri(Landroid/net/Uri;)V

    .line 34
    :cond_0
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 35
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {p0, v5}, Lio/rong/message/ImageMessage;->setLocalPath(Landroid/net/Uri;)V

    .line 38
    :cond_1
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 39
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lio/rong/message/ImageMessage;->setBase64(Ljava/lang/String;)V

    .line 41
    :cond_2
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 42
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lio/rong/message/ImageMessage;->setExtra(Ljava/lang/String;)V

    :cond_3
    const-string v3, "exp"

    .line 44
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    .line 45
    invoke-virtual {p0, v3}, Lio/rong/message/ImageMessage;->setUpLoadExp(Z)V

    .line 47
    :cond_4
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 48
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setIsFull(Z)V

    goto :goto_0

    .line 49
    :cond_5
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 51
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lio/rong/message/ImageMessage;->setIsFull(Z)V

    .line 53
    :cond_6
    :goto_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 54
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/message/ImageMessage;->parseJsonToUserInfo(Lorg/json/JSONObject;)Lio/rong/imlib/model/UserInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/message/ImageMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 57
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JSONException"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_1
    return-void
.end method

.method public static obtain()Lio/rong/message/ImageMessage;
    .locals 1

    .line 105
    new-instance v0, Lio/rong/message/ImageMessage;

    invoke-direct {v0}, Lio/rong/message/ImageMessage;-><init>()V

    return-object v0
.end method

.method public static obtain(Landroid/net/Uri;Landroid/net/Uri;)Lio/rong/message/ImageMessage;
    .locals 1

    .line 84
    new-instance v0, Lio/rong/message/ImageMessage;

    invoke-direct {v0, p0, p1}, Lio/rong/message/ImageMessage;-><init>(Landroid/net/Uri;Landroid/net/Uri;)V

    return-object v0
.end method

.method public static obtain(Landroid/net/Uri;Landroid/net/Uri;Z)Lio/rong/message/ImageMessage;
    .locals 1

    .line 96
    new-instance v0, Lio/rong/message/ImageMessage;

    invoke-direct {v0, p0, p1, p2}, Lio/rong/message/ImageMessage;-><init>(Landroid/net/Uri;Landroid/net/Uri;Z)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 3

    .line 218
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 221
    :try_start_0
    iget-object v1, p0, Lio/rong/message/ImageMessage;->mBase64:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "content"

    .line 222
    iget-object v2, p0, Lio/rong/message/ImageMessage;->mBase64:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string v1, "ImageMessage"

    const-string v2, "\u7f29\u7565\u56fe\u4e3a\u7a7a\uff0c\u8bf7\u68c0\u67e5\u6784\u9020\u56fe\u7247\u6d88\u606f\u7684\u5730\u5740"

    .line 224
    invoke-static {v1, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :goto_0
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getMediaUrl()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "imageUri"

    .line 228
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getMediaUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    :cond_1
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v1, "localPath"

    .line 231
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    :cond_2
    iget-boolean v1, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    if-eqz v1, :cond_3

    const-string v1, "exp"

    const/4 v2, 0x1

    .line 235
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_3
    const-string v1, "isFull"

    .line 237
    iget-boolean v2, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 238
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getExtra()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "extra"

    .line 239
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getExtra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 240
    :cond_4
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getJSONUserInfo()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_5

    const-string v1, "user"

    .line 241
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getJSONUserInfo()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 243
    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JSONException"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    const/4 v1, 0x0

    .line 245
    iput-object v1, p0, Lio/rong/message/ImageMessage;->mBase64:Ljava/lang/String;

    .line 246
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0
.end method

.method public getBase64()Ljava/lang/String;
    .locals 1

    .line 195
    iget-object v0, p0, Lio/rong/message/ImageMessage;->mBase64:Ljava/lang/String;

    return-object v0
.end method

.method public getLocalUri()Landroid/net/Uri;
    .locals 1

    .line 150
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getRemoteUri()Landroid/net/Uri;
    .locals 1

    .line 168
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getMediaUrl()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getThumUri()Landroid/net/Uri;
    .locals 1

    .line 114
    iget-object v0, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    return-object v0
.end method

.method public isFull()Z
    .locals 1

    .line 123
    iget-boolean v0, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    return v0
.end method

.method public isUpLoadExp()Z
    .locals 1

    .line 204
    iget-boolean v0, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    return v0
.end method

.method public setBase64(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lio/rong/message/ImageMessage;->mBase64:Ljava/lang/String;

    return-void
.end method

.method public setIsFull(Z)V
    .locals 0

    .line 132
    iput-boolean p1, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    return-void
.end method

.method public setLocalUri(Landroid/net/Uri;)V
    .locals 0

    .line 159
    invoke-virtual {p0, p1}, Lio/rong/message/ImageMessage;->setLocalPath(Landroid/net/Uri;)V

    return-void
.end method

.method public setRemoteUri(Landroid/net/Uri;)V
    .locals 0

    .line 177
    invoke-virtual {p0, p1}, Lio/rong/message/ImageMessage;->setMediaUrl(Landroid/net/Uri;)V

    return-void
.end method

.method public setThumUri(Landroid/net/Uri;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    return-void
.end method

.method public setUpLoadExp(Z)V
    .locals 0

    .line 213
    iput-boolean p1, p0, Lio/rong/message/ImageMessage;->mUpLoadExp:Z

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 281
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getExtra()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 282
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getLocalPath()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 283
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getMediaUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 284
    iget-object p2, p0, Lio/rong/message/ImageMessage;->mThumUri:Landroid/net/Uri;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 285
    invoke-virtual {p0}, Lio/rong/message/ImageMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 286
    iget-boolean p2, p0, Lio/rong/message/ImageMessage;->mIsFull:Z

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    return-void
.end method
