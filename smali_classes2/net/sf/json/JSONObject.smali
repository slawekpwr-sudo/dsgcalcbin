.class public final Lnet/sf/json/JSONObject;
.super Lnet/sf/json/AbstractJSON;
.source "JSONObject.java"

# interfaces
.implements Lnet/sf/json/JSON;
.implements Ljava/util/Map;
.implements Ljava/lang/Comparable;


# static fields
.field private static final log:Lorg/apache/commons/logging/Log;


# instance fields
.field private nullObject:Z

.field private properties:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 121
    const-class v0, Lnet/sf/json/JSONObject;

    invoke-static {v0}, Lorg/apache/commons/logging/LogFactory;->getLog(Ljava/lang/Class;)Lorg/apache/commons/logging/Log;

    move-result-object v0

    sput-object v0, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1449
    invoke-direct {p0}, Lnet/sf/json/AbstractJSON;-><init>()V

    .line 1450
    new-instance v0, Lorg/apache/commons/collections/map/ListOrderedMap;

    invoke-direct {v0}, Lorg/apache/commons/collections/map/ListOrderedMap;-><init>()V

    iput-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 1457
    invoke-direct {p0}, Lnet/sf/json/JSONObject;-><init>()V

    .line 1458
    iput-boolean p1, p0, Lnet/sf/json/JSONObject;->nullObject:Z

    return-void
.end method

.method private _accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 2

    .line 2630
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2634
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2635
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_0

    .line 2637
    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2638
    instance-of v1, v0, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_1

    .line 2639
    check-cast v0, Lnet/sf/json/JSONArray;

    invoke-virtual {v0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    goto :goto_0

    .line 2641
    :cond_1
    new-instance v1, Lnet/sf/json/JSONArray;

    invoke-direct {v1}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-virtual {v1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    :goto_0
    return-object p0

    .line 2631
    :cond_2
    new-instance p1, Lnet/sf/json/JSONException;

    const-string p2, "Can\'t accumulate on null object"

    invoke-direct {p1, p2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static _fromBean(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 2

    .line 655
    invoke-static {p0}, Lnet/sf/json/JSONObject;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 657
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 664
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 665
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 666
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 667
    throw p0

    :catch_1
    move-exception v0

    .line 660
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 661
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 662
    throw v0

    .line 670
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 672
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sf/json/JsonConfig;->findJsonBeanProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/JsonBeanProcessor;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 676
    :try_start_1
    invoke-interface {v0, p0, p1}, Lnet/sf/json/processors/JsonBeanProcessor;->processBean(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    .line 678
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/sf/json/JsonConfig;->findDefaultValueProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/DefaultValueProcessor;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lnet/sf/json/processors/DefaultValueProcessor;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/sf/json/JSONObject;

    if-nez v0, :cond_1

    .line 681
    new-instance v0, Lnet/sf/json/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lnet/sf/json/JSONObject;-><init>(Z)V

    .line 684
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 685
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    return-object v0

    :catch_2
    move-exception v0

    .line 691
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 692
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 693
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 694
    throw p0

    :catch_3
    move-exception v0

    .line 687
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 688
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 689
    throw v0

    .line 699
    :cond_2
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->defaultBeanProcessing(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object v0

    .line 700
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 701
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromDynaBean(Lorg/apache/commons/beanutils/DynaBean;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 13

    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 827
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 828
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    .line 829
    new-instance p0, Lnet/sf/json/JSONObject;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p0

    .line 832
    :cond_0
    invoke-static {p0}, Lnet/sf/json/JSONObject;->addInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 834
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 841
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 842
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 843
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 844
    throw p0

    :catch_1
    move-exception v0

    .line 837
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 838
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 839
    throw v0

    .line 847
    :cond_1
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 849
    new-instance v7, Lnet/sf/json/JSONObject;

    invoke-direct {v7}, Lnet/sf/json/JSONObject;-><init>()V

    .line 851
    :try_start_1
    invoke-interface {p0}, Lorg/apache/commons/beanutils/DynaBean;->getDynaClass()Lorg/apache/commons/beanutils/DynaClass;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/commons/beanutils/DynaClass;->getDynaProperties()[Lorg/apache/commons/beanutils/DynaProperty;

    move-result-object v8

    .line 853
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getMergedExcludes()Ljava/util/Collection;

    move-result-object v9

    .line 854
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJsonPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 855
    :goto_0
    array-length v1, v8

    if-ge v12, v1, :cond_6

    .line 857
    aget-object v1, v8, v12

    .line 858
    invoke-virtual {v1}, Lorg/apache/commons/beanutils/DynaProperty;->getName()Ljava/lang/String;

    move-result-object v2

    .line 859
    invoke-interface {v9, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 862
    :cond_2
    invoke-virtual {v1}, Lorg/apache/commons/beanutils/DynaProperty;->getType()Ljava/lang/Class;

    move-result-object v4

    .line 863
    invoke-virtual {v1}, Lorg/apache/commons/beanutils/DynaProperty;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lorg/apache/commons/beanutils/DynaBean;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v10, :cond_3

    .line 864
    invoke-interface {v10, p0, v2, v1}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 867
    :cond_3
    invoke-virtual {p1, v4, v2}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;Ljava/lang/String;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 869
    invoke-interface {v3, v2, v1, p1}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v1

    .line 871
    invoke-static {v1}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v3, v1

    const/4 v6, 0x1

    goto :goto_1

    .line 872
    :cond_4
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Value is not a valid JSON value. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object v3, v1

    const/4 v6, 0x0

    :goto_1
    move-object v1, v7

    move-object v5, p1

    .line 875
    invoke-static/range {v1 .. v6}, Lnet/sf/json/JSONObject;->setValue(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Z)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 888
    :cond_6
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 889
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    :catch_2
    move-exception v0

    .line 882
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 883
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 884
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 885
    throw p0

    :catch_3
    move-exception v0

    .line 878
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 879
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 880
    throw v0
.end method

.method private static _fromJSONObject(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 8

    const/4 v0, 0x1

    if-eqz p0, :cond_a

    .line 894
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 900
    :cond_0
    invoke-static {p0}, Lnet/sf/json/JSONObject;->addInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 902
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 909
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 910
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 911
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 912
    throw p0

    :catch_1
    move-exception v0

    .line 905
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 906
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 907
    throw v0

    .line 915
    :cond_1
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 917
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->names(Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v1

    .line 918
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getMergedExcludes()Ljava/util/Collection;

    move-result-object v2

    .line 919
    new-instance v3, Lnet/sf/json/JSONObject;

    invoke-direct {v3}, Lnet/sf/json/JSONObject;-><init>()V

    .line 920
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJsonPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v4

    .line 921
    invoke-virtual {v1}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 922
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 926
    instance-of v6, v5, Ljava/lang/String;

    if-nez v6, :cond_3

    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isAllowNonStringKeys()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 927
    :cond_2
    new-instance p0, Ljava/lang/ClassCastException;

    const-string p1, "JSON keys must be strings."

    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 929
    :cond_3
    :goto_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "null"

    .line 930
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 933
    invoke-interface {v2, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_0

    .line 936
    :cond_4
    invoke-virtual {p0, v5}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v4, :cond_5

    .line 937
    invoke-interface {v4, p0, v5, v6}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_0

    .line 940
    :cond_5
    iget-object v7, v3, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 941
    invoke-virtual {v3, v5, v6, p1}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    .line 942
    invoke-static {v5, v6, v0, p1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto :goto_0

    .line 944
    :cond_6
    invoke-direct {v3, v5, v6, p1}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    const/4 v7, 0x0

    .line 945
    invoke-static {v5, v6, v7, p1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto :goto_0

    .line 931
    :cond_7
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "JSON keys must not be null nor the \'null\' string."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 924
    :cond_8
    new-instance p0, Lnet/sf/json/JSONException;

    const-string p1, "JSON keys cannot be null."

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 949
    :cond_9
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 950
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v3

    .line 895
    :cond_a
    :goto_2
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 896
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    .line 897
    new-instance p0, Lnet/sf/json/JSONObject;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p0
.end method

.method private static _fromJSONString(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 955
    new-instance v0, Lnet/sf/json/util/JSONTokener;

    invoke-interface {p0}, Lnet/sf/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/sf/json/util/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static _fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "\""

    :try_start_0
    const-string v3, "null.*"

    .line 965
    invoke-virtual {v0, v3}, Lnet/sf/json/util/JSONTokener;->matches(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    .line 966
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 967
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    .line 968
    new-instance v0, Lnet/sf/json/JSONObject;

    invoke-direct {v0, v4}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object v0

    .line 971
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v3

    const/16 v5, 0x7b

    if-ne v3, v5, :cond_1e

    .line 974
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 976
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getMergedExcludes()Ljava/util/Collection;

    move-result-object v3

    .line 977
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getJsonPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v6

    .line 978
    new-instance v7, Lnet/sf/json/JSONObject;

    invoke-direct {v7}, Lnet/sf/json/JSONObject;-><init>()V

    .line 980
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v8

    if-eqz v8, :cond_1d

    const/16 v9, 0x7d

    if-eq v8, v9, :cond_1c

    .line 988
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 989
    invoke-virtual/range {p0 .. p1}, Lnet/sf/json/util/JSONTokener;->nextValue(Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 997
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v10

    const/16 v11, 0x3d

    if-ne v10, v11, :cond_1

    .line 999
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v10

    const/16 v11, 0x3e

    if-eq v10, v11, :cond_2

    .line 1000
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->back()V

    goto :goto_1

    :cond_1
    const/16 v11, 0x3a

    if-ne v10, v11, :cond_1b

    .line 1006
    :cond_2
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->peek()C

    move-result v10

    const/16 v11, 0x22

    const/4 v12, 0x0

    if-eq v10, v11, :cond_4

    const/16 v11, 0x27

    if-ne v10, v11, :cond_3

    goto :goto_2

    :cond_3
    const/4 v10, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v10, 0x1

    .line 1008
    :goto_3
    invoke-virtual/range {p0 .. p1}, Lnet/sf/json/util/JSONTokener;->nextValue(Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v11
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v13, "Expected a \',\' or \'}\'"

    if-nez v10, :cond_e

    .line 1009
    :try_start_1
    invoke-static {v11}, Lnet/sf/json/util/JSONUtils;->isFunctionHeader(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_5

    goto/16 :goto_6

    .line 1042
    :cond_5
    move-object v10, v11

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lnet/sf/json/util/JSONUtils;->getFunctionParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1045
    new-instance v14, Ljava/lang/StringBuffer;

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v17, 0x0

    .line 1047
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v15

    if-nez v15, :cond_7

    goto :goto_4

    :cond_7
    if-ne v15, v5, :cond_8

    add-int/lit8 v17, v17, 0x1

    :cond_8
    if-ne v15, v9, :cond_9

    add-int/lit8 v17, v17, -0x1

    .line 1057
    :cond_9
    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-nez v17, :cond_6

    :goto_4
    if-nez v17, :cond_d

    .line 1066
    invoke-virtual {v14}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1067
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14

    sub-int/2addr v14, v4

    invoke-virtual {v11, v4, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 1069
    new-instance v14, Lnet/sf/json/JSONFunction;

    if-eqz v10, :cond_a

    const-string v15, ","

    invoke-static {v10, v15}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    goto :goto_5

    :cond_a
    const/4 v10, 0x0

    :goto_5
    invoke-direct {v14, v10, v11}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v6, :cond_b

    .line 1071
    invoke-interface {v6, v0, v8, v14}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_17

    .line 1072
    :cond_b
    iget-object v10, v7, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 1073
    invoke-virtual {v7, v8, v14, v1}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    .line 1074
    invoke-static {v8, v14, v4, v1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto/16 :goto_7

    .line 1076
    :cond_c
    invoke-virtual {v7, v8, v14, v1}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    .line 1077
    invoke-static {v8, v14, v12, v1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto/16 :goto_7

    .line 1063
    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unbalanced \'{\' or \'}\' on prop: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    .line 1010
    :cond_e
    :goto_6
    invoke-interface {v3, v8}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    .line 1011
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v8

    const/16 v10, 0x2c

    if-eq v8, v10, :cond_10

    const/16 v10, 0x3b

    if-eq v8, v10, :cond_10

    if-ne v8, v9, :cond_f

    .line 1021
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    .line 1024
    :cond_f
    invoke-virtual {v0, v13}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    .line 1014
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v8

    if-ne v8, v9, :cond_11

    .line 1015
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    .line 1018
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->back()V

    goto/16 :goto_0

    :cond_12
    if-eqz v6, :cond_13

    .line 1028
    invoke-interface {v6, v0, v8, v11}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_17

    :cond_13
    if-eqz v10, :cond_15

    .line 1029
    instance-of v10, v11, Ljava/lang/String;

    if-eqz v10, :cond_15

    move-object v10, v11

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_14

    invoke-static {v11}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_15

    .line 1030
    :cond_14
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1032
    :cond_15
    iget-object v10, v7, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_16

    .line 1033
    invoke-virtual {v7, v8, v11, v1}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    .line 1034
    invoke-static {v8, v11, v4, v1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto :goto_7

    .line 1036
    :cond_16
    invoke-virtual {v7, v8, v11, v1}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    .line 1037
    invoke-static {v8, v11, v12, v1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    .line 1086
    :cond_17
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v8

    const/16 v10, 0x2c

    if-eq v8, v10, :cond_19

    const/16 v10, 0x3b

    if-eq v8, v10, :cond_19

    if-ne v8, v9, :cond_18

    .line 1096
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    .line 1099
    :cond_18
    invoke-virtual {v0, v13}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    .line 1089
    :cond_19
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v8

    if-ne v8, v9, :cond_1a

    .line 1090
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    .line 1093
    :cond_1a
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/util/JSONTokener;->back()V

    goto/16 :goto_0

    :cond_1b
    const-string v2, "Expected a \':\' after a key"

    .line 1003
    invoke-virtual {v0, v2}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    .line 985
    :cond_1c
    invoke-static/range {p1 .. p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v7

    :cond_1d
    const-string v2, "A JSONObject text must end with \'}\'"

    .line 983
    invoke-virtual {v0, v2}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    :cond_1e
    const-string v2, "A JSONObject text must begin with \'{\'"

    .line 972
    invoke-virtual {v0, v2}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    .line 1103
    invoke-static {v0, v1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1104
    throw v0
.end method

.method private static _fromMap(Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 11

    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 1110
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1111
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    .line 1112
    new-instance p0, Lnet/sf/json/JSONObject;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p0

    .line 1115
    :cond_0
    invoke-static {p0}, Lnet/sf/json/JSONObject;->addInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1117
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 1124
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 1125
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1126
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1127
    throw p0

    :catch_1
    move-exception v0

    .line 1120
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 1121
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1122
    throw v0

    .line 1130
    :cond_1
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1132
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getMergedExcludes()Ljava/util/Collection;

    move-result-object v1

    .line 1133
    new-instance v8, Lnet/sf/json/JSONObject;

    invoke-direct {v8}, Lnet/sf/json/JSONObject;-><init>()V

    .line 1134
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getJsonPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v9

    .line 1136
    :try_start_1
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .line 1137
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1139
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1140
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 1144
    instance-of v4, v3, Ljava/lang/String;

    if-nez v4, :cond_3

    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isAllowNonStringKeys()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 1145
    :cond_2
    new-instance v0, Ljava/lang/ClassCastException;

    const-string v1, "JSON keys must be strings."

    invoke-direct {v0, v1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1147
    :cond_3
    :goto_1
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "null"

    .line 1148
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 1151
    invoke-interface {v1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_0

    .line 1154
    :cond_4
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v9, :cond_5

    .line 1155
    invoke-interface {v9, p0, v3, v2}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_0

    :cond_5
    const/4 v4, 0x0

    if-eqz v2, :cond_8

    .line 1159
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p1, v5, v3}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;Ljava/lang/String;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1162
    invoke-interface {v5, v3, v2, p1}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v2

    .line 1164
    invoke-static {v2}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object v4, v2

    const/4 v7, 0x1

    goto :goto_2

    .line 1165
    :cond_6
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Value is not a valid JSON value. "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    move-object v4, v2

    const/4 v7, 0x0

    .line 1168
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    move-object v2, v8

    move-object v6, p1

    invoke-static/range {v2 .. v7}, Lnet/sf/json/JSONObject;->setValue(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Z)V

    goto/16 :goto_0

    .line 1170
    :cond_8
    iget-object v2, v8, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1171
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v2

    invoke-virtual {v8, v3, v2}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    .line 1172
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v2

    invoke-static {v3, v2, v0, p1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto/16 :goto_0

    .line 1174
    :cond_9
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v2

    invoke-virtual {v8, v3, v2}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    .line 1175
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v2

    invoke-static {v3, v2, v4, p1}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    goto/16 :goto_0

    .line 1149
    :cond_a
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "JSON keys must not be null nor the \'null\' string."

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1142
    :cond_b
    new-instance v0, Lnet/sf/json/JSONException;

    const-string v1, "JSON keys cannot be null."

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1190
    :cond_c
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 1191
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v8

    :catch_2
    move-exception v0

    .line 1184
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 1185
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1186
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1187
    throw p0

    :catch_3
    move-exception v0

    .line 1180
    invoke-static {p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 1181
    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1182
    throw v0
.end method

.method private static _fromString(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 1

    if-eqz p0, :cond_1

    const-string v0, "null"

    .line 1196
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1201
    :cond_0
    new-instance v0, Lnet/sf/json/util/JSONTokener;

    invoke-direct {v0, p0}, Lnet/sf/json/util/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lnet/sf/json/JSONObject;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 1197
    :cond_1
    :goto_0
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1198
    invoke-static {p1}, Lnet/sf/json/JSONObject;->fireObjectEndEvent(Lnet/sf/json/JsonConfig;)V

    .line 1199
    new-instance p0, Lnet/sf/json/JSONObject;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p0
.end method

.method private _setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 0

    .line 2670
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-eqz p1, :cond_3

    .line 2675
    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 2676
    iget-object p3, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2687
    :cond_0
    sget-object p3, Lnet/sf/json/util/CycleDetectionStrategy;->IGNORE_PROPERTY_OBJ:Lnet/sf/json/JSONObject;

    if-eq p3, p2, :cond_2

    sget-object p3, Lnet/sf/json/util/CycleDetectionStrategy;->IGNORE_PROPERTY_ARR:Lnet/sf/json/JSONArray;

    if-ne p3, p2, :cond_1

    goto :goto_0

    .line 2691
    :cond_1
    iget-object p3, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-object p0

    .line 2672
    :cond_3
    new-instance p1, Lnet/sf/json/JSONException;

    const-string p2, "Null key."

    invoke-direct {p1, p2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static convertPropertyValueToArray(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Ljava/util/Map;)Ljava/lang/Object;
    .locals 2

    .line 1206
    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->getInnerComponentType(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    .line 1207
    invoke-static {p0, p4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    .line 1208
    const-class v1, Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    const-class v1, Ljava/lang/Object;

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 1212
    :goto_0
    invoke-virtual {p3}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object p3

    .line 1213
    invoke-virtual {p3, p0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 1214
    invoke-virtual {p3, p4}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 1215
    check-cast p1, Lnet/sf/json/JSONArray;

    invoke-static {p1, p3}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    .line 1216
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_3

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result p3

    if-nez p3, :cond_3

    const-class p3, Ljava/lang/Boolean;

    invoke-virtual {p3, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-nez p3, :cond_3

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_1

    .line 1221
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    .line 1223
    const-class p3, Ljava/lang/Object;

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 1224
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p2

    invoke-static {p0, p4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p2, p3}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object p2

    .line 1227
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object p3

    invoke-virtual {p3, p2}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1229
    new-instance p2, Lnet/sf/ezmorph/array/ObjectArrayMorpher;

    new-instance p3, Lnet/sf/ezmorph/bean/BeanMorpher;

    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    invoke-direct {p3, p0, v0}, Lnet/sf/ezmorph/bean/BeanMorpher;-><init>(Ljava/lang/Class;Lnet/sf/ezmorph/MorpherRegistry;)V

    invoke-direct {p2, p3}, Lnet/sf/ezmorph/array/ObjectArrayMorpher;-><init>(Lnet/sf/ezmorph/Morpher;)V

    .line 1231
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p3

    invoke-virtual {p3, p2}, Lnet/sf/ezmorph/MorpherRegistry;->registerMorpher(Lnet/sf/ezmorph/Morpher;)V

    .line 1234
    :cond_2
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p2

    invoke-static {p0, p4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    .line 1218
    :cond_3
    :goto_1
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p2

    invoke-static {p0, p4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :cond_4
    :goto_2
    return-object p1
.end method

.method private static convertPropertyValueToCollection(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Class;)Ljava/util/Collection;
    .locals 0

    .line 1255
    invoke-static {p0, p4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1256
    invoke-static {p3, p4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    .line 1257
    :cond_0
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object p2

    .line 1258
    invoke-virtual {p2, p0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 1259
    invoke-virtual {p2, p4}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 1260
    invoke-virtual {p2, p5}, Lnet/sf/json/JsonConfig;->setCollectionType(Ljava/lang/Class;)V

    .line 1261
    check-cast p1, Lnet/sf/json/JSONArray;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method private static convertPropertyValueToList(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;
    .locals 0

    .line 1244
    invoke-static {p0, p4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1245
    invoke-static {p3, p4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    .line 1246
    :cond_0
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object p2

    .line 1247
    invoke-virtual {p2, p0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 1248
    invoke-virtual {p2, p4}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 1249
    check-cast p1, Lnet/sf/json/JSONArray;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static defaultBeanProcessing(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    const-string v0, " has no read method. SKIPPED"

    const-string v9, "\' of "

    const-string v10, "Property \'"

    .line 706
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    .line 707
    invoke-virtual {v8, v11}, Lnet/sf/json/JsonConfig;->findJsonPropertyNameProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/PropertyNameProcessor;

    move-result-object v12

    .line 708
    invoke-virtual {v8, v11}, Lnet/sf/json/JsonConfig;->getMergedExcludes(Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object v13

    .line 709
    new-instance v14, Lnet/sf/json/JSONObject;

    invoke-direct {v14}, Lnet/sf/json/JSONObject;-><init>()V

    .line 711
    :try_start_0
    invoke-static/range {p0 .. p0}, Lorg/apache/commons/beanutils/PropertyUtils;->getPropertyDescriptors(Ljava/lang/Object;)[Ljava/beans/PropertyDescriptor;

    move-result-object v15

    .line 712
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getJsonPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v7

    const/16 v16, 0x0

    const/4 v6, 0x0

    .line 713
    :goto_0
    array-length v2, v15
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string v5, "Value is not a valid JSON value. "

    const/16 v17, 0x1

    if-ge v6, v2, :cond_8

    .line 715
    :try_start_1
    aget-object v2, v15, v6

    invoke-virtual {v2}, Ljava/beans/PropertyDescriptor;->getName()Ljava/lang/String;

    move-result-object v2

    .line 716
    invoke-interface {v13, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :goto_1
    move/from16 v18, v6

    move-object/from16 v19, v15

    move-object v15, v7

    goto/16 :goto_3

    .line 720
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isIgnoreTransientFields()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2, v11, v8}, Lnet/sf/json/JSONObject;->isTransientField(Ljava/lang/String;Ljava/lang/Class;Lnet/sf/json/JsonConfig;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 724
    :cond_1
    aget-object v3, v15, v6

    invoke-virtual {v3}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v4
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 725
    :try_start_2
    aget-object v3, v15, v6

    invoke-virtual {v3}, Ljava/beans/PropertyDescriptor;->getReadMethod()Ljava/lang/reflect/Method;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lnet/sf/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3

    .line 733
    :try_start_3
    aget-object v3, v15, v6

    invoke-virtual {v3}, Ljava/beans/PropertyDescriptor;->getReadMethod()Ljava/lang/reflect/Method;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 747
    aget-object v3, v15, v6

    invoke-virtual {v3}, Ljava/beans/PropertyDescriptor;->getReadMethod()Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v3, v8}, Lnet/sf/json/JSONObject;->isTransient(Ljava/lang/reflect/AnnotatedElement;Lnet/sf/json/JsonConfig;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 749
    :cond_2
    invoke-static {v1, v2}, Lorg/apache/commons/beanutils/PropertyUtils;->getProperty(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v7, :cond_3

    .line 750
    invoke-interface {v7, v1, v2, v3}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_3

    goto :goto_1

    :cond_3
    move/from16 v18, v6

    .line 753
    invoke-virtual {v8, v11, v4, v2}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 756
    invoke-interface {v6, v2, v3, v8}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v3

    .line 758
    invoke-static {v3}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move-object v5, v3

    goto :goto_2

    .line 759
    :cond_4
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object v5, v3

    const/16 v17, 0x0

    :goto_2
    if-eqz v12, :cond_6

    .line 763
    invoke-interface {v12, v11, v2}, Lnet/sf/json/processors/PropertyNameProcessor;->processPropertyName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_6
    move-object v3, v2

    move-object v2, v14

    move-object v6, v4

    move-object v4, v5

    move-object v5, v6

    move-object/from16 v6, p1

    move-object/from16 v19, v15

    move-object v15, v7

    move/from16 v7, v17

    .line 765
    invoke-static/range {v2 .. v7}, Lnet/sf/json/JSONObject;->setValue(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Z)V

    goto :goto_3

    :cond_7
    move/from16 v18, v6

    move-object/from16 v19, v15

    move-object v15, v7

    .line 767
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 768
    invoke-static {v2, v8}, Lnet/sf/json/JSONObject;->fireWarnEvent(Ljava/lang/String;Lnet/sf/json/JsonConfig;)V

    .line 769
    sget-object v3, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v3, v2}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;)V

    goto :goto_3

    :catch_0
    move/from16 v18, v6

    move-object/from16 v19, v15

    move-object v15, v7

    .line 728
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 729
    invoke-static {v2, v8}, Lnet/sf/json/JSONObject;->fireWarnEvent(Ljava/lang/String;Lnet/sf/json/JsonConfig;)V

    .line 730
    sget-object v3, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    invoke-interface {v3, v2}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;)V
    :try_end_3
    .catch Lnet/sf/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :goto_3
    add-int/lit8 v6, v18, 0x1

    move-object v7, v15

    move-object/from16 v15, v19

    goto/16 :goto_0

    :cond_8
    move-object v15, v7

    .line 775
    :try_start_4
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isIgnorePublicFields()Z

    move-result v0

    if-nez v0, :cond_f

    .line 776
    invoke-virtual {v11}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v9, 0x0

    .line 777
    :goto_4
    array-length v2, v0

    if-ge v9, v2, :cond_f

    .line 779
    aget-object v2, v0, v9

    .line 780
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    .line 781
    invoke-interface {v13, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    :goto_5
    move-object v10, v5

    goto :goto_7

    .line 785
    :cond_9
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isIgnoreTransientFields()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-static {v2, v8}, Lnet/sf/json/JSONObject;->isTransient(Ljava/lang/reflect/AnnotatedElement;Lnet/sf/json/JsonConfig;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_5

    .line 789
    :cond_a
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    .line 790
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v15, :cond_b

    .line 791
    invoke-interface {v15, v1, v3, v2}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_5

    .line 794
    :cond_b
    invoke-virtual {v8, v11, v6, v3}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 796
    invoke-interface {v4, v3, v2, v8}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v2

    .line 798
    invoke-static {v2}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move-object v4, v2

    const/4 v7, 0x1

    goto :goto_6

    .line 799
    :cond_c
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    move-object v4, v2

    const/4 v7, 0x0

    :goto_6
    if-eqz v12, :cond_e

    .line 803
    invoke-interface {v12, v11, v3}, Lnet/sf/json/processors/PropertyNameProcessor;->processPropertyName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    :cond_e
    move-object v2, v14

    move-object v10, v5

    move-object v5, v6

    move-object/from16 v6, p1

    .line 805
    invoke-static/range {v2 .. v7}, Lnet/sf/json/JSONObject;->setValue(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Z)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lnet/sf/json/JSONException; {:try_start_4 .. :try_end_4} :catch_3

    :goto_7
    add-int/lit8 v9, v9, 0x1

    move-object v5, v10

    goto :goto_4

    :catch_1
    move-exception v0

    .line 810
    :try_start_5
    sget-object v2, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    const-string v3, "Couldn\'t read public fields."

    invoke-interface {v2, v3, v0}, Lorg/apache/commons/logging/Log;->trace(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Lnet/sf/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :cond_f
    return-object v14

    :catch_2
    move-exception v0

    .line 817
    invoke-static/range {p0 .. p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 818
    new-instance v1, Lnet/sf/json/JSONException;

    invoke-direct {v1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 819
    invoke-static {v1, v8}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 820
    throw v1

    :catch_3
    move-exception v0

    .line 813
    invoke-static/range {p0 .. p0}, Lnet/sf/json/JSONObject;->removeInstance(Ljava/lang/Object;)V

    .line 814
    invoke-static {v0, v8}, Lnet/sf/json/JSONObject;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 815
    throw v0
.end method

.method private static findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;
    .locals 3

    .line 1323
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-nez v0, :cond_1

    .line 1328
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1329
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1330
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1331
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object v2

    invoke-interface {v2, p0}, Lnet/sf/json/regexp/RegexpMatcher;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1333
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Class;

    :cond_1
    return-object v0
.end method

.method public static fromObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 134
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 1

    if-eqz p0, :cond_d

    .line 147
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 149
    :cond_0
    instance-of v0, p0, Ljava/lang/Enum;

    if-nez v0, :cond_c

    .line 151
    instance-of v0, p0, Ljava/lang/annotation/Annotation;

    if-nez v0, :cond_b

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isAnnotation()Z

    move-result v0

    if-nez v0, :cond_b

    .line 154
    :cond_1
    instance-of v0, p0, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_2

    .line 155
    check-cast p0, Lnet/sf/json/JSONObject;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromJSONObject(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 156
    :cond_2
    instance-of v0, p0, Lorg/apache/commons/beanutils/DynaBean;

    if-eqz v0, :cond_3

    .line 157
    check-cast p0, Lorg/apache/commons/beanutils/DynaBean;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromDynaBean(Lorg/apache/commons/beanutils/DynaBean;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 158
    :cond_3
    instance-of v0, p0, Lnet/sf/json/util/JSONTokener;

    if-eqz v0, :cond_4

    .line 159
    check-cast p0, Lnet/sf/json/util/JSONTokener;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 160
    :cond_4
    instance-of v0, p0, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_5

    .line 161
    check-cast p0, Lnet/sf/json/JSONString;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromJSONString(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 162
    :cond_5
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_6

    .line 163
    check-cast p0, Ljava/util/Map;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromMap(Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 164
    :cond_6
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 165
    check-cast p0, Ljava/lang/String;

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromString(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 166
    :cond_7
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_0

    .line 169
    :cond_8
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 172
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->_fromBean(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 170
    :cond_9
    new-instance p0, Lnet/sf/json/JSONException;

    const-string p1, "\'object\' is an array. Use JSONArray instead"

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 168
    :cond_a
    :goto_0
    new-instance p0, Lnet/sf/json/JSONObject;

    invoke-direct {p0}, Lnet/sf/json/JSONObject;-><init>()V

    return-object p0

    .line 153
    :cond_b
    new-instance p0, Lnet/sf/json/JSONException;

    const-string p1, "\'object\' is an Annotation."

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 150
    :cond_c
    new-instance p0, Lnet/sf/json/JSONException;

    const-string p1, "\'object\' is an Enum. Use JSONArray instead"

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_d
    :goto_1
    new-instance p0, Lnet/sf/json/JSONObject;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p0
.end method

.method private static isTransient(Ljava/lang/reflect/AnnotatedElement;Lnet/sf/json/JsonConfig;)Z
    .locals 4

    .line 1354
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getIgnoreFieldAnnotations()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1356
    :try_start_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1357
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception v0

    .line 1359
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while inspecting "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for transient status."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static isTransientField(Ljava/lang/String;Ljava/lang/Class;Lnet/sf/json/JsonConfig;)Z
    .locals 3

    .line 1344
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1345
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v1

    const/16 v2, 0x80

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1346
    :cond_0
    invoke-static {v0, p2}, Lnet/sf/json/JSONObject;->isTransient(Ljava/lang/reflect/AnnotatedElement;Lnet/sf/json/JsonConfig;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p2

    .line 1348
    sget-object v0, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error while inspecting field "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " for transient status."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p2}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static morphPropertyValue(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3

    .line 1366
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    invoke-virtual {v0, p3}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v0

    .line 1368
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v1

    invoke-virtual {v1, v0}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1370
    sget-object v0, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t transform property \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\' from "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " into "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". Will register a default Morpher"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 1372
    const-class p0, Ljava/lang/Enum;

    invoke-virtual {p0, p3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1373
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p0

    new-instance p2, Lnet/sf/json/util/EnumMorpher;

    invoke-direct {p2, p3}, Lnet/sf/json/util/EnumMorpher;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p0, p2}, Lnet/sf/ezmorph/MorpherRegistry;->registerMorpher(Lnet/sf/ezmorph/Morpher;)V

    goto :goto_0

    .line 1376
    :cond_0
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p0

    new-instance p2, Lnet/sf/ezmorph/bean/BeanMorpher;

    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lnet/sf/ezmorph/bean/BeanMorpher;-><init>(Ljava/lang/Class;Lnet/sf/ezmorph/MorpherRegistry;)V

    invoke-virtual {p0, p2}, Lnet/sf/ezmorph/MorpherRegistry;->registerMorpher(Lnet/sf/ezmorph/Morpher;)V

    .line 1381
    :cond_1
    :goto_0
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object p0

    invoke-virtual {p0, p3, p1}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_1

    .line 2700
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 2702
    invoke-interface {v0, v1, p1, p2}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    .line 2703
    invoke-static {p1}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2704
    :cond_0
    new-instance p2, Lnet/sf/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Value is not a valid JSON value. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2708
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONObject;->_processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private processValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 1

    if-eqz p2, :cond_1

    .line 2713
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p3, v0, p1}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;Ljava/lang/String;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 2715
    invoke-interface {p1, v0, p2, p3}, Lnet/sf/json/processors/JsonValueProcessor;->processObjectValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p2

    .line 2716
    invoke-static {p2}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 2717
    :cond_0
    new-instance p1, Lnet/sf/json/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Value is not a valid JSON value. "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2721
    :cond_1
    :goto_0
    invoke-virtual {p0, p2, p3}, Lnet/sf/json/JSONObject;->_processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private static resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;
    .locals 0

    .line 1299
    invoke-static {p1, p0}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1301
    invoke-static {p2, p0}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    if-nez p0, :cond_4

    if-eqz p3, :cond_4

    .line 1304
    const-class p1, Ljava/util/List;

    invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1305
    const-class p3, Ljava/util/ArrayList;

    goto :goto_1

    .line 1306
    :cond_1
    const-class p1, Ljava/util/Map;

    invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1307
    const-class p3, Ljava/util/LinkedHashMap;

    goto :goto_1

    .line 1308
    :cond_2
    const-class p1, Ljava/util/Set;

    invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1309
    const-class p3, Ljava/util/LinkedHashSet;

    goto :goto_1

    .line 1310
    :cond_3
    invoke-virtual {p3}, Ljava/lang/Class;->isInterface()Z

    move-result p1

    if-nez p1, :cond_4

    const-class p1, Ljava/lang/Object;

    invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    move-object p3, p0

    :goto_1
    return-object p3
.end method

.method private setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 0

    .line 2736
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->processValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->_setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private static setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1392
    invoke-virtual {p3}, Lnet/sf/json/JsonConfig;->getPropertySetStrategy()Lnet/sf/json/util/PropertySetStrategy;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lnet/sf/json/JsonConfig;->getPropertySetStrategy()Lnet/sf/json/util/PropertySetStrategy;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lnet/sf/json/util/PropertySetStrategy;->DEFAULT:Lnet/sf/json/util/PropertySetStrategy;

    .line 1394
    :goto_0
    invoke-virtual {v0, p0, p1, p2, p3}, Lnet/sf/json/util/PropertySetStrategy;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    return-void
.end method

.method private static setValue(Lnet/sf/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Z)V
    .locals 2

    if-nez p2, :cond_1

    .line 1401
    invoke-virtual {p4, p3}, Lnet/sf/json/JsonConfig;->findDefaultValueProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/DefaultValueProcessor;

    move-result-object p2

    invoke-interface {p2, p3}, Lnet/sf/json/processors/DefaultValueProcessor;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    .line 1403
    invoke-static {p2}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1404
    :cond_0
    new-instance p0, Lnet/sf/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Value is not a valid JSON value. "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1407
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 1408
    const-class p5, Ljava/lang/String;

    invoke-virtual {p5, p3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1409
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    .line 1410
    instance-of p5, p3, Lnet/sf/json/JSONArray;

    if-eqz p5, :cond_2

    .line 1411
    check-cast p3, Lnet/sf/json/JSONArray;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p3, p2}, Lnet/sf/json/JSONArray;->addString(Ljava/lang/String;)Lnet/sf/json/JSONArray;

    goto :goto_1

    .line 1413
    :cond_2
    iget-object p5, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-virtual {v0, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p3

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p3, p2}, Lnet/sf/json/JSONArray;->addString(Ljava/lang/String;)Lnet/sf/json/JSONArray;

    move-result-object p2

    invoke-interface {p5, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1417
    :cond_3
    invoke-virtual {p0, p1, p2, p4}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    :goto_1
    const/4 p2, 0x1

    goto :goto_4

    :cond_4
    if-nez p5, :cond_6

    .line 1421
    const-class p5, Ljava/lang/String;

    invoke-virtual {p5, p3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_2

    .line 1424
    :cond_5
    invoke-direct {p0, p1, p2, p4}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_3

    .line 1422
    :cond_6
    :goto_2
    iget-object p3, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    const/4 p2, 0x0

    .line 1428
    :goto_4
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p2, :cond_7

    .line 1430
    check-cast p0, Lnet/sf/json/JSONArray;

    .line 1431
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result p3

    sub-int/2addr p3, v1

    invoke-virtual {p0, p3}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    .line 1433
    :cond_7
    invoke-static {p1, p0, p2, p4}, Lnet/sf/json/JSONObject;->firePropertySetEvent(Ljava/lang/String;Ljava/lang/Object;ZLnet/sf/json/JsonConfig;)V

    return-void
.end method

.method public static toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;
    .locals 11

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 180
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 186
    :cond_0
    new-instance v1, Lnet/sf/json/JsonConfig;

    invoke-direct {v1}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 187
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->getProperties(Lnet/sf/json/JSONObject;)Ljava/util/Map;

    move-result-object v2

    .line 188
    invoke-static {p0, v1}, Lnet/sf/json/util/JSONUtils;->newDynaBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Lorg/apache/commons/beanutils/DynaBean;

    move-result-object v3

    .line 189
    invoke-virtual {p0, v1}, Lnet/sf/json/JSONObject;->names(Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 190
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 191
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 192
    invoke-static {v5, v1}, Lnet/sf/json/util/JSONUtils;->convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;

    move-result-object v6

    .line 193
    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Class;

    .line 194
    invoke-virtual {p0, v5}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 196
    :try_start_0
    invoke-static {v8}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 197
    instance-of v9, v8, Lnet/sf/json/JSONArray;

    if-eqz v9, :cond_1

    .line 198
    check-cast v8, Lnet/sf/json/JSONArray;

    invoke-static {v8}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;)Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v3, v6, v8}, Lorg/apache/commons/beanutils/DynaBean;->set(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 199
    :cond_1
    const-class v9, Ljava/lang/String;

    invoke-virtual {v9, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-nez v9, :cond_3

    const-class v9, Ljava/lang/Boolean;

    invoke-virtual {v9, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {v7}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v9

    if-nez v9, :cond_3

    const-class v9, Ljava/lang/Character;

    invoke-virtual {v9, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-nez v9, :cond_3

    const-class v9, Lnet/sf/json/JSONFunction;

    invoke-virtual {v9, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_1

    .line 205
    :cond_2
    check-cast v8, Lnet/sf/json/JSONObject;

    invoke-static {v8}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v3, v6, v8}, Lorg/apache/commons/beanutils/DynaBean;->set(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 203
    :cond_3
    :goto_1
    invoke-interface {v3, v6, v8}, Lorg/apache/commons/beanutils/DynaBean;->set(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 208
    :cond_4
    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 210
    sget-object v8, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Tried to assign null value to "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 211
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v8

    invoke-virtual {v8, v7, v0}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v3, v6, v8}, Lorg/apache/commons/beanutils/DynaBean;->set(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 214
    :cond_5
    invoke-interface {v3, v6, v0}, Lorg/apache/commons/beanutils/DynaBean;->set(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception p0

    .line 220
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error while setting property="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 218
    throw p0

    :cond_6
    return-object v3

    :cond_7
    :goto_2
    return-object v0
.end method

.method public static toBean(Lnet/sf/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1

    .line 231
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 232
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 233
    invoke-static {p0, v0}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Lnet/sf/json/JSONObject;Ljava/lang/Class;Ljava/util/Map;)Ljava/lang/Object;
    .locals 1

    .line 249
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 250
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 251
    invoke-virtual {v0, p2}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 252
    invoke-static {p0, v0}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v0, :cond_1f

    .line 472
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v3

    if-nez v3, :cond_1f

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 476
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 477
    invoke-virtual {v3}, Ljava/lang/Class;->isInterface()Z

    move-result v4

    if-nez v4, :cond_1e

    .line 481
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getClassMap()Ljava/util/Map;

    move-result-object v4

    if-nez v4, :cond_1

    .line 483
    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 486
    :cond_1
    invoke-static/range {p0 .. p0}, Lnet/sf/json/util/JSONUtils;->getProperties(Lnet/sf/json/JSONObject;)Ljava/util/Map;

    move-result-object v5

    .line 487
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getJavaPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v6

    .line 488
    invoke-virtual {v0, v2}, Lnet/sf/json/JSONObject;->names(Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .line 489
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1d

    .line 490
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 491
    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Class;

    .line 492
    invoke-virtual {v0, v8}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v6, :cond_2

    .line 493
    invoke-interface {v6, v1, v8, v10}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_0

    .line 496
    :cond_2
    invoke-static {v8, v2}, Lnet/sf/json/util/JSONUtils;->convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;

    move-result-object v11

    .line 498
    :try_start_0
    invoke-static {v1, v11}, Lorg/apache/commons/beanutils/PropertyUtils;->getPropertyDescriptor(Ljava/lang/Object;Ljava/lang/String;)Ljava/beans/PropertyDescriptor;

    move-result-object v12

    if-eqz v12, :cond_3

    .line 499
    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getWriteMethod()Ljava/lang/reflect/Method;

    move-result-object v13

    if-nez v13, :cond_3

    .line 500
    sget-object v10, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Property \'"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\' of "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " has no write method. SKIPPED."

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;)V

    goto :goto_0

    .line 504
    :cond_3
    invoke-static {v10}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v13
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v14, ":"

    if-nez v13, :cond_1b

    .line 505
    :try_start_1
    instance-of v13, v10, Lnet/sf/json/JSONArray;

    if-eqz v13, :cond_b

    if-eqz v12, :cond_a

    .line 506
    const-class v13, Ljava/util/List;

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_4

    goto/16 :goto_3

    .line 513
    :cond_4
    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v13

    invoke-static {v13}, Lnet/sf/json/util/JSONUtils;->getInnerComponentType(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v13

    .line 514
    invoke-static {v11, v4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object v14

    .line 515
    const-class v15, Ljava/lang/Object;

    invoke-virtual {v13, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    if-eqz v14, :cond_5

    const-class v15, Ljava/lang/Object;

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_5

    move-object v13, v14

    .line 519
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v14, v13, v15}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v14

    .line 521
    check-cast v10, Lnet/sf/json/JSONArray;

    invoke-static {v10, v14, v2}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v10

    .line 522
    invoke-virtual {v13}, Ljava/lang/Class;->isPrimitive()Z

    move-result v14

    if-nez v14, :cond_8

    invoke-static {v13}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v14

    if-nez v14, :cond_8

    const-class v14, Ljava/lang/Boolean;

    invoke-virtual {v14, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v14

    if-nez v14, :cond_8

    invoke-static {v13}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result v14

    if-eqz v14, :cond_6

    goto :goto_1

    .line 528
    :cond_6
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    .line 530
    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v12

    const-class v14, Ljava/lang/Object;

    invoke-virtual {v12, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_9

    .line 532
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v12

    const/4 v14, 0x0

    invoke-static {v13, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v12, v14}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v12

    .line 535
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v14

    invoke-virtual {v14, v12}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 537
    new-instance v12, Lnet/sf/ezmorph/array/ObjectArrayMorpher;

    new-instance v14, Lnet/sf/ezmorph/bean/BeanMorpher;

    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v15

    invoke-direct {v14, v13, v15}, Lnet/sf/ezmorph/bean/BeanMorpher;-><init>(Ljava/lang/Class;Lnet/sf/ezmorph/MorpherRegistry;)V

    invoke-direct {v12, v14}, Lnet/sf/ezmorph/array/ObjectArrayMorpher;-><init>(Lnet/sf/ezmorph/Morpher;)V

    .line 539
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v14

    invoke-virtual {v14, v12}, Lnet/sf/ezmorph/MorpherRegistry;->registerMorpher(Lnet/sf/ezmorph/Morpher;)V

    .line 542
    :cond_7
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v12

    const/4 v14, 0x0

    invoke-static {v13, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v12, v13, v10}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    goto :goto_2

    .line 525
    :cond_8
    :goto_1
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v12

    const/4 v14, 0x0

    invoke-static {v13, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v12, v13, v10}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    .line 547
    :cond_9
    :goto_2
    invoke-static {v1, v11, v10, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 507
    :cond_a
    :goto_3
    invoke-static {v4, v11, v8, v9}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v12

    .line 508
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v13, v12, v14}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v12

    .line 510
    check-cast v10, Lnet/sf/json/JSONArray;

    invoke-static {v10, v12, v2}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object v10

    .line 511
    invoke-static {v1, v11, v10, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 549
    :cond_b
    const-class v13, Ljava/lang/String;

    invoke-virtual {v13, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v15, " to bean of class "

    const-string v0, "Tried to assign property "

    if-nez v13, :cond_15

    :try_start_2
    invoke-static {v9}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Class;)Z

    move-result v13

    if-nez v13, :cond_15

    invoke-static {v9}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v13

    if-nez v13, :cond_15

    invoke-static {v9}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result v13

    if-nez v13, :cond_15

    const-class v13, Lnet/sf/json/JSONFunction;

    invoke-virtual {v13, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_c

    goto/16 :goto_4

    :cond_c
    if-eqz v12, :cond_12

    .line 583
    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v0

    .line 584
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->isHandleJettisonSingleElementArray()Z

    move-result v12

    if-eqz v12, :cond_10

    .line 585
    new-instance v12, Lnet/sf/json/JSONArray;

    invoke-direct {v12}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-virtual {v12, v10, v2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v12

    .line 586
    invoke-static {v4, v11, v8, v9}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v13

    .line 587
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v14

    move-object v15, v10

    check-cast v15, Lnet/sf/json/JSONObject;

    invoke-virtual {v14, v13, v15}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v13

    .line 589
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v14

    if-eqz v14, :cond_d

    .line 590
    invoke-static {v12, v13, v2}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 592
    :cond_d
    const-class v14, Ljava/util/Collection;

    invoke-virtual {v14, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v14

    if-eqz v14, :cond_e

    .line 593
    invoke-static {v12, v13, v2}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 595
    :cond_e
    const-class v14, Lnet/sf/json/JSONArray;

    invoke-virtual {v14, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 596
    invoke-static {v1, v11, v12, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 598
    :cond_f
    check-cast v10, Lnet/sf/json/JSONObject;

    invoke-static {v10, v13, v2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 602
    :cond_10
    const-class v12, Ljava/lang/Object;

    if-ne v0, v12, :cond_11

    .line 603
    invoke-static {v4, v11, v8, v9}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_11

    .line 605
    const-class v0, Ljava/lang/Object;

    .line 608
    :cond_11
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v12

    move-object v13, v10

    check-cast v13, Lnet/sf/json/JSONObject;

    invoke-virtual {v12, v0, v13}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    .line 610
    check-cast v10, Lnet/sf/json/JSONObject;

    invoke-static {v10, v0, v2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 613
    :cond_12
    instance-of v12, v1, Ljava/util/Map;

    if-eqz v12, :cond_14

    .line 614
    invoke-static {v11, v4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_13

    .line 615
    invoke-static {v8, v4}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object v0

    .line 617
    :cond_13
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v12

    const/4 v13, 0x0

    invoke-virtual {v12, v0, v13}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    .line 619
    check-cast v10, Lnet/sf/json/JSONObject;

    invoke-static {v10, v0, v2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 622
    :cond_14
    sget-object v10, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v10, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_15
    :goto_4
    if-eqz v12, :cond_19

    .line 553
    invoke-virtual/range {p2 .. p2}, Lnet/sf/json/JsonConfig;->isHandleJettisonEmptyElement()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, ""

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    .line 554
    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_5

    .line 555
    :cond_16
    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 557
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v0, v13}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v0

    .line 559
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v13

    invoke-virtual {v13, v0}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 561
    sget-object v0, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Can\'t transform property \'"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "\' from "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " into "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ". Will register a default BeanMorpher"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 564
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    new-instance v13, Lnet/sf/ezmorph/bean/BeanMorpher;

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v14

    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v15

    invoke-direct {v13, v14, v15}, Lnet/sf/ezmorph/bean/BeanMorpher;-><init>(Ljava/lang/Class;Lnet/sf/ezmorph/MorpherRegistry;)V

    invoke-virtual {v0, v13}, Lnet/sf/ezmorph/MorpherRegistry;->registerMorpher(Lnet/sf/ezmorph/Morpher;)V

    .line 569
    :cond_17
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    invoke-virtual {v12}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v0, v12, v10}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_5

    .line 572
    :cond_18
    invoke-static {v1, v11, v10, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_5

    .line 574
    :cond_19
    instance-of v12, v1, Ljava/util/Map;

    if-eqz v12, :cond_1a

    .line 575
    invoke-static {v1, v11, v10, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_5

    .line 577
    :cond_1a
    sget-object v10, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v10, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_5

    .line 627
    :cond_1b
    invoke-virtual {v9}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 629
    sget-object v0, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Tried to assign null value to "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v10}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 630
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_5

    :cond_1c
    const/4 v0, 0x0

    .line 633
    invoke-static {v1, v11, v0, v2}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_2
    .catch Lnet/sf/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_5
    move-object/from16 v0, p0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 639
    new-instance v1, Lnet/sf/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while setting property="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 637
    throw v0

    :cond_1d
    return-object v1

    .line 478
    :cond_1e
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Root bean is an interface. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    :goto_6
    return-object v1
.end method

.method public static toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    if-eqz v0, :cond_2f

    .line 259
    invoke-virtual/range {p0 .. p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_e

    .line 263
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getRootClass()Ljava/lang/Class;

    move-result-object v9

    .line 264
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getClassMap()Ljava/util/Map;

    move-result-object v1

    if-nez v9, :cond_1

    .line 267
    invoke-static/range {p0 .. p0}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_1
    if-nez v1, :cond_2

    .line 270
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    :cond_2
    move-object v10, v1

    .line 275
    :try_start_0
    invoke-virtual {v9}, Ljava/lang/Class;->isInterface()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 276
    const-class v1, Ljava/util/Map;

    invoke-virtual {v1, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 279
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    goto :goto_0

    .line 277
    :cond_3
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "beanClass is an interface. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 282
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v1

    invoke-virtual {v1, v9, v0}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    :goto_0
    move-object v11, v1

    .line 291
    invoke-static/range {p0 .. p0}, Lnet/sf/json/util/JSONUtils;->getProperties(Lnet/sf/json/JSONObject;)Ljava/util/Map;

    move-result-object v12

    .line 292
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getJavaPropertyFilter()Lnet/sf/json/util/PropertyFilter;

    move-result-object v13

    .line 293
    invoke-virtual/range {p0 .. p1}, Lnet/sf/json/JSONObject;->names(Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v14

    .line 294
    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 295
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Ljava/lang/String;

    .line 296
    invoke-interface {v12, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/Class;

    .line 297
    invoke-virtual {v0, v15}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v13, :cond_5

    .line 298
    invoke-interface {v13, v11, v15, v2}, Lnet/sf/json/util/PropertyFilter;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    .line 301
    :cond_5
    const-class v1, Ljava/util/Map;

    invoke-virtual {v1, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isSkipJavaIdentifierTransformationInMapKeys()Z

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, v15

    goto :goto_2

    :cond_6
    invoke-static {v15, v7}, Lnet/sf/json/util/JSONUtils;->convertToJavaIdentifier(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Ljava/lang/String;

    move-result-object v1

    .line 304
    :goto_2
    invoke-virtual {v7, v9}, Lnet/sf/json/JsonConfig;->findJavaPropertyNameProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/PropertyNameProcessor;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 306
    invoke-interface {v3, v9, v1}, Lnet/sf/json/processors/PropertyNameProcessor;->processPropertyName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_7
    move-object v5, v1

    .line 309
    :try_start_1
    const-class v1, Ljava/util/Map;

    invoke-virtual {v1, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const-string v3, ""

    if-eqz v1, :cond_e

    .line 311
    :try_start_2
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 312
    invoke-static {v11, v5, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    move-object/from16 v17, v12

    :goto_3
    move-object/from16 v16, v13

    goto/16 :goto_b

    .line 313
    :cond_8
    instance-of v1, v2, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_9

    .line 314
    const-class v16, Ljava/util/List;
    :try_end_2
    .catch Lnet/sf/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v1, v5

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v8, v5

    move-object v5, v10

    move-object/from16 v17, v12

    move-object v12, v6

    move-object/from16 v6, v16

    :try_start_3
    invoke-static/range {v1 .. v6}, Lnet/sf/json/JSONObject;->convertPropertyValueToCollection(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object v1

    invoke-static {v11, v8, v1, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_3

    :cond_9
    move-object v8, v5

    move-object/from16 v17, v12

    move-object v12, v6

    .line 316
    const-class v1, Ljava/lang/String;

    invoke-virtual {v1, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_c

    const-class v1, Lnet/sf/json/JSONFunction;

    invoke-virtual {v1, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_4

    .line 325
    :cond_a
    invoke-static {v10, v8, v15, v12}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    .line 326
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v3

    .line 327
    invoke-virtual {v3, v1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 328
    invoke-virtual {v3, v10}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    if-eqz v1, :cond_b

    .line 330
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-static {v2, v3}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v8, v1, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_3

    .line 332
    :cond_b
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-static {v2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11, v8, v1, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_3

    .line 319
    :cond_c
    :goto_4
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isHandleJettisonEmptyElement()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v1, 0x0

    .line 320
    invoke-static {v11, v8, v1, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_3

    .line 322
    :cond_d
    invoke-static {v11, v8, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_3

    :cond_e
    move-object v8, v5

    move-object/from16 v17, v12

    move-object v12, v6

    .line 336
    invoke-static {v11, v8}, Lorg/apache/commons/beanutils/PropertyUtils;->getPropertyDescriptor(Ljava/lang/Object;Ljava/lang/String;)Ljava/beans/PropertyDescriptor;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 337
    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getWriteMethod()Ljava/lang/reflect/Method;

    move-result-object v4

    if-nez v4, :cond_f

    .line 338
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Property \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " has no write method. SKIPPED."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/apache/commons/logging/Log;->info(Ljava/lang/Object;)V
    :try_end_3
    .catch Lnet/sf/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_c

    :cond_f
    const-string v4, " to bean of class "

    const-string v5, "Tried to assign property "

    const-string v6, "Tried to assign null value to "

    const-string v0, ":"

    if-eqz v1, :cond_25

    move-object/from16 v16, v13

    .line 343
    :try_start_4
    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v13

    .line 344
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_23

    .line 345
    instance-of v6, v2, Lnet/sf/json/JSONArray;

    if-eqz v6, :cond_12

    .line 346
    const-class v0, Ljava/util/List;

    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 347
    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v6

    move-object v1, v8

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v5, v10

    invoke-static/range {v1 .. v6}, Lnet/sf/json/JSONObject;->convertPropertyValueToCollection(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 349
    :cond_10
    const-class v0, Ljava/util/Set;

    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 350
    invoke-virtual {v1}, Ljava/beans/PropertyDescriptor;->getPropertyType()Ljava/lang/Class;

    move-result-object v6

    move-object v1, v8

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v5, v10

    invoke-static/range {v1 .. v6}, Lnet/sf/json/JSONObject;->convertPropertyValueToCollection(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 353
    :cond_11
    invoke-static {v8, v2, v13, v7, v10}, Lnet/sf/json/JSONObject;->convertPropertyValueToArray(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Lnet/sf/json/JsonConfig;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 356
    :cond_12
    const-class v6, Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_1d

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_1d

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_1d

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_1d

    const-class v6, Lnet/sf/json/JSONFunction;

    invoke-virtual {v6, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_13

    goto/16 :goto_7

    .line 376
    :cond_13
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isHandleJettisonSingleElementArray()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 377
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-virtual {v0, v2, v7}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object v0

    .line 378
    invoke-static {v10, v8, v15, v12}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    .line 379
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v3

    .line 380
    invoke-virtual {v3, v1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 381
    invoke-virtual {v3, v10}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 382
    invoke-virtual {v13}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 383
    invoke-static {v0, v3}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 384
    :cond_14
    const-class v1, Lnet/sf/json/JSONArray;

    invoke-virtual {v1, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 385
    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 386
    :cond_15
    const-class v1, Ljava/util/List;

    invoke-virtual {v1, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_17

    const-class v1, Ljava/util/Set;

    invoke-virtual {v1, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_5

    .line 392
    :cond_16
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-static {v2, v3}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 388
    :cond_17
    :goto_5
    invoke-virtual {v3, v13}, Lnet/sf/json/JsonConfig;->setCollectionType(Ljava/lang/Class;)V

    .line 389
    invoke-static {v0, v3}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 395
    :cond_18
    const-class v0, Ljava/lang/Object;

    if-eq v13, v0, :cond_19

    invoke-virtual {v13}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 397
    :cond_19
    invoke-static {v8, v10}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 398
    invoke-static {v15, v10}, Lnet/sf/json/JSONObject;->findTargetClass(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Class;

    move-result-object v0

    :cond_1a
    if-nez v0, :cond_1b

    .line 400
    invoke-virtual {v13}, Ljava/lang/Class;->isInterface()Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_6

    :cond_1b
    move-object v13, v0

    .line 403
    :cond_1c
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v0

    .line 404
    invoke-virtual {v0, v13}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 405
    invoke-virtual {v0, v10}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 406
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-static {v2, v0}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    :cond_1d
    :goto_7
    if-eqz v1, :cond_20

    .line 360
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isHandleJettisonEmptyElement()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    .line 361
    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 362
    :cond_1e
    invoke-virtual {v13, v2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 363
    invoke-static {v8, v2, v12, v13}, Lnet/sf/json/JSONObject;->morphPropertyValue(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 366
    :cond_1f
    invoke-static {v11, v8, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    :cond_20
    if-eqz v9, :cond_22

    .line 368
    instance-of v1, v11, Ljava/util/Map;

    if-eqz v1, :cond_21

    goto :goto_8

    .line 371
    :cond_21
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto/16 :goto_b

    .line 369
    :cond_22
    :goto_8
    invoke-static {v11, v8, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 410
    :cond_23
    invoke-virtual {v12}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 412
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 413
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v12, v1}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    :cond_24
    const/4 v0, 0x0

    .line 416
    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    :cond_25
    move-object/from16 v16, v13

    .line 420
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 421
    instance-of v1, v2, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_26

    .line 422
    const-class v6, Ljava/util/List;

    move-object v1, v8

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v5, v10

    invoke-static/range {v1 .. v6}, Lnet/sf/json/JSONObject;->convertPropertyValueToCollection(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 424
    :cond_26
    const-class v1, Ljava/lang/String;

    invoke-virtual {v1, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_29

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_29

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_29

    invoke-static {v12}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_29

    const-class v1, Lnet/sf/json/JSONFunction;

    invoke-virtual {v1, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_9

    .line 436
    :cond_27
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isHandleJettisonSingleElementArray()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 437
    invoke-static {v10, v8, v15, v12}, Lnet/sf/json/JSONObject;->resolveClass(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    .line 438
    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v1

    .line 439
    invoke-virtual {v1, v0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 440
    invoke-virtual {v1, v10}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 441
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-static {v2, v1}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    .line 443
    :cond_28
    invoke-static {v11, v8, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_b

    :cond_29
    :goto_9
    if-eqz v9, :cond_2b

    .line 427
    instance-of v1, v11, Ljava/util/Map;

    if-nez v1, :cond_2b

    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->getPropertySetStrategy()Lnet/sf/json/util/PropertySetStrategy;

    move-result-object v1

    if-nez v1, :cond_2b

    invoke-virtual/range {p1 .. p1}, Lnet/sf/json/JsonConfig;->isIgnorePublicFields()Z

    move-result v1

    if-nez v1, :cond_2a

    goto :goto_a

    .line 431
    :cond_2a
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    goto :goto_b

    .line 429
    :cond_2b
    :goto_a
    invoke-static {v11, v8, v2, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_b

    .line 447
    :cond_2c
    invoke-virtual {v12}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 449
    sget-object v1, Lnet/sf/json/JSONObject;->log:Lorg/apache/commons/logging/Log;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/apache/commons/logging/Log;->warn(Ljava/lang/Object;)V

    .line 450
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v12, v1}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_b

    :cond_2d
    const/4 v0, 0x0

    .line 453
    invoke-static {v11, v8, v0, v7}, Lnet/sf/json/JSONObject;->setProperty(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_4
    .catch Lnet/sf/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :goto_b
    move-object/from16 v0, p0

    move-object/from16 v13, v16

    :goto_c
    move-object/from16 v12, v17

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto :goto_d

    :catch_1
    move-exception v0

    move-object v12, v6

    .line 461
    :goto_d
    new-instance v1, Lnet/sf/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while setting property="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception v0

    .line 459
    throw v0

    :cond_2e
    return-object v11

    :catch_3
    move-exception v0

    .line 288
    new-instance v1, Lnet/sf/json/JSONException;

    invoke-direct {v1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_4
    move-exception v0

    .line 286
    throw v0

    :cond_2f
    :goto_e
    const/4 v0, 0x0

    return-object v0
.end method

.method private verifyIsNull()V
    .locals 2

    .line 2743
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2744
    :cond_0
    new-instance v0, Lnet/sf/json/JSONException;

    const-string v1, "null object"

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method protected _processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    .line 2650
    instance-of v0, p1, Lnet/sf/json/util/JSONTokener;

    if-eqz v0, :cond_0

    .line 2651
    check-cast p1, Lnet/sf/json/util/JSONTokener;

    invoke-static {p1, p2}, Lnet/sf/json/JSONObject;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p1, :cond_1

    .line 2652
    const-class v0, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2653
    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2655
    :cond_1
    invoke-super {p0, p1, p2}, Lnet/sf/json/AbstractJSON;->_processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;D)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1492
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    new-instance p3, Lnet/sf/json/JsonConfig;

    invoke-direct {p3}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;I)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1509
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;J)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1526
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-instance p3, Lnet/sf/json/JsonConfig;

    invoke-direct {p3}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1543
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1560
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulate(Ljava/lang/String;Z)Lnet/sf/json/JSONObject;
    .locals 1

    if-eqz p2, :cond_0

    .line 1475
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->_accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public accumulateAll(Ljava/util/Map;)V
    .locals 1

    .line 1564
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->accumulateAll(Ljava/util/Map;Lnet/sf/json/JsonConfig;)V

    return-void
.end method

.method public accumulateAll(Ljava/util/Map;Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 1568
    instance-of v0, p1, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 1569
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1570
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1571
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1572
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1573
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 1574
    invoke-virtual {p0, v1, v0, p2}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_0

    .line 1577
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1578
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1579
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1580
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1581
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 1582
    invoke-virtual {p0, v1, v0, p2}, Lnet/sf/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public clear()V
    .locals 1

    .line 1588
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p1, :cond_2

    .line 1592
    instance-of v1, p1, Lnet/sf/json/JSONObject;

    if-eqz v1, :cond_2

    .line 1593
    check-cast p1, Lnet/sf/json/JSONObject;

    .line 1594
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->size()I

    move-result v1

    .line 1595
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    return v0

    :cond_0
    if-le v1, v2, :cond_1

    const/4 p1, 0x1

    return p1

    .line 1600
    :cond_1
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    return v0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1

    .line 1608
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 1

    .line 1612
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->containsValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public containsValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z
    .locals 0

    .line 1617
    :try_start_0
    invoke-direct {p0, p1, p2}, Lnet/sf/json/JSONObject;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1621
    iget-object p2, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public discard(Ljava/lang/String;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1631
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1632
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public element(Ljava/lang/String;D)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1687
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1688
    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, p2, p3}, Ljava/lang/Double;-><init>(D)V

    .line 1689
    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 1690
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;I)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1702
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1703
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;J)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1715
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1716
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1764
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1781
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 1786
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->processValue(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p2

    .line 1787
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->_setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_0

    .line 1789
    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :goto_0
    return-object p0

    .line 1783
    :cond_1
    new-instance p1, Lnet/sf/json/JSONException;

    const-string p2, "Null key."

    invoke-direct {p1, p2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public element(Ljava/lang/String;Ljava/util/Collection;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1659
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1672
    instance-of v0, p2, Lnet/sf/json/JSONArray;

    if-nez v0, :cond_0

    .line 1673
    invoke-static {p2, p3}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p2

    .line 1675
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Ljava/util/Map;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1729
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1742
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1743
    instance-of v0, p2, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 1744
    invoke-direct {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->setInternal(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 1746
    :cond_0
    invoke-static {p2, p3}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Z)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1645
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-eqz p2, :cond_0

    .line 1646
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public elementOpt(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 1806
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONObject;->elementOpt(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public elementOpt(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;
    .locals 0

    .line 1821
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1823
    invoke-virtual {p0, p1, p2, p3}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    :cond_0
    return-object p0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 1

    .line 1829
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 8

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 1840
    :cond_1
    instance-of v2, p1, Lnet/sf/json/JSONObject;

    if-nez v2, :cond_2

    return v1

    .line 1844
    :cond_2
    check-cast p1, Lnet/sf/json/JSONObject;

    .line 1846
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1847
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    return v1

    .line 1853
    :cond_4
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    .line 1858
    :cond_5
    invoke-virtual {p1}, Lnet/sf/json/JSONObject;->size()I

    move-result v2

    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->size()I

    move-result v3

    if-eq v2, v3, :cond_6

    return v1

    .line 1862
    :cond_6
    iget-object v2, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1863
    :cond_7
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15

    .line 1864
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1865
    iget-object v4, p1, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    return v1

    .line 1868
    :cond_8
    iget-object v4, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 1869
    iget-object v5, p1, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1871
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v5

    invoke-virtual {v5, v4}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1873
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v4

    invoke-virtual {v4, v3}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_0

    :cond_9
    return v1

    .line 1880
    :cond_a
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v5

    invoke-virtual {v5, v3}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    return v1

    .line 1886
    :cond_b
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_c

    instance-of v6, v3, Lnet/sf/json/JSONFunction;

    if-eqz v6, :cond_c

    .line 1887
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1890
    :cond_c
    instance-of v6, v4, Lnet/sf/json/JSONFunction;

    if-eqz v6, :cond_d

    instance-of v7, v3, Ljava/lang/String;

    if-eqz v7, :cond_d

    .line 1891
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1894
    :cond_d
    instance-of v7, v4, Lnet/sf/json/JSONObject;

    if-eqz v7, :cond_e

    instance-of v7, v3, Lnet/sf/json/JSONObject;

    if-eqz v7, :cond_e

    .line 1895
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1898
    :cond_e
    instance-of v7, v4, Lnet/sf/json/JSONArray;

    if-eqz v7, :cond_f

    instance-of v7, v3, Lnet/sf/json/JSONArray;

    if-eqz v7, :cond_f

    .line 1899
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    :cond_f
    if-eqz v6, :cond_10

    .line 1902
    instance-of v6, v3, Lnet/sf/json/JSONFunction;

    if-eqz v6, :cond_10

    .line 1903
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    :cond_10
    if-eqz v5, :cond_11

    .line 1908
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1911
    :cond_11
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_12

    .line 1912
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1916
    :cond_12
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v5

    .line 1918
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v6

    if-eqz v5, :cond_13

    .line 1920
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v7

    if-eq v5, v7, :cond_13

    .line 1921
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6, v3}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    :cond_13
    if-eqz v6, :cond_14

    .line 1925
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v5

    if-eq v6, v5, :cond_14

    .line 1926
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 1932
    :cond_14
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    :cond_15
    return v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1943
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1944
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1957
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1958
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .locals 4

    .line 1970
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1971
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1973
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    const-string v3, "false"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1976
    :cond_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_3

    check-cast v0, Ljava/lang/String;

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1

    .line 1981
    :cond_3
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] is not a Boolean."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDouble(Ljava/lang/String;)D
    .locals 4

    .line 1993
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 1994
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "] is not a number."

    const-string v2, "JSONObject["

    if-eqz v0, :cond_1

    .line 1997
    :try_start_0
    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    goto :goto_0

    :cond_0
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-wide v0

    .line 2000
    :catch_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2003
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 3

    .line 2016
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2017
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2019
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-int p1, v0

    :goto_0
    return p1

    .line 2021
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] is not a number."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getJSONArray(Ljava/lang/String;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 2033
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2034
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2035
    instance-of v1, v0, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_0

    .line 2036
    check-cast v0, Lnet/sf/json/JSONArray;

    return-object v0

    .line 2038
    :cond_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] is not a JSONArray."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getJSONObject(Ljava/lang/String;)Lnet/sf/json/JSONObject;
    .locals 3

    .line 2050
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2051
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2052
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v1

    invoke-virtual {v1, v0}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2054
    new-instance p1, Lnet/sf/json/JSONObject;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p1

    .line 2055
    :cond_0
    instance-of v1, v0, Lnet/sf/json/JSONObject;

    if-eqz v1, :cond_1

    .line 2056
    check-cast v0, Lnet/sf/json/JSONObject;

    return-object v0

    .line 2058
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] is not a JSONObject."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLong(Ljava/lang/String;)J
    .locals 3

    .line 2071
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2072
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2074
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-long v0, v0

    :goto_0
    return-wide v0

    .line 2076
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] is not a number."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2087
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2088
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2090
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2092
    :cond_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONObject["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public has(Ljava/lang/String;)Z
    .locals 1

    .line 2102
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2103
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 4

    .line 2108
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    const/16 v1, 0x13

    if-eqz v0, :cond_0

    .line 2109
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sf/json/JSONNull;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0

    .line 2112
    :cond_0
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2113
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2114
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2115
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    .line 2116
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 2117
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v3, v2

    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isArray()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 2128
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isNullObject()Z
    .locals 1

    .line 2135
    iget-boolean v0, p0, Lnet/sf/json/JSONObject;->nullObject:Z

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 1

    .line 2149
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public keys()Ljava/util/Iterator;
    .locals 1

    .line 2144
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2145
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public names()Lnet/sf/json/JSONArray;
    .locals 3

    .line 2160
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2161
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    .line 2162
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 2163
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2164
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public names(Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 2177
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2178
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    .line 2179
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 2180
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2181
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public opt(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 2193
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 2194
    :cond_0
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public optBoolean(Ljava/lang/String;)Z
    .locals 1

    .line 2205
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    const/4 v0, 0x0

    .line 2206
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public optBoolean(Ljava/lang/String;Z)Z
    .locals 0

    .line 2219
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2221
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method public optDouble(Ljava/lang/String;)D
    .locals 2

    .line 2236
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 2237
    invoke-virtual {p0, p1, v0, v1}, Lnet/sf/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public optDouble(Ljava/lang/String;D)D
    .locals 1

    .line 2250
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2252
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 2253
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Double;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-wide p1

    :catch_0
    return-wide p2
.end method

.method public optInt(Ljava/lang/String;)I
    .locals 1

    .line 2269
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    const/4 v0, 0x0

    .line 2270
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public optInt(Ljava/lang/String;I)I
    .locals 0

    .line 2283
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2285
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method public optJSONArray(Ljava/lang/String;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 2299
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2300
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 2301
    instance-of v0, p1, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_0

    check-cast p1, Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public optJSONObject(Ljava/lang/String;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 2312
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2313
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 2314
    instance-of v0, p1, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p1, Lnet/sf/json/JSONObject;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public optLong(Ljava/lang/String;)J
    .locals 2

    .line 2326
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    const-wide/16 v0, 0x0

    .line 2327
    invoke-virtual {p0, p1, v0, v1}, Lnet/sf/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public optLong(Ljava/lang/String;J)J
    .locals 0

    .line 2340
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2342
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    return-wide p2
.end method

.method public optString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2357
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    const-string v0, ""

    .line 2358
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2370
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2371
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2372
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    return-object p2
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-eqz p1, :cond_0

    .line 2379
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2380
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

    return-object v0

    .line 2377
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "key is null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 1

    .line 2385
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->putAll(Ljava/util/Map;Lnet/sf/json/JsonConfig;)V

    return-void
.end method

.method public putAll(Ljava/util/Map;Lnet/sf/json/JsonConfig;)V
    .locals 2

    .line 2389
    instance-of v0, p1, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 2390
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 2391
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 2392
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 2393
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2394
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    .line 2395
    iget-object v1, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2398
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 2399
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2400
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2401
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 2402
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 2403
    invoke-virtual {p0, v1, v0, p2}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 2409
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 2420
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    .line 2421
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 2431
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public toJSONArray(Lnet/sf/json/JSONArray;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 2444
    invoke-direct {p0}, Lnet/sf/json/JSONObject;->verifyIsNull()V

    if-eqz p1, :cond_2

    .line 2445
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2448
    :cond_0
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 2449
    :goto_0
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2450
    invoke-virtual {p1, v1}, Lnet/sf/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/sf/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 2468
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2469
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2473
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 2474
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 2476
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2477
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    const/16 v2, 0x2c

    .line 2478
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2480
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2481
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v3, 0x3a

    .line 2482
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2483
    iget-object v3, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    const/16 v0, 0x7d

    .line 2485
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2486
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .locals 1

    .line 2506
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2507
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    .line 2511
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x0

    .line 2513
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONObject;->toString(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString(II)Ljava/lang/String;
    .locals 10

    .line 2530
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2531
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2535
    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->size()I

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "{}"

    return-object p1

    :cond_1
    if-nez p1, :cond_2

    .line 2540
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2542
    :cond_2
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 2543
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    add-int v3, p2, p1

    const-string v4, ": "

    const/4 v5, 0x1

    if-ne v0, v5, :cond_3

    .line 2547
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 2548
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2549
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2550
    iget-object v1, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_4

    .line 2552
    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/16 v6, 0xa

    const/16 v7, 0x20

    const/4 v8, 0x0

    if-eqz v0, :cond_6

    .line 2553
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 2554
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    if-le v9, v5, :cond_4

    const-string v6, ",\n"

    .line 2555
    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 2557
    :cond_4
    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_1
    if-ge v8, v3, :cond_5

    .line 2560
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 2562
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2563
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2564
    iget-object v6, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1, v3}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 2566
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result p1

    if-le p1, v5, :cond_7

    .line 2567
    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 p1, 0x0

    :goto_2
    if-ge p1, p2, :cond_7

    .line 2569
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_7
    const/4 p1, 0x0

    :goto_3
    if-ge p1, p2, :cond_8

    .line 2573
    invoke-virtual {v2, v8, v7}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_8
    :goto_4
    const/16 p1, 0x7d

    .line 2576
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2577
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public values()Ljava/util/Collection;
    .locals 1

    .line 2581
    iget-object v0, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/io/Writer;)Ljava/io/Writer;
    .locals 3

    .line 2595
    :try_start_0
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->isNullObject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2596
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sf/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p1

    :cond_0
    const/4 v0, 0x0

    .line 2602
    invoke-virtual {p0}, Lnet/sf/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    const/16 v2, 0x7b

    .line 2603
    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    .line 2605
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz v0, :cond_1

    const/16 v0, 0x2c

    .line 2607
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    .line 2609
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 2610
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v2, 0x3a

    .line 2611
    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    .line 2612
    iget-object v2, p0, Lnet/sf/json/JSONObject;->properties:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2613
    instance-of v2, v0, Lnet/sf/json/JSONObject;

    if-eqz v2, :cond_2

    .line 2614
    check-cast v0, Lnet/sf/json/JSONObject;

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONObject;->write(Ljava/io/Writer;)Ljava/io/Writer;

    goto :goto_1

    .line 2615
    :cond_2
    instance-of v2, v0, Lnet/sf/json/JSONArray;

    if-eqz v2, :cond_3

    .line 2616
    check-cast v0, Lnet/sf/json/JSONArray;

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONArray;->write(Ljava/io/Writer;)Ljava/io/Writer;

    goto :goto_1

    .line 2618
    :cond_3
    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const/16 v0, 0x7d

    .line 2622
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2625
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
