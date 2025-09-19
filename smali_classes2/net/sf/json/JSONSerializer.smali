.class public Lnet/sf/json/JSONSerializer;
.super Ljava/lang/Object;
.source "JSONSerializer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toJSON(Ljava/lang/Object;)Lnet/sf/json/JSON;
    .locals 1

    .line 84
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p0

    return-object p0
.end method

.method public static toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;
    .locals 1

    if-nez p0, :cond_0

    .line 99
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p0

    goto :goto_0

    .line 100
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_1

    .line 101
    check-cast p0, Lnet/sf/json/JSONString;

    invoke-static {p0, p1}, Lnet/sf/json/JSONSerializer;->toJSON(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p0

    goto :goto_0

    .line 102
    :cond_1
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 103
    check-cast p0, Ljava/lang/String;

    invoke-static {p0, p1}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p0

    goto :goto_0

    .line 104
    :cond_2
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 105
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    goto :goto_0

    .line 108
    :cond_3
    :try_start_0
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 110
    :catch_0
    instance-of v0, p0, Lnet/sf/json/util/JSONTokener;

    if-eqz v0, :cond_4

    .line 111
    move-object v0, p0

    check-cast v0, Lnet/sf/json/util/JSONTokener;

    invoke-virtual {v0}, Lnet/sf/json/util/JSONTokener;->reset()V

    .line 113
    :cond_4
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static toJSON(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;
    .locals 1

    const-string v0, "["

    .line 136
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string v0, "{"

    .line 138
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 139
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p1, "null"

    .line 140
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 141
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p0

    :goto_0
    return-object p0

    .line 143
    :cond_2
    new-instance p0, Lnet/sf/json/JSONException;

    const-string p1, "Invalid JSON String"

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static toJSON(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;
    .locals 0

    .line 126
    invoke-interface {p0}, Lnet/sf/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p0

    return-object p0
.end method

.method public static toJava(Lnet/sf/json/JSON;)Ljava/lang/Object;
    .locals 1

    .line 42
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONSerializer;->toJava(Lnet/sf/json/JSON;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toJava(Lnet/sf/json/JSON;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    .line 56
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 62
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_2

    .line 63
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getArrayMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 64
    check-cast p0, Lnet/sf/json/JSONArray;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    .line 66
    :cond_1
    check-cast p0, Lnet/sf/json/JSONArray;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object p0

    goto :goto_0

    .line 69
    :cond_2
    check-cast p0, Lnet/sf/json/JSONObject;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method
