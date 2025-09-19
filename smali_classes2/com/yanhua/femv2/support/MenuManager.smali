.class public Lcom/yanhua/femv2/support/MenuManager;
.super Ljava/lang/Object;
.source "MenuManager.java"


# static fields
.field private static functionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation
.end field

.field private static instance:Lcom/yanhua/femv2/support/MenuManager;

.field private static menu:Lcom/yanhua/femv2/xml/mode/Menual;


# instance fields
.field private dirTypeListMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private deletePrivateMenu(Lcom/yanhua/femv2/xml/mode/Menual;)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 154
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "private"

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 157
    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_2

    return-object p1

    .line 159
    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 160
    :goto_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 162
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/support/MenuManager;->deletePrivateMenu(Lcom/yanhua/femv2/xml/mode/Menual;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 164
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 166
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 169
    :cond_4
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/xml/mode/Menual;->setItemArrayObj(Lorg/json/JSONArray;)V

    return-object p1
.end method

.method public static getInstance()Lcom/yanhua/femv2/support/MenuManager;
    .locals 1

    .line 33
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->instance:Lcom/yanhua/femv2/support/MenuManager;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcom/yanhua/femv2/support/MenuManager;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/MenuManager;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/MenuManager;->instance:Lcom/yanhua/femv2/support/MenuManager;

    .line 35
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->instance:Lcom/yanhua/femv2/support/MenuManager;

    return-object v0
.end method

.method private getMenu(Lcom/yanhua/femv2/xml/mode/Menual;J)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 5

    .line 57
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 58
    :goto_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 60
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 62
    check-cast v1, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 63
    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v2

    cmp-long v4, v2, p2

    if-nez v4, :cond_0

    return-object v1

    .line 65
    :cond_0
    invoke-direct {p0, v1, p2, p3}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(Lcom/yanhua/femv2/xml/mode/Menual;J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    return-object v1

    :catch_0
    move-exception v1

    .line 70
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getDirTypeListMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/support/MenuManager;->dirTypeListMap:Ljava/util/Map;

    return-object v0
.end method

.method public getFileList(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/support/MenuManager;->dirTypeListMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/MenuManager;->dirTypeListMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMainPageList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;"
        }
    .end annotation

    .line 97
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->functionList:Ljava/util/List;

    return-object v0
.end method

.method public getMenu(J)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 4

    .line 47
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->menu:Lcom/yanhua/femv2/xml/mode/Menual;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long v3, v1, p1

    if-nez v3, :cond_1

    return-object v0

    .line 51
    :cond_1
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-nez v2, :cond_2

    .line 52
    sget-object p1, Lcom/yanhua/femv2/support/MenuManager;->menu:Lcom/yanhua/femv2/xml/mode/Menual;

    return-object p1

    .line 53
    :cond_2
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->menu:Lcom/yanhua/femv2/xml/mode/Menual;

    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(Lcom/yanhua/femv2/xml/mode/Menual;J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    return-object p1
.end method

.method public getRelationUrl(J)Ljava/lang/String;
    .locals 8

    .line 79
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MenuManager;->getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "entry"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    .line 81
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "address"

    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 82
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "ecu"

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "functionId"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 85
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "lic"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 86
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object p1

    const-string v5, "dev"

    invoke-static {p1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v5, 0x8

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const-string v7, "Business/index.html"

    aput-object v7, v5, v6

    const/4 v6, 0x1

    aput-object v0, v5, v6

    const/4 v0, 0x2

    aput-object p2, v5, v0

    const/4 p2, 0x3

    aput-object v1, v5, p2

    const/4 p2, 0x4

    aput-object v2, v5, p2

    const/4 p2, 0x5

    aput-object v3, v5, p2

    const/4 p2, 0x6

    aput-object v4, v5, p2

    const/4 p2, 0x7

    aput-object p1, v5, p2

    const-string p1, "%s?key=business&entry=%s&upper=1.html&nodeaddress=%s&dbfilename=%s&publicfilename=%s&functionId=%s&lic=%s&dev=%s"

    .line 88
    invoke-static {p1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 1

    .line 43
    sget-object v0, Lcom/yanhua/femv2/support/MenuManager;->menu:Lcom/yanhua/femv2/xml/mode/Menual;

    return-object v0
.end method

.method public isItemCanShow(JLjava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_8

    .line 121
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto/16 :goto_2

    .line 123
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/support/MenuManager;->getMenu(J)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    if-nez p1, :cond_1

    return v0

    .line 126
    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_5

    const/4 p2, 0x0

    .line 128
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_4

    .line 129
    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "ecu"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 130
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "hdp"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 131
    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getNodeObj()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    :cond_2
    if-eqz v1, :cond_3

    return v2

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    return v0

    .line 137
    :cond_5
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_8

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p2, v2, :cond_6

    goto :goto_2

    :cond_6
    const/4 p2, 0x0

    .line 139
    :goto_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p2, v1, :cond_8

    .line 141
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/xml/mode/Menual;

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v3

    invoke-virtual {p0, v3, v4, p3}, Lcom/yanhua/femv2/support/MenuManager;->isItemCanShow(JLjava/util/List;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_7

    return v2

    :catch_0
    move-exception v1

    .line 145
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_7
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_8
    :goto_2
    return v0
.end method

.method public setDirTypeListMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/yanhua/femv2/support/MenuManager;->dirTypeListMap:Ljava/util/Map;

    return-void
.end method

.method public setMainPageList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/other/FunctionItem;",
            ">;)V"
        }
    .end annotation

    .line 94
    sput-object p1, Lcom/yanhua/femv2/support/MenuManager;->functionList:Ljava/util/List;

    return-void
.end method

.method public setMenu(Lcom/yanhua/femv2/xml/mode/Menual;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/MenuManager;->deletePrivateMenu(Lcom/yanhua/femv2/xml/mode/Menual;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/support/MenuManager;->menu:Lcom/yanhua/femv2/xml/mode/Menual;

    return-void
.end method
