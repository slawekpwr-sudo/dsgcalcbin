.class public Lio/rong/imlib/model/UserOnlineStatusInfo;
.super Ljava/lang/Object;
.source "UserOnlineStatusInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UserOnlineStatusInfo"


# instance fields
.field private customerStatus:I

.field private platform:Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

.field private serviceStatus:I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;I)V
    .locals 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    const-string v0, "o"

    .line 86
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->serviceStatus:I

    const-string v0, "s"

    .line 87
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->customerStatus:I

    const-string v0, "p"

    .line 88
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 89
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 90
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 91
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p1

    .line 92
    invoke-direct {p0, p1}, Lio/rong/imlib/model/UserOnlineStatusInfo;->getPlatFormEnum(Ljava/lang/String;)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->platform:Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 95
    invoke-direct {p0, p1}, Lio/rong/imlib/model/UserOnlineStatusInfo;->getPlatFormEnum(Ljava/lang/String;)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->platform:Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method private getPlatFormEnum(Ljava/lang/String;)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 63
    invoke-static {v0}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1

    .line 65
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x1

    .line 66
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x3357c991    # -8.8191864E7f

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v2, v3, :cond_4

    const/16 v3, 0xdf3

    if-eq v2, v3, :cond_3

    const v3, 0x1980d

    if-eq v2, v3, :cond_2

    const v3, 0x1cb54

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "web"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v1, 0x2

    goto :goto_0

    :cond_2
    const-string v2, "ios"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    const-string v2, "pc"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v1, 0x3

    goto :goto_0

    :cond_4
    const-string v2, "android"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    :goto_0
    if-eqz v1, :cond_9

    if-eq v1, v6, :cond_8

    if-eq v1, v5, :cond_7

    if-eq v1, v4, :cond_6

    .line 80
    invoke-static {v0}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1

    :cond_6
    const/4 p1, 0x4

    .line 77
    invoke-static {p1}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1

    .line 74
    :cond_7
    invoke-static {v4}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1

    .line 71
    :cond_8
    invoke-static {v5}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1

    .line 68
    :cond_9
    invoke-static {v6}, Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;->valueOf(I)Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getCustomerStatus()I
    .locals 1

    .line 116
    iget v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->customerStatus:I

    return v0
.end method

.method public getPlatform()Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;
    .locals 1

    .line 124
    iget-object v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->platform:Lio/rong/imlib/model/UserOnlineStatusInfo$PlatformInfo;

    return-object v0
.end method

.method public getServiceStatus()I
    .locals 1

    .line 106
    iget v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfo;->serviceStatus:I

    return v0
.end method
