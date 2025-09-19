.class public Lnet/sf/json/util/WebUtils;
.super Ljava/lang/Object;
.source "WebUtils.java"


# static fields
.field private static final DEFAULT_WEB_HIJACK_PREVENTION_STRATEGY:Lnet/sf/json/util/WebHijackPreventionStrategy;

.field private static webHijackPreventionStrategy:Lnet/sf/json/util/WebHijackPreventionStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    sget-object v0, Lnet/sf/json/util/WebHijackPreventionStrategy;->INFINITE_LOOP:Lnet/sf/json/util/WebHijackPreventionStrategy;

    sput-object v0, Lnet/sf/json/util/WebUtils;->DEFAULT_WEB_HIJACK_PREVENTION_STRATEGY:Lnet/sf/json/util/WebHijackPreventionStrategy;

    .line 33
    sget-object v0, Lnet/sf/json/util/WebUtils;->DEFAULT_WEB_HIJACK_PREVENTION_STRATEGY:Lnet/sf/json/util/WebHijackPreventionStrategy;

    sput-object v0, Lnet/sf/json/util/WebUtils;->webHijackPreventionStrategy:Lnet/sf/json/util/WebHijackPreventionStrategy;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getWebHijackPreventionStrategy()Lnet/sf/json/util/WebHijackPreventionStrategy;
    .locals 1

    .line 39
    sget-object v0, Lnet/sf/json/util/WebUtils;->webHijackPreventionStrategy:Lnet/sf/json/util/WebHijackPreventionStrategy;

    return-object v0
.end method

.method private static join(Lnet/sf/json/JSONArray;)Ljava/lang/String;
    .locals 4

    .line 93
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    .line 94
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    if-lez v2, :cond_0

    const-string v3, ","

    .line 98
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 100
    :cond_0
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 101
    invoke-static {v3}, Lnet/sf/json/util/WebUtils;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 104
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static protect(Lnet/sf/json/JSON;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-static {p0, v0}, Lnet/sf/json/util/WebUtils;->protect(Lnet/sf/json/JSON;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static protect(Lnet/sf/json/JSON;Z)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 62
    invoke-interface {p0, p1}, Lnet/sf/json/JSON;->toString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->toString(Lnet/sf/json/JSON;)Ljava/lang/String;

    move-result-object p0

    .line 63
    :goto_0
    sget-object p1, Lnet/sf/json/util/WebUtils;->webHijackPreventionStrategy:Lnet/sf/json/util/WebHijackPreventionStrategy;

    invoke-virtual {p1, p0}, Lnet/sf/json/util/WebHijackPreventionStrategy;->protect(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, " "

    .line 108
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-gt v0, v1, :cond_1

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    .line 109
    :cond_1
    :goto_0
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setWebHijackPreventionStrategy(Lnet/sf/json/util/WebHijackPreventionStrategy;)V
    .locals 0

    if-nez p0, :cond_0

    .line 72
    sget-object p0, Lnet/sf/json/util/WebUtils;->DEFAULT_WEB_HIJACK_PREVENTION_STRATEGY:Lnet/sf/json/util/WebHijackPreventionStrategy;

    :cond_0
    sput-object p0, Lnet/sf/json/util/WebUtils;->webHijackPreventionStrategy:Lnet/sf/json/util/WebHijackPreventionStrategy;

    return-void
.end method

.method private static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 149
    instance-of v0, p0, Lnet/sf/json/JSON;

    if-eqz v0, :cond_0

    .line 150
    check-cast p0, Lnet/sf/json/JSON;

    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->toString(Lnet/sf/json/JSON;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :cond_0
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lnet/sf/json/JSON;)Ljava/lang/String;
    .locals 1

    .line 83
    instance-of v0, p0, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 84
    check-cast p0, Lnet/sf/json/JSONObject;

    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->toString(Lnet/sf/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 85
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_1

    .line 86
    check-cast p0, Lnet/sf/json/JSONArray;

    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->toString(Lnet/sf/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 88
    :cond_1
    check-cast p0, Lnet/sf/json/JSONNull;

    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->toString(Lnet/sf/json/JSONNull;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toString(Lnet/sf/json/JSONArray;)Ljava/lang/String;
    .locals 2

    .line 117
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-static {p0}, Lnet/sf/json/util/WebUtils;->join(Lnet/sf/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static toString(Lnet/sf/json/JSONNull;)Ljava/lang/String;
    .locals 0

    .line 124
    invoke-virtual {p0}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toString(Lnet/sf/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 128
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p0

    invoke-virtual {p0}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 133
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 135
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 136
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    const/16 v2, 0x2c

    .line 137
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 139
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 140
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnet/sf/json/util/WebUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v3, 0x3a

    .line 141
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 142
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lnet/sf/json/util/WebUtils;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    const/16 p0, 0x7d

    .line 144
    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 145
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
