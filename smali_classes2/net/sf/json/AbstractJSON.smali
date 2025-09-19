.class abstract Lnet/sf/json/AbstractJSON;
.super Ljava/lang/Object;
.source "AbstractJSON.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sf/json/AbstractJSON$CycleSet;
    }
.end annotation


# static fields
.field static synthetic class$java$lang$Class:Ljava/lang/Class;

.field static synthetic class$net$sf$json$AbstractJSON:Ljava/lang/Class;

.field private static cycleSet:Lnet/sf/json/AbstractJSON$CycleSet;

.field private static final log:Lorg/apache/commons/logging/Log;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    new-instance v0, Lnet/sf/json/AbstractJSON$CycleSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lnet/sf/json/AbstractJSON$CycleSet;-><init>(Lnet/sf/json/AbstractJSON$1;)V

    sput-object v0, Lnet/sf/json/AbstractJSON;->cycleSet:Lnet/sf/json/AbstractJSON$CycleSet;

    .line 53
    sget-object v0, Lnet/sf/json/AbstractJSON;->class$net$sf$json$AbstractJSON:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "net.sf.json.AbstractJSON"

    invoke-static {v0}, Lnet/sf/json/AbstractJSON;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/AbstractJSON;->class$net$sf$json$AbstractJSON:Ljava/lang/Class;

    :cond_0
    invoke-static {v0}, Lorg/apache/commons/logging/LogFactory;->getLog(Ljava/lang/Class;)Lorg/apache/commons/logging/Log;

    move-result-object v0

    sput-object v0, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static addInstance(Ljava/lang/Object;)Z
    .locals 1

    .line 63
    invoke-static {}, Lnet/sf/json/AbstractJSON;->getCycleSet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 53
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected static fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 70
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 72
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 75
    :try_start_0
    invoke-interface {v0}, Lnet/sf/json/util/JsonEventListener;->onArrayEnd()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 77
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 87
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 89
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 92
    :try_start_0
    invoke-interface {v0}, Lnet/sf/json/util/JsonEventListener;->onArrayStart()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 94
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 107
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 109
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 112
    :try_start_0
    invoke-interface {v0, p0, p1}, Lnet/sf/json/util/JsonEventListener;->onElementAdded(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 114
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 126
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 128
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 131
    :try_start_0
    invoke-interface {v0, p0}, Lnet/sf/json/util/JsonEventListener;->onError(Lnet/sf/json/JSONException;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 133
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 143
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 145
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 148
    :try_start_0
    invoke-interface {v0}, Lnet/sf/json/util/JsonEventListener;->onObjectEnd()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 150
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 160
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {p0}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 162
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 165
    :try_start_0
    invoke-interface {v0}, Lnet/sf/json/util/JsonEventListener;->onObjectStart()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 167
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V
    .locals 2

    .line 182
    invoke-virtual {p3}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {p3}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    .line 184
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 187
    :try_start_0
    invoke-interface {v0, p0, p1, p2}, Lnet/sf/json/util/JsonEventListener;->onPropertySet(Ljava/lang/String;Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 189
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static fireWarnEvent(Ljava/lang/String;Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 201
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isEventTriggeringEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJsonEventListeners()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 203
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 204
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/util/JsonEventListener;

    .line 206
    :try_start_0
    invoke-interface {v0, p0}, Lnet/sf/json/util/JsonEventListener;->onWarning(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 208
    sget-object v1, Lnet/sf/json/AbstractJSON;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static getCycleSet()Ljava/util/Set;
    .locals 1

    .line 284
    sget-object v0, Lnet/sf/json/AbstractJSON;->cycleSet:Lnet/sf/json/AbstractJSON$CycleSet;

    invoke-virtual {v0}, Lnet/sf/json/AbstractJSON$CycleSet;->getSet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method protected static removeInstance(Ljava/lang/Object;)V
    .locals 1

    .line 218
    invoke-static {}, Lnet/sf/json/AbstractJSON;->getCycleSet()Ljava/util/Set;

    move-result-object v0

    .line 219
    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 220
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    if-nez p0, :cond_0

    .line 221
    sget-object p0, Lnet/sf/json/AbstractJSON;->cycleSet:Lnet/sf/json/AbstractJSON$CycleSet;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected _processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    .line 226
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    return-object p1

    .line 228
    :cond_0
    sget-object v0, Lnet/sf/json/AbstractJSON;->class$java$lang$Class:Ljava/lang/Class;

    if-nez v0, :cond_1

    const-string v0, "java.lang.Class"

    invoke-static {v0}, Lnet/sf/json/AbstractJSON;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/AbstractJSON;->class$java$lang$Class:Ljava/lang/Class;

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_13

    instance-of v0, p1, Ljava/lang/Class;

    if-eqz v0, :cond_2

    goto/16 :goto_0

    .line 230
    :cond_2
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 231
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 232
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lnet/sf/json/JSONFunction;->parse(Ljava/lang/String;)Lnet/sf/json/JSONFunction;

    move-result-object p1

    :cond_3
    return-object p1

    .line 235
    :cond_4
    instance-of v0, p1, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_5

    .line 236
    check-cast p1, Lnet/sf/json/JSONString;

    invoke-static {p1, p2}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p1

    return-object p1

    .line 237
    :cond_5
    instance-of v0, p1, Lnet/sf/json/JSON;

    if-eqz v0, :cond_6

    .line 238
    invoke-static {p1, p2}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p1

    return-object p1

    .line 239
    :cond_6
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 240
    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1

    .line 241
    :cond_7
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 242
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 243
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->hasQuotes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 244
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 245
    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 246
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const-string v0, "["

    .line 248
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "]"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p2

    :cond_9
    const-string v0, "{"

    .line 251
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "}"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    return-object p2

    :cond_a
    return-object p1

    .line 255
    :cond_b
    invoke-static {p1, p2}, Lnet/sf/json/util/JSONUtils;->isJsonKeyword(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 256
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->isJavascriptCompliant()Z

    move-result p2

    if-eqz p2, :cond_c

    const-string p2, "undefined"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 257
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    :cond_c
    return-object p1

    .line 260
    :cond_d
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 262
    :try_start_0
    invoke-static {p1, p2}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p1
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_e
    return-object p1

    .line 268
    :cond_f
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 269
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 270
    check-cast p1, Ljava/lang/Number;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->transformNumber(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    return-object p1

    .line 271
    :cond_10
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p1

    .line 274
    :cond_11
    invoke-static {p1, p2}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    .line 275
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result p2

    if-eqz p2, :cond_12

    .line 276
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    :cond_12
    return-object p1

    .line 229
    :cond_13
    :goto_0
    check-cast p1, Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
