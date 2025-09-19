.class final Lnet/sf/json/util/PropertySetStrategy$DefaultPropertySetStrategy;
.super Lnet/sf/json/util/PropertySetStrategy;
.source "PropertySetStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sf/json/util/PropertySetStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DefaultPropertySetStrategy"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lnet/sf/json/util/PropertySetStrategy;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/sf/json/util/PropertySetStrategy$1;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lnet/sf/json/util/PropertySetStrategy$DefaultPropertySetStrategy;-><init>()V

    return-void
.end method

.method private _setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 67
    :try_start_0
    invoke-static {p1, p2, p3}, Lorg/apache/commons/beanutils/PropertyUtils;->setSimpleProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 69
    new-instance p2, Lnet/sf/json/JSONException;

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sf/json/JSONException;
        }
    .end annotation

    .line 45
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, p3, v0}, Lnet/sf/json/util/PropertySetStrategy$DefaultPropertySetStrategy;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    return-void
.end method

.method public setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sf/json/JSONException;
        }
    .end annotation

    .line 49
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 50
    check-cast p1, Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {p4}, Lnet/sf/json/JsonConfig;->isIgnorePublicFields()Z

    move-result p4

    if-nez p4, :cond_1

    .line 54
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p4

    if-eqz p4, :cond_2

    .line 55
    invoke-virtual {p4, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 57
    :catch_0
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/util/PropertySetStrategy$DefaultPropertySetStrategy;->_setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 60
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/util/PropertySetStrategy$DefaultPropertySetStrategy;->_setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method
