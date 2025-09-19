.class public final Lnet/sf/json/util/JSONUtils;
.super Ljava/lang/Object;
.source "JSONUtils.java"


# static fields
.field public static final DOUBLE_QUOTE:Ljava/lang/String; = "\""

.field private static final FUNCTION_BODY_PATTERN:Ljava/lang/String; = "^function[ ]?\\(.*?\\)[ \n\t]*\\{(.*?)\\}$"

.field private static final FUNCTION_HEADER_PATTERN:Ljava/lang/String; = "^function[ ]?\\(.*?\\)$"

.field private static final FUNCTION_PARAMS_PATTERN:Ljava/lang/String; = "^function[ ]?\\((.*?)\\).*"

.field private static final FUNCTION_PATTERN:Ljava/lang/String; = "^function[ ]?\\(.*?\\)[ \n\t]*\\{.*?\\}$"

.field private static final FUNCTION_PREFIX:Ljava/lang/String; = "function"

.field public static final SINGLE_QUOTE:Ljava/lang/String; = "\'"

.field static synthetic class$java$lang$Boolean:Ljava/lang/Class;

.field static synthetic class$java$lang$Character:Ljava/lang/Class;

.field static synthetic class$java$lang$Double:Ljava/lang/Class;

.field static synthetic class$java$lang$Float:Ljava/lang/Class;

.field static synthetic class$java$lang$Integer:Ljava/lang/Class;

.field static synthetic class$java$lang$Long:Ljava/lang/Class;

.field static synthetic class$java$lang$Number:Ljava/lang/Class;

.field static synthetic class$java$lang$Object:Ljava/lang/Class;

.field static synthetic class$java$lang$String:Ljava/lang/Class;

.field static synthetic class$java$math$BigDecimal:Ljava/lang/Class;

.field static synthetic class$java$math$BigInteger:Ljava/lang/Class;

.field static synthetic class$java$util$Collection:Ljava/lang/Class;

.field static synthetic class$java$util$List:Ljava/lang/Class;

.field static synthetic class$net$sf$json$JSONArray:Ljava/lang/Class;

.field static synthetic class$net$sf$json$JSONFunction:Ljava/lang/Class;

.field private static final morpherRegistry:Lnet/sf/ezmorph/MorpherRegistry;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 61
    new-instance v0, Lnet/sf/ezmorph/MorpherRegistry;

    invoke-direct {v0}, Lnet/sf/ezmorph/MorpherRegistry;-><init>()V

    sput-object v0, Lnet/sf/json/util/JSONUtils;->morpherRegistry:Lnet/sf/ezmorph/MorpherRegistry;

    .line 65
    sget-object v0, Lnet/sf/json/util/JSONUtils;->morpherRegistry:Lnet/sf/ezmorph/MorpherRegistry;

    invoke-static {v0}, Lnet/sf/ezmorph/MorphUtils;->registerStandardMorphers(Lnet/sf/ezmorph/MorpherRegistry;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 824
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 174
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

.method public static convertToJavaIdentifier(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 75
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/util/JSONUtils;->convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;
    .locals 0

    .line 86
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJavaIdentifierTransformer()Lnet/sf/json/util/JavaIdentifierTransformer;

    move-result-object p1

    invoke-virtual {p1, p0}, Lnet/sf/json/util/JavaIdentifierTransformer;->transformToJavaIdentifier(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 91
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 89
    throw p0
.end method

.method public static doubleToString(D)Ljava/lang/String;
    .locals 1

    .line 103
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 109
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    .line 110
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-lez p1, :cond_2

    const/16 p1, 0x65

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_2

    const/16 p1, 0x45

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_2

    :goto_0
    const-string p1, "0"

    .line 111
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 112
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p1, "."

    .line 114
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 115
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0

    :cond_3
    :goto_1
    const-string p0, "null"

    return-object p0
.end method

.method public static getFunctionBody(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    const-string v1, "^function[ ]?\\(.*?\\)[ \n\t]*\\{(.*?)\\}$"

    .line 125
    invoke-static {v1, v0}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;Z)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object v1

    invoke-interface {v1, p0, v0}, Lnet/sf/json/regexp/RegexpMatcher;->getGroupIfMatches(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFunctionParams(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    const-string v1, "^function[ ]?\\((.*?)\\).*"

    .line 132
    invoke-static {v1, v0}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;Z)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object v1

    invoke-interface {v1, p0, v0}, Lnet/sf/json/regexp/RegexpMatcher;->getGroupIfMatches(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInnerComponentType(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 1

    .line 139
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 142
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->getInnerComponentType(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method public static getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;
    .locals 1

    .line 149
    sget-object v0, Lnet/sf/json/util/JSONUtils;->morpherRegistry:Lnet/sf/ezmorph/MorpherRegistry;

    return-object v0
.end method

.method public static getProperties(Lnet/sf/json/JSONObject;)Ljava/util/Map;
    .locals 4

    .line 156
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 157
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 158
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 163
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->getTypeClass(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static getTypeClass(Ljava/lang/Object;)Ljava/lang/Class;
    .locals 3

    .line 173
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "java.lang.Object"

    if-eqz v0, :cond_1

    .line 174
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Object:Ljava/lang/Class;

    if-nez p0, :cond_0

    invoke-static {v1}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Object:Ljava/lang/Class;

    :cond_0
    return-object p0

    .line 175
    :cond_1
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 176
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$util$List:Ljava/lang/Class;

    if-nez p0, :cond_2

    const-string p0, "java.util.List"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$util$List:Ljava/lang/Class;

    :cond_2
    return-object p0

    .line 177
    :cond_3
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 178
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$net$sf$json$JSONFunction:Ljava/lang/Class;

    if-nez p0, :cond_4

    const-string p0, "net.sf.json.JSONFunction"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$net$sf$json$JSONFunction:Ljava/lang/Class;

    :cond_4
    return-object p0

    .line 179
    :cond_5
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 180
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Boolean:Ljava/lang/Class;

    if-nez p0, :cond_6

    const-string p0, "java.lang.Boolean"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Boolean:Ljava/lang/Class;

    :cond_6
    return-object p0

    .line 181
    :cond_7
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Unsupported type"

    if-eqz v0, :cond_14

    .line 182
    check-cast p0, Ljava/lang/Number;

    .line 183
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isInteger(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 184
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Integer:Ljava/lang/Class;

    if-nez p0, :cond_8

    const-string p0, "java.lang.Integer"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Integer:Ljava/lang/Class;

    :cond_8
    return-object p0

    .line 185
    :cond_9
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isLong(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 186
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Long:Ljava/lang/Class;

    if-nez p0, :cond_a

    const-string p0, "java.lang.Long"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Long:Ljava/lang/Class;

    :cond_a
    return-object p0

    .line 187
    :cond_b
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isFloat(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 188
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Float:Ljava/lang/Class;

    if-nez p0, :cond_c

    const-string p0, "java.lang.Float"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Float:Ljava/lang/Class;

    :cond_c
    return-object p0

    .line 189
    :cond_d
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBigInteger(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 190
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$math$BigInteger:Ljava/lang/Class;

    if-nez p0, :cond_e

    const-string p0, "java.math.BigInteger"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$math$BigInteger:Ljava/lang/Class;

    :cond_e
    return-object p0

    .line 191
    :cond_f
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBigDecimal(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 192
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$math$BigDecimal:Ljava/lang/Class;

    if-nez p0, :cond_10

    const-string p0, "java.math.BigDecimal"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$math$BigDecimal:Ljava/lang/Class;

    :cond_10
    return-object p0

    .line 193
    :cond_11
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isDouble(Ljava/lang/Number;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 194
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Double:Ljava/lang/Class;

    if-nez p0, :cond_12

    const-string p0, "java.lang.Double"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Double:Ljava/lang/Class;

    :cond_12
    return-object p0

    .line 196
    :cond_13
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 198
    :cond_14
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 199
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    if-nez p0, :cond_15

    const-string p0, "java.lang.String"

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    :cond_15
    return-object p0

    .line 200
    :cond_16
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isObject(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 201
    sget-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Object:Ljava/lang/Class;

    if-nez p0, :cond_17

    invoke-static {v1}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    sput-object p0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Object:Ljava/lang/Class;

    :cond_17
    return-object p0

    .line 203
    :cond_18
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static hasQuotes(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 570
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "\'"

    .line 573
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    :goto_0
    return v0
.end method

.method public static hashCode(Ljava/lang/Object;)I
    .locals 1

    if-nez p0, :cond_0

    .line 216
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p0

    invoke-virtual {p0}, Lnet/sf/json/JSONNull;->hashCode()I

    move-result p0

    return p0

    .line 218
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSON;

    if-nez v0, :cond_2

    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_2

    instance-of v0, p0, Lnet/sf/json/JSONFunction;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 221
    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0

    .line 219
    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public static isArray(Ljava/lang/Class;)Z
    .locals 1

    if-eqz p0, :cond_3

    .line 230
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$util$Collection:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.util.Collection"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$util$Collection:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$net$sf$json$JSONArray:Ljava/lang/Class;

    if-nez v0, :cond_1

    const-string v0, "net.sf.json.JSONArray"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$net$sf$json$JSONArray:Ljava/lang/Class;

    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isArray(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 238
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    instance-of v0, p0, Ljava/util/Collection;

    if-nez v0, :cond_2

    instance-of p0, p0, Lnet/sf/json/JSONArray;

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isBigDecimal(Ljava/lang/Number;)Z
    .locals 2

    .line 722
    instance-of v0, p0, Ljava/math/BigDecimal;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 726
    :cond_0
    :try_start_0
    new-instance v0, Ljava/math/BigDecimal;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isBigInteger(Ljava/lang/Number;)Z
    .locals 2

    .line 740
    instance-of v0, p0, Ljava/math/BigInteger;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 744
    :cond_0
    :try_start_0
    new-instance v0, Ljava/math/BigInteger;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isBoolean(Ljava/lang/Class;)Z
    .locals 1

    if-eqz p0, :cond_2

    .line 249
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Boolean:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.Boolean"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Boolean:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isBoolean(Ljava/lang/Object;)Z
    .locals 1

    .line 257
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isDouble(Ljava/lang/Class;)Z
    .locals 1

    if-eqz p0, :cond_2

    .line 267
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Double:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.Double"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Double:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isDouble(Ljava/lang/Number;)Z
    .locals 4

    .line 758
    instance-of v0, p0, Ljava/lang/Double;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 762
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 763
    invoke-static {v2, v3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr p0, v1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isFloat(Ljava/lang/Number;)Z
    .locals 2

    .line 776
    instance-of v0, p0, Ljava/lang/Float;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 780
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    .line 781
    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr p0, v1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isFunction(Ljava/lang/Object;)Z
    .locals 3

    .line 277
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 278
    check-cast p0, Ljava/lang/String;

    const-string v0, "function"

    .line 279
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "^function[ ]?\\(.*?\\)[ \n\t]*\\{.*?\\}$"

    invoke-static {v0, v2}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;Z)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object v0

    invoke-interface {v0, p0}, Lnet/sf/json/regexp/RegexpMatcher;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 281
    :cond_1
    instance-of p0, p0, Lnet/sf/json/JSONFunction;

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public static isFunctionHeader(Ljava/lang/Object;)Z
    .locals 3

    .line 292
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 293
    check-cast p0, Ljava/lang/String;

    const-string v0, "function"

    .line 294
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const-string v0, "^function[ ]?\\(.*?\\)$"

    invoke-static {v0, v2}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;Z)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object v0

    invoke-interface {v0, p0}, Lnet/sf/json/regexp/RegexpMatcher;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private static isInteger(Ljava/lang/Number;)Z
    .locals 2

    .line 794
    instance-of v0, p0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 798
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isJavaIdentifier(Ljava/lang/String;)Z
    .locals 4

    .line 303
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    const/4 v2, 0x1

    .line 306
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 307
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v3

    if-nez v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public static isJsonKeyword(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "null"

    .line 581
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "false"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isJavascriptCompliant()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "undefined"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isLong(Ljava/lang/Number;)Z
    .locals 2

    .line 812
    instance-of v0, p0, Ljava/lang/Long;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 816
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNull(Ljava/lang/Object;)Z
    .locals 1

    .line 318
    instance-of v0, p0, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 319
    check-cast p0, Lnet/sf/json/JSONObject;

    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result p0

    return p0

    .line 321
    :cond_0
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isNumber(Ljava/lang/Class;)Z
    .locals 1

    if-eqz p0, :cond_2

    .line 329
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Number:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.Number"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Number:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isNumber(Ljava/lang/Object;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 339
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_5

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_5

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_5

    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_5

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_5

    :cond_4
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_6

    :cond_5
    const/4 p0, 0x1

    return p0

    .line 348
    :cond_6
    instance-of p0, p0, Ljava/lang/Number;

    return p0
.end method

.method public static isObject(Ljava/lang/Object;)Z
    .locals 1

    .line 355
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isString(Ljava/lang/Class;)Z
    .locals 1

    if-eqz p0, :cond_3

    .line 363
    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.String"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Character:Ljava/lang/Class;

    if-nez v0, :cond_1

    const-string v0, "java.lang.Character"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$Character:Ljava/lang/Class;

    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isString(Ljava/lang/Object;)Z
    .locals 2

    .line 371
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_2

    instance-of v0, p0, Ljava/lang/Character;

    if-nez v0, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_2

    sget-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.String"

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lnet/sf/json/util/JSONUtils;->class$java$lang$String:Ljava/lang/Class;

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static mayBeJSON(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_2

    const-string v0, "null"

    .line 389
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static newDynaBean(Lnet/sf/json/JSONObject;)Lorg/apache/commons/beanutils/DynaBean;
    .locals 1

    .line 400
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/util/JSONUtils;->newDynaBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Lorg/apache/commons/beanutils/DynaBean;

    move-result-object p0

    return-object p0
.end method

.method public static newDynaBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Lorg/apache/commons/beanutils/DynaBean;
    .locals 4

    .line 409
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->getProperties(Lnet/sf/json/JSONObject;)Ljava/util/Map;

    move-result-object p0

    .line 410
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 411
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 412
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 413
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 414
    invoke-static {v1}, Lnet/sf/json/util/JSONUtils;->isJavaIdentifier(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 415
    invoke-static {v1, p1}, Lnet/sf/json/util/JSONUtils;->convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;

    move-result-object v2

    .line 416
    invoke-virtual {v2, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    .line 417
    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 421
    :cond_1
    new-instance p1, Lnet/sf/ezmorph/bean/MorphDynaClass;

    invoke-direct {p1, p0}, Lnet/sf/ezmorph/bean/MorphDynaClass;-><init>(Ljava/util/Map;)V

    .line 424
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/ezmorph/bean/MorphDynaClass;->newInstance()Lorg/apache/commons/beanutils/DynaBean;

    move-result-object p0

    check-cast p0, Lnet/sf/ezmorph/bean/MorphDynaBean;

    .line 425
    invoke-virtual {p0, p1}, Lnet/sf/ezmorph/bean/MorphDynaBean;->setDynaBeanClass(Lnet/sf/ezmorph/bean/MorphDynaClass;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 427
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static numberToString(Ljava/lang/Number;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_2

    .line 443
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 447
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    .line 448
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    const/16 v0, 0x65

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    const/16 v0, 0x45

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    :goto_0
    const-string v0, "0"

    .line 449
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 450
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string v0, "."

    .line 452
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 453
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    .line 441
    :cond_2
    new-instance p0, Lnet/sf/json/JSONException;

    const-string v0, "Null pointer"

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 472
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    if-eqz p0, :cond_8

    .line 475
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    .line 482
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 483
    new-instance v1, Ljava/lang/StringBuffer;

    mul-int/lit8 v2, v0, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 485
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/16 v2, 0x406

    new-array v2, v2, [C

    const/16 v3, 0x22

    .line 488
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v5, v0, :cond_7

    const/16 v8, 0x400

    if-le v6, v8, :cond_2

    .line 491
    invoke-virtual {v1, v2, v4, v6}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    const/4 v6, 0x0

    .line 495
    :cond_2
    aget-char v8, p0, v5

    const/16 v9, 0x5c

    if-eq v8, v3, :cond_6

    const/16 v10, 0x2f

    if-eq v8, v10, :cond_4

    if-eq v8, v9, :cond_6

    const/16 v7, 0x20

    if-ge v8, v7, :cond_3

    packed-switch v8, :pswitch_data_0

    .line 532
    :pswitch_0
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v10, "000"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    .line 533
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v11, v6, 0x1

    .line 534
    aput-char v9, v2, v6

    add-int/lit8 v6, v11, 0x1

    const/16 v9, 0x75

    .line 535
    aput-char v9, v2, v11

    add-int/lit8 v9, v6, 0x1

    add-int/lit8 v11, v10, -0x4

    .line 536
    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v2, v6

    add-int/lit8 v6, v9, 0x1

    add-int/lit8 v11, v10, -0x3

    .line 537
    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v2, v9

    add-int/lit8 v9, v6, 0x1

    add-int/lit8 v11, v10, -0x2

    .line 538
    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v2, v6

    add-int/lit8 v6, v9, 0x1

    add-int/lit8 v10, v10, -0x1

    .line 539
    invoke-virtual {v7, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    aput-char v7, v2, v9

    goto :goto_2

    :pswitch_1
    add-int/lit8 v7, v6, 0x1

    .line 528
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    const/16 v9, 0x72

    .line 529
    aput-char v9, v2, v7

    goto :goto_2

    :pswitch_2
    add-int/lit8 v7, v6, 0x1

    .line 524
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    const/16 v9, 0x66

    .line 525
    aput-char v9, v2, v7

    goto :goto_2

    :pswitch_3
    add-int/lit8 v7, v6, 0x1

    .line 520
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    const/16 v9, 0x6e

    .line 521
    aput-char v9, v2, v7

    goto :goto_2

    :pswitch_4
    add-int/lit8 v7, v6, 0x1

    .line 516
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    const/16 v9, 0x74

    .line 517
    aput-char v9, v2, v7

    goto :goto_2

    :pswitch_5
    add-int/lit8 v7, v6, 0x1

    .line 512
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    const/16 v9, 0x62

    .line 513
    aput-char v9, v2, v7

    goto :goto_2

    :cond_3
    add-int/lit8 v7, v6, 0x1

    .line 542
    aput-char v8, v2, v6

    :goto_1
    move v6, v7

    goto :goto_2

    :cond_4
    const/16 v10, 0x3c

    if-ne v7, v10, :cond_5

    add-int/lit8 v7, v6, 0x1

    .line 504
    aput-char v9, v2, v6

    move v6, v7

    :cond_5
    add-int/lit8 v7, v6, 0x1

    .line 506
    aput-char v8, v2, v6

    goto :goto_1

    :cond_6
    add-int/lit8 v7, v6, 0x1

    .line 499
    aput-char v9, v2, v6

    add-int/lit8 v6, v7, 0x1

    .line 500
    aput-char v8, v2, v7

    :goto_2
    add-int/lit8 v5, v5, 0x1

    move v7, v8

    goto/16 :goto_0

    .line 546
    :cond_7
    invoke-virtual {v1, v2, v4, v6}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    .line 547
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 548
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    :goto_3
    const-string p0, "\"\""

    return-object p0

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static stripQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 555
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-object p0

    :cond_0
    const-string v0, "\'"

    .line 557
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 558
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "\""

    .line 559
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 560
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public static testValidity(Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_4

    .line 595
    instance-of v0, p0, Ljava/lang/Double;

    if-eqz v0, :cond_1

    .line 596
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Double;->isNaN()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 597
    :cond_0
    new-instance p0, Lnet/sf/json/JSONException;

    const-string v0, "JSON does not allow non-finite numbers"

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 599
    :cond_1
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 600
    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Float;->isNaN()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 601
    :cond_2
    new-instance p0, Lnet/sf/json/JSONException;

    const-string v0, "JSON does not allow non-finite numbers."

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 603
    :cond_3
    instance-of v0, p0, Ljava/math/BigDecimal;

    if-nez v0, :cond_4

    instance-of p0, p0, Ljava/math/BigInteger;

    if-eqz p0, :cond_4

    :cond_4
    :goto_0
    return-void
.end method

.method public static transformNumber(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    .line 617
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_0

    .line 618
    new-instance v0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 619
    :cond_0
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_1

    .line 620
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object v0

    .line 621
    :cond_1
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    .line 622
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object v0

    .line 623
    :cond_2
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_3

    .line 624
    new-instance v0, Ljava/lang/Long;

    const-wide/32 v1, 0x7fffffff

    invoke-direct {v0, v1, v2}, Ljava/lang/Long;-><init>(J)V

    .line 625
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-gtz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const-wide/32 v2, -0x80000000

    cmp-long v4, v0, v2

    if-ltz v4, :cond_3

    .line 626
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object v0

    :cond_3
    return-object p0
.end method

.method public static valueToString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_7

    .line 649
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 652
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONFunction;

    if-eqz v0, :cond_1

    .line 653
    check-cast p0, Lnet/sf/json/JSONFunction;

    invoke-virtual {p0}, Lnet/sf/json/JSONFunction;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 655
    :cond_1
    instance-of v0, p0, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_3

    .line 658
    :try_start_0
    check-cast p0, Lnet/sf/json/JSONString;

    invoke-interface {p0}, Lnet/sf/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 662
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 663
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 665
    :cond_2
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Bad value from toJSONString: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p0

    .line 660
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 667
    :cond_3
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_4

    .line 668
    check-cast p0, Ljava/lang/Number;

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 670
    :cond_4
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_6

    instance-of v0, p0, Lnet/sf/json/JSONObject;

    if-nez v0, :cond_6

    instance-of v0, p0, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_5

    goto :goto_0

    .line 673
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 671
    :cond_6
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    :goto_1
    const-string p0, "null"

    return-object p0
.end method

.method public static valueToString(Ljava/lang/Object;II)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_7

    .line 691
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 694
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONFunction;

    if-eqz v0, :cond_1

    .line 695
    check-cast p0, Lnet/sf/json/JSONFunction;

    invoke-virtual {p0}, Lnet/sf/json/JSONFunction;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 697
    :cond_1
    instance-of v0, p0, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_2

    .line 698
    check-cast p0, Lnet/sf/json/JSONString;

    invoke-interface {p0}, Lnet/sf/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 700
    :cond_2
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_3

    .line 701
    check-cast p0, Ljava/lang/Number;

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 703
    :cond_3
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    .line 704
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 706
    :cond_4
    instance-of v0, p0, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_5

    .line 707
    check-cast p0, Lnet/sf/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONObject;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 709
    :cond_5
    instance-of v0, p0, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_6

    .line 710
    check-cast p0, Lnet/sf/json/JSONArray;

    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 712
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    :goto_0
    const-string p0, "null"

    return-object p0
.end method
