.class public Lio/rong/imlib/model/UserOnlineStatusInfoList;
.super Ljava/lang/Object;
.source "UserOnlineStatusInfoList.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UserOnlineStatusInfoList"


# instance fields
.field private userStatusInfoList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/UserOnlineStatusInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 7

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    .line 20
    iget-object v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 23
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 25
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "us"

    .line 26
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 27
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 28
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 29
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "p"

    .line 30
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 31
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_2

    const/4 v4, 0x0

    .line 32
    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 33
    new-instance v5, Lio/rong/imlib/model/UserOnlineStatusInfo;

    invoke-direct {v5, v2, v4}, Lio/rong/imlib/model/UserOnlineStatusInfo;-><init>(Lorg/json/JSONObject;I)V

    .line 34
    iget-object v6, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    if-eqz v6, :cond_1

    .line 35
    iget-object v6, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 39
    :cond_2
    iget-object v3, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    new-instance v4, Lio/rong/imlib/model/UserOnlineStatusInfo;

    invoke-direct {v4, v2, v0}, Lio/rong/imlib/model/UserOnlineStatusInfo;-><init>(Lorg/json/JSONObject;I)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    :cond_4
    return-void
.end method


# virtual methods
.method public getList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/UserOnlineStatusInfo;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lio/rong/imlib/model/UserOnlineStatusInfoList;->userStatusInfoList:Ljava/util/ArrayList;

    return-object v0
.end method
