.class public Lcom/yanhua/femv2/model/tech/UserInfoManager;
.super Ljava/lang/Object;
.source "UserInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;
    }
.end annotation


# static fields
.field private static final MANAGER_TYPE_SALEMEN:I = 0x0

.field private static final MANAGER_TYPE_TEACHMEN:I = 0x1

.field static isNotify:Z

.field static final lock:Ljava/lang/Object;

.field static userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->lock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 39
    sput-boolean v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->isNotify:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)Z
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->updateUserInfoWithServer(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ljava/lang/Object;)Ljava/util/Map;
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsAndSort(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(ILjava/util/Map;)V
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->synFriends(ILjava/util/Map;)V

    return-void
.end method

.method static synthetic access$300(ILjava/lang/Object;ZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
    .locals 0

    .line 33
    invoke-static {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->processManagerFromServer(ILjava/lang/Object;ZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method

.method public static getAdminList()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation

    .line 247
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfoList(I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 248
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 249
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 250
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 252
    :try_start_0
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    const-string v4, "id"

    .line 253
    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "nick_name"

    .line 254
    invoke-static {v3, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "avatar"

    .line 255
    invoke-static {v3, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 256
    new-instance v6, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-direct {v6, v4, v5, v3}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 258
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v2

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getFriends(ILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
    .locals 3

    .line 130
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsAndSortFromDB(I)Ljava/util/Map;

    move-result-object v0

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 133
    invoke-interface {p1, v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onSuccess(Ljava/lang/Object;Z)V

    goto :goto_0

    :cond_0
    const-string v0, "Local data error"

    .line 135
    invoke-interface {p1, v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    .line 139
    :cond_1
    :goto_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;

    invoke-direct {v2, p1, p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;-><init>(Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;I)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getFriendList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private static getFriendsAndSort(Ljava/lang/Object;)Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;"
        }
    .end annotation

    .line 464
    :try_start_0
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "friends"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    .line 469
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 470
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 471
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 472
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 474
    :try_start_1
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 475
    new-instance v10, Ljava/util/ArrayList;

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v10, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    const/4 v11, 0x0

    .line 476
    :goto_1
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    if-ge v11, v3, :cond_0

    .line 479
    :try_start_2
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    .line 484
    :try_start_3
    new-instance v12, Lcom/yanhua/femv2/model/tech/UserInfo;

    const-string v4, "userId"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "nickName"

    .line 485
    invoke-static {v3, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "icon"

    .line 486
    invoke-static {v3, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "userName"

    .line 487
    invoke-static {v3, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v3, v12

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    new-instance v3, Lcom/yanhua/femv2/model/tech/UserInfoManager$7;

    invoke-direct {v3}, Lcom/yanhua/femv2/model/tech/UserInfoManager$7;-><init>()V

    invoke-static {v10, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_2

    :catch_0
    move-exception v3

    .line 481
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 498
    :cond_0
    invoke-interface {v1, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    move-exception v2

    .line 500
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :cond_1
    return-object v1

    :catch_2
    move-exception p0

    .line 466
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getFriendsAndSortFromDB(I)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;"
        }
    .end annotation

    .line 514
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getFriendList(I)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 515
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 516
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 517
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 518
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 521
    :try_start_0
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 522
    new-instance v5, Lcom/yanhua/femv2/model/tech/UserInfo;

    const-string v6, "id"

    .line 523
    invoke-static {v4, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    const-string v7, "nick_name"

    .line 524
    invoke-static {v4, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "avatar"

    .line 525
    invoke-static {v4, v8}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "account"

    .line 526
    invoke-static {v4, v9}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    invoke-virtual {v5}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/GetInitial;->getGBKpy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 529
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 530
    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->setCapWords(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const-string v4, "#"

    .line 532
    invoke-virtual {v5, v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->setCapWords(Ljava/lang/String;)V

    .line 534
    :goto_1
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v4

    .line 536
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 539
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_4

    .line 542
    new-instance p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$8;

    invoke-direct {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager$8;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 549
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 550
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getCapWords()Ljava/lang/String;

    move-result-object v2

    .line 551
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 552
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/UserInfo;->getCapWords()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 554
    new-instance v4, Lcom/yanhua/femv2/model/tech/UserInfoManager$9;

    invoke-direct {v4}, Lcom/yanhua/femv2/model/tech/UserInfoManager$9;-><init>()V

    invoke-static {p0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 560
    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 562
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/UserInfo;->getCapWords()Ljava/lang/String;

    move-result-object v2

    .line 563
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 565
    :cond_2
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 570
    :cond_3
    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfoManager$10;

    invoke-direct {v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$10;-><init>()V

    invoke-static {p0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 576
    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-object v0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFriendsSyn(IZ)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 177
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsAndSortFromDB(I)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 179
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServer;->getFriendListSyn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 181
    invoke-static {p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsAndSort(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 183
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;-><init>(ILjava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    return-object p1

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getManagerIdsFromLocalDB(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 401
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserIdByRole(I)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 405
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 406
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 408
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    const-string v4, "id"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v4, :cond_1

    return-object v0

    .line 411
    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 413
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-object v0

    :cond_2
    return-object v1
.end method

.method private static getManagerIdsFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z
    .locals 1

    .line 283
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerIdsFromLocalDB(I)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    if-eqz p3, :cond_0

    const-string p0, "Load management list failed"

    .line 286
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_0
    return v0

    :cond_1
    if-eqz p1, :cond_4

    .line 290
    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerIdsFromLocalDB(I)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_3

    if-eqz p3, :cond_2

    const-string p0, "Load administrator list failed"

    .line 293
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_2
    return v0

    .line 296
    :cond_3
    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_4
    if-eqz p3, :cond_5

    .line 299
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->listInt2string(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p3, p1, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onSuccess(Ljava/lang/Object;Z)V

    .line 301
    :cond_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_6

    const/4 v0, 0x1

    :cond_6
    return v0
.end method

.method public static getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x3

    :goto_1
    and-int/lit8 v2, p3, 0x1

    if-lez v2, :cond_3

    if-eqz p2, :cond_2

    .line 204
    invoke-static {v0, p1, v1, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerIdsFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z

    move-result v1

    goto :goto_2

    .line 206
    :cond_2
    invoke-static {v0, p1, v1, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserInfoListFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z

    move-result v1

    :cond_3
    :goto_2
    and-int/lit8 v2, p3, 0x2

    if-lez v2, :cond_6

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    and-int/2addr p3, v1

    if-ne p3, v1, :cond_4

    return-void

    :cond_4
    if-eqz p0, :cond_5

    .line 214
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p0

    new-instance p3, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;

    invoke-direct {p3, v0, p1, p2, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;-><init>(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    invoke-virtual {p0, p1, p3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getSalesmenList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_3

    .line 227
    :cond_5
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p0

    new-instance p3, Lcom/yanhua/femv2/model/tech/UserInfoManager$5;

    invoke-direct {p3, v0, p1, p2, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager$5;-><init>(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    invoke-virtual {p0, p1, p3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getTechniciansList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_6
    :goto_3
    return-void
.end method

.method private static getManagerListLocalProcess(ILorg/json/JSONArray;)Z
    .locals 8

    .line 421
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 424
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    .line 425
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 427
    :try_start_0
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v5, "userId"

    .line 428
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    const-string v6, "userName"

    .line 429
    invoke-static {v4, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "userIcon"

    .line 430
    invoke-static {v4, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 431
    new-instance v7, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-direct {v7, v5, v6, v4}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 432
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v7

    invoke-virtual {v7, v5, v6, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 436
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 441
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [I

    .line 442
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 443
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 445
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;-><init>(I[I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static getUserBaseInfo(I)Lcom/yanhua/femv2/model/tech/UserInfo;
    .locals 2

    const/4 v0, 0x0

    .line 48
    sput-boolean v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->isNotify:Z

    .line 49
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    sget-object p0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->lock:Ljava/lang/Object;

    monitor-enter p0

    .line 83
    :goto_0
    :try_start_0
    sget-boolean v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->isNotify:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 85
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 87
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 90
    :cond_0
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 92
    sget-object p0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    return-object p0

    :catchall_0
    move-exception v0

    .line 90
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public static getUserBaseInfo(Ljava/lang/String;)Lcom/yanhua/femv2/model/tech/UserInfo;
    .locals 0

    .line 100
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserBaseInfo(I)Lcom/yanhua/femv2/model/tech/UserInfo;

    move-result-object p0

    return-object p0
.end method

.method public static getUserDetailInfo(I)Lcom/yanhua/femv2/model/tech/DetailInfo;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getUserDetailInfo(Ljava/lang/String;)Lcom/yanhua/femv2/model/tech/DetailInfo;
    .locals 1

    .line 118
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 120
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserDetailInfo(I)Lcom/yanhua/femv2/model/tech/DetailInfo;

    move-result-object p0

    return-object p0
.end method

.method private static getUserInfoListFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z
    .locals 3

    .line 305
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfoList(I)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    if-eqz p3, :cond_0

    const-string p0, "Load management list failed"

    .line 308
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_0
    return v0

    :cond_1
    if-eqz p1, :cond_4

    .line 312
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfoList(I)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_3

    if-eqz p3, :cond_2

    const-string p0, "Load administrator list failed"

    .line 315
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_2
    return v0

    :cond_3
    const/4 v1, 0x0

    .line 318
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 320
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 322
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 326
    :cond_4
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->jsonArray2User(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_6

    if-eqz p3, :cond_5

    .line 329
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onSuccess(Ljava/lang/Object;Z)V

    :cond_5
    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p3, :cond_7

    const-string p0, "Load user info list failed"

    .line 333
    invoke-interface {p3, p0, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_7
    return v0
.end method

.method private static jsonArray2User(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation

    .line 338
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 339
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 341
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "id"

    .line 342
    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string v4, "nick_name"

    .line 343
    invoke-static {v2, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "avatar"

    .line 344
    invoke-static {v2, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 345
    new-instance v5, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-direct {v5, v3, v4, v2}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 347
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    return-object v0
.end method

.method private static listInt2string(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 388
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 389
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 390
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static processManagerFromServer(ILjava/lang/Object;ZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
    .locals 2

    .line 270
    check-cast p1, Lorg/json/JSONArray;

    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerListLocalProcess(ILorg/json/JSONArray;)Z

    const-wide/16 v0, 0x64

    .line 272
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 274
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    if-eqz p3, :cond_0

    .line 277
    invoke-static {p0, p2, p1, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerIdsFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z

    goto :goto_1

    .line 279
    :cond_0
    invoke-static {p0, p2, p1, p4}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserInfoListFromLocalDB(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)Z

    :goto_1
    return-void
.end method

.method private static synFriends(ILjava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 584
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 585
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    .line 586
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 587
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 588
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 589
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 590
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 592
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v5

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v6

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAccount()Ljava/lang/String;

    move-result-object v7

    .line 593
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v9

    .line 592
    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 594
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 596
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v4

    const/4 v5, 0x2

    invoke-virtual {v1, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_0

    .line 602
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->resetFriends(ILjava/util/List;)J

    .line 605
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    invoke-virtual {p1, p0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->resetRelation(ILandroid/util/SparseIntArray;)J

    return-void
.end method

.method private static updateUserInfoWithServer(I)Z
    .locals 15

    const/4 v0, 0x0

    if-gez p0, :cond_0

    return v0

    .line 358
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserPersonalInfoSyn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    .line 360
    invoke-static {p0, v1}, Lcom/yanhua/femv2/model/tech/DetailInfo;->obtainWithNetJson(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/DetailInfo;

    move-result-object p0

    .line 363
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getZoneCode()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_1

    .line 365
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getZoneCode()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 367
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v3

    .line 368
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getNickName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v5

    .line 367
    invoke-virtual {v2, v3, v4, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J

    const-string v2, "+"

    .line 369
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 371
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getUserId()I

    move-result v5

    .line 372
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getNickName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAvatar()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getRealName()Ljava/lang/String;

    move-result-object v8

    .line 373
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getSex()I

    move-result v9

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getContact()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getEmail()Ljava/lang/String;

    move-result-object v11

    .line 374
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getCompany()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/DetailInfo;->getAddress()Ljava/lang/String;

    move-result-object v13

    .line 375
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 371
    invoke-virtual/range {v4 .. v14}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 377
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method
