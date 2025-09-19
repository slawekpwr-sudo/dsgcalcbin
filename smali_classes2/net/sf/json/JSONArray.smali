.class public final Lnet/sf/json/JSONArray;
.super Lnet/sf/json/AbstractJSON;
.source "JSONArray.java"

# interfaces
.implements Lnet/sf/json/JSON;
.implements Ljava/util/List;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sf/json/JSONArray$JSONArrayListIterator;
    }
.end annotation


# instance fields
.field private elements:Ljava/util/List;

.field private expandElements:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1232
    invoke-direct {p0}, Lnet/sf/json/AbstractJSON;-><init>()V

    .line 1233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    return-void
.end method

.method private _addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 0

    .line 2500
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method private static _fromArray(Ljava/lang/Enum;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 817
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 819
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 826
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 827
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 828
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 829
    throw p0

    :catch_1
    move-exception v0

    .line 822
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 823
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 824
    throw v0

    .line 832
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 833
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    if-eqz p0, :cond_1

    .line 835
    invoke-direct {v0, p0, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    const/4 v1, 0x0

    .line 836
    invoke-virtual {v0, v1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    .line 844
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 845
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0

    .line 838
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    const-string v1, "enum value is null"

    invoke-direct {v0, v1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    .line 839
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 840
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 841
    throw v0
.end method

.method private static _fromArray([BLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 4

    .line 707
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 709
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 716
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 717
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 718
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 719
    throw p0

    :catch_1
    move-exception v0

    .line 712
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 713
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 714
    throw v0

    .line 722
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 723
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 724
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 725
    new-instance v2, Ljava/lang/Byte;

    aget-byte v3, p0, v1

    invoke-direct {v2, v3}, Ljava/lang/Byte;-><init>(B)V

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->transformNumber(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 726
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 727
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 730
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 731
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromArray([CLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 4

    .line 741
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 743
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 750
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 751
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 752
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 753
    throw p0

    :catch_1
    move-exception v0

    .line 746
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 747
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 748
    throw v0

    .line 756
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 757
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 758
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 759
    new-instance v2, Ljava/lang/Character;

    aget-char v3, p0, v1

    invoke-direct {v2, v3}, Ljava/lang/Character;-><init>(C)V

    .line 760
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 761
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 764
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 765
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromArray([DLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 5

    .line 775
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 777
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 784
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 785
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 786
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 787
    throw p0

    :catch_1
    move-exception v0

    .line 780
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 781
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 782
    throw v0

    .line 790
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 791
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 793
    :goto_0
    :try_start_1
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 794
    new-instance v2, Ljava/lang/Double;

    aget-wide v3, p0, v1

    invoke-direct {v2, v3, v4}, Ljava/lang/Double;-><init>(D)V

    .line 795
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 796
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 797
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 805
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 806
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0

    :catch_2
    move-exception v0

    .line 800
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 801
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 802
    throw v0
.end method

.method private static _fromArray([FLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 4

    .line 855
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 857
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 864
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 865
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 866
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 867
    throw p0

    :catch_1
    move-exception v0

    .line 860
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 861
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 862
    throw v0

    .line 870
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 871
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 873
    :goto_0
    :try_start_1
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 874
    new-instance v2, Ljava/lang/Float;

    aget v3, p0, v1

    invoke-direct {v2, v3}, Ljava/lang/Float;-><init>(F)V

    .line 875
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 876
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 877
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 885
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 886
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0

    :catch_2
    move-exception v0

    .line 880
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 881
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 882
    throw v0
.end method

.method private static _fromArray([ILnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 4

    .line 896
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 898
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 905
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 906
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 907
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 908
    throw p0

    :catch_1
    move-exception v0

    .line 901
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 902
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 903
    throw v0

    .line 911
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 912
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 913
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 914
    new-instance v2, Ljava/lang/Integer;

    aget v3, p0, v1

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    .line 915
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 916
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 919
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 920
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromArray([JLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 5

    .line 930
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 932
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 939
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 940
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 941
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 942
    throw p0

    :catch_1
    move-exception v0

    .line 935
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 936
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 937
    throw v0

    .line 945
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 946
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 947
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 948
    new-instance v2, Ljava/lang/Long;

    aget-wide v3, p0, v1

    invoke-direct {v2, v3, v4}, Ljava/lang/Long;-><init>(J)V

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->transformNumber(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 949
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 950
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 953
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 954
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromArray([Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 961
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 963
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 970
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 971
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 972
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 973
    throw p0

    :catch_1
    move-exception v0

    .line 966
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 967
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 968
    throw v0

    .line 976
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 977
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 979
    :goto_0
    :try_start_1
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 980
    aget-object v2, p0, v1

    .line 981
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 982
    invoke-virtual {v0, v1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 995
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 996
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0

    :catch_2
    move-exception v0

    .line 989
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 990
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 991
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 992
    throw p0

    :catch_3
    move-exception v0

    .line 985
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 986
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 987
    throw v0
.end method

.method private static _fromArray([SLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 4

    .line 1006
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1008
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 1015
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1016
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1017
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1018
    throw p0

    :catch_1
    move-exception v0

    .line 1011
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1012
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1013
    throw v0

    .line 1021
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1022
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 1023
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 1024
    new-instance v2, Ljava/lang/Short;

    aget-short v3, p0, v1

    invoke-direct {v2, v3}, Ljava/lang/Short;-><init>(S)V

    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->transformNumber(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    .line 1025
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 1026
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1029
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1030
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromArray([ZLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 673
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 675
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 682
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 683
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 684
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 685
    throw p0

    :catch_1
    move-exception v0

    .line 678
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 679
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 680
    throw v0

    .line 688
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 689
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 690
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 691
    aget-boolean v2, p0, v1

    if-eqz v2, :cond_1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 692
    :goto_1
    invoke-direct {v0, v2, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    .line 693
    invoke-static {v1, v2, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 696
    :cond_2
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 697
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromCollection(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 5

    .line 1035
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1037
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 1044
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1045
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1046
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1047
    throw p0

    :catch_1
    move-exception v0

    .line 1040
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1041
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1042
    throw v0

    .line 1050
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1051
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 1054
    :try_start_1
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1055
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1056
    invoke-direct {v0, v3, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    add-int/lit8 v3, v1, 0x1

    .line 1057
    invoke-virtual {v0, v1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    :try_end_1
    .catch Lnet/sf/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    move v1, v3

    goto :goto_0

    .line 1070
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1071
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0

    :catch_2
    move-exception v0

    .line 1064
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1065
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1066
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1067
    throw p0

    :catch_3
    move-exception v0

    .line 1060
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1061
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1062
    throw v0
.end method

.method private static _fromJSONArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 5

    .line 1076
    invoke-static {p0}, Lnet/sf/json/JSONArray;->addInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1078
    :try_start_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCycleDetectionStrategy()Lnet/sf/json/util/CycleDetectionStrategy;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/sf/json/util/CycleDetectionStrategy;->handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 1085
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1086
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    .line 1087
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1088
    throw p0

    :catch_1
    move-exception v0

    .line 1081
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1082
    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1083
    throw v0

    .line 1091
    :cond_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1092
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 1094
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1095
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1096
    invoke-direct {v0, v3, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    add-int/lit8 v4, v1, 0x1

    .line 1097
    invoke-static {v1, v3, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    move v1, v4

    goto :goto_0

    .line 1100
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->removeInstance(Ljava/lang/Object;)V

    .line 1101
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v0
.end method

.method private static _fromJSONString(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1106
    new-instance v0, Lnet/sf/json/util/JSONTokener;

    invoke-interface {p0}, Lnet/sf/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/sf/json/util/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static _fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 12

    const-string v0, "\""

    .line 1111
    new-instance v1, Lnet/sf/json/JSONArray;

    invoke-direct {v1}, Lnet/sf/json/JSONArray;-><init>()V

    .line 1115
    :try_start_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_d

    .line 1118
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 1119
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v2

    const/16 v3, 0x5d

    if-ne v2, v3, :cond_0

    .line 1120
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v1

    .line 1123
    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 1125
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v5

    const/16 v6, 0x2c

    if-ne v5, v6, :cond_1

    .line 1126
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 1127
    iget-object v5, v1, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v4, 0x1

    .line 1128
    invoke-virtual {v1, v4}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v4, v7, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    :goto_1
    move v4, v5

    goto/16 :goto_5

    .line 1130
    :cond_1
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 1131
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->nextValue(Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v5

    .line 1132
    invoke-static {v5}, Lnet/sf/json/util/JSONUtils;->isFunctionHeader(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 1133
    instance-of v7, v5, Ljava/lang/String;

    if-eqz v7, :cond_2

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1134
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    goto :goto_2

    .line 1137
    :cond_2
    invoke-direct {v1, v5, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    :goto_2
    add-int/lit8 v5, v4, 0x1

    .line 1139
    invoke-virtual {v1, v4}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v4, v7, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto :goto_1

    .line 1142
    :cond_3
    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lnet/sf/json/util/JSONUtils;->getFunctionParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1145
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v9, 0x0

    .line 1147
    :cond_4
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v10

    if-nez v10, :cond_5

    goto :goto_3

    :cond_5
    const/16 v11, 0x7b

    if-ne v10, v11, :cond_6

    add-int/lit8 v9, v9, 0x1

    :cond_6
    const/16 v11, 0x7d

    if-ne v10, v11, :cond_7

    add-int/lit8 v9, v9, -0x1

    .line 1157
    :cond_7
    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-nez v9, :cond_4

    :goto_3
    if-nez v9, :cond_c

    .line 1166
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1167
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    invoke-virtual {v5, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1169
    new-instance v8, Lnet/sf/json/JSONFunction;

    if-eqz v7, :cond_8

    const-string v9, ","

    invoke-static {v7, v9}, Lorg/apache/commons/lang/StringUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_8
    const/4 v7, 0x0

    :goto_4
    invoke-direct {v8, v7, v5}, Lnet/sf/json/JSONFunction;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v8, p1}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    add-int/lit8 v5, v4, 0x1

    .line 1171
    invoke-virtual {v1, v4}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v4, v7, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    goto/16 :goto_1

    .line 1174
    :goto_5
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v5

    if-eq v5, v6, :cond_a

    const/16 v6, 0x3b

    if-eq v5, v6, :cond_a

    if-ne v5, v3, :cond_9

    .line 1184
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v1

    :cond_9
    const-string v0, "Expected a \',\' or \']\'"

    .line 1187
    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p0

    throw p0

    .line 1177
    :cond_a
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v5

    if-ne v5, v3, :cond_b

    .line 1178
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayEndEvent(Lnet/sf/json/JsonConfig;)V

    return-object v1

    .line 1181
    :cond_b
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    goto/16 :goto_0

    .line 1163
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unbalanced \'{\' or \'}\' on prop: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p0

    throw p0

    :cond_d
    const-string v0, "A JSONArray text must start with \'[\'"

    .line 1116
    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p0

    throw p0
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 1191
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fireErrorEvent(Lnet/sf/json/JSONException;Lnet/sf/json/JsonConfig;)V

    .line 1192
    throw p0
.end method

.method private static _fromString(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1197
    new-instance v0, Lnet/sf/json/util/JSONTokener;

    invoke-direct {v0, p0}, Lnet/sf/json/util/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lnet/sf/json/JSONArray;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 0

    .line 2525
    invoke-direct {p0, p1, p2}, Lnet/sf/json/JSONArray;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lnet/sf/json/JSONArray;->_addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public static fromObject(Ljava/lang/Object;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 105
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 3

    .line 118
    instance-of v0, p0, Lnet/sf/json/JSONString;

    if-eqz v0, :cond_0

    .line 119
    check-cast p0, Lnet/sf/json/JSONString;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromJSONString(Lnet/sf/json/JSONString;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 120
    :cond_0
    instance-of v0, p0, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_1

    .line 121
    check-cast p0, Lnet/sf/json/JSONArray;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromJSONArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 122
    :cond_1
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_2

    .line 123
    check-cast p0, Ljava/util/Collection;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromCollection(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 124
    :cond_2
    instance-of v0, p0, Lnet/sf/json/util/JSONTokener;

    if-eqz v0, :cond_3

    .line 125
    check-cast p0, Lnet/sf/json/util/JSONTokener;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 126
    :cond_3
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 127
    check-cast p0, Ljava/lang/String;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromString(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_4
    const-string v0, "Unsupported type"

    if-eqz p0, :cond_e

    .line 128
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 130
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    .line 132
    invoke-virtual {v1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_5

    .line 133
    check-cast p0, [Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 135
    :cond_5
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_6

    .line 136
    check-cast p0, [Z

    check-cast p0, [Z

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([ZLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 137
    :cond_6
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_7

    .line 138
    check-cast p0, [B

    check-cast p0, [B

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([BLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 139
    :cond_7
    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_8

    .line 140
    check-cast p0, [S

    check-cast p0, [S

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([SLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 141
    :cond_8
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_9

    .line 142
    check-cast p0, [I

    check-cast p0, [I

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([ILnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 143
    :cond_9
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_a

    .line 144
    check-cast p0, [J

    check-cast p0, [J

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([JLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 145
    :cond_a
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_b

    .line 146
    check-cast p0, [F

    check-cast p0, [F

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([FLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 147
    :cond_b
    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_c

    .line 148
    check-cast p0, [D

    check-cast p0, [D

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([DLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 149
    :cond_c
    sget-object v2, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_d

    .line 150
    check-cast p0, [C

    check-cast p0, [C

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray([CLnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 152
    :cond_d
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 155
    :cond_e
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isBoolean(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isString(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    instance-of v1, p0, Lnet/sf/json/JSON;

    if-eqz v1, :cond_f

    goto :goto_0

    .line 163
    :cond_f
    instance-of v1, p0, Ljava/lang/Enum;

    if-eqz v1, :cond_10

    .line 164
    check-cast p0, Ljava/lang/Enum;

    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->_fromArray(Ljava/lang/Enum;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    return-object p0

    .line 165
    :cond_10
    instance-of v1, p0, Ljava/lang/annotation/Annotation;

    if-nez v1, :cond_13

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isAnnotation()Z

    move-result v1

    if-nez v1, :cond_13

    .line 168
    :cond_11
    invoke-static {p0}, Lnet/sf/json/util/JSONUtils;->isObject(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 169
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 170
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, p0}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONObject;)Lnet/sf/json/JSONArray;

    move-result-object p0

    .line 171
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    .line 172
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    return-object p0

    .line 175
    :cond_12
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 167
    :cond_13
    new-instance p0, Lnet/sf/json/JSONException;

    invoke-direct {p0, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 158
    :cond_14
    :goto_0
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    .line 159
    new-instance v0, Lnet/sf/json/JSONArray;

    invoke-direct {v0}, Lnet/sf/json/JSONArray;-><init>()V

    invoke-virtual {v0, p0, p1}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p0

    .line 160
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0, p1}, Lnet/sf/json/JSONArray;->fireElementAddedEvent(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    .line 161
    invoke-static {p1}, Lnet/sf/json/JSONArray;->fireArrayStartEvent(Lnet/sf/json/JsonConfig;)V

    return-object p0
.end method

.method public static getCollectionType(Ljava/beans/PropertyDescriptor;Z)[Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sf/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 189
    invoke-virtual {p0}, Ljava/beans/PropertyDescriptor;->getReadMethod()Ljava/lang/reflect/Method;

    move-result-object p0

    .line 190
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object p0

    goto :goto_0

    .line 192
    :cond_0
    invoke-virtual {p0}, Ljava/beans/PropertyDescriptor;->getWriteMethod()Ljava/lang/reflect/Method;

    move-result-object p0

    .line 193
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object p1

    .line 195
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v2, v1, :cond_3

    .line 198
    aget-object p0, p1, v0

    .line 201
    :goto_0
    instance-of p1, p0, Ljava/lang/reflect/ParameterizedType;

    if-nez p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 207
    :cond_1
    check-cast p0, Ljava/lang/reflect/ParameterizedType;

    .line 208
    invoke-interface {p0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p0

    .line 210
    array-length p1, p0

    new-array p1, p1, [Ljava/lang/Class;

    .line 211
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 212
    aget-object v1, p0, v0

    check-cast v1, Ljava/lang/Class;

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-object p1

    .line 196
    :cond_3
    new-instance p1, Lnet/sf/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "method "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not a standard setter"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getDimensions(Lnet/sf/json/JSONArray;)[I
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 223
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 227
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-static {p0, v1, v0}, Lnet/sf/json/JSONArray;->processArrayDimensions(Lnet/sf/json/JSONArray;Ljava/util/List;I)V

    .line 229
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [I

    .line 231
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    .line 232
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, p0, v0

    move v0, v2

    goto :goto_0

    :cond_1
    return-object p0

    :cond_2
    :goto_1
    const/4 p0, 0x1

    new-array p0, p0, [I

    aput v0, p0, v0

    return-object p0
.end method

.method private static processArrayDimensions(Lnet/sf/json/JSONArray;Ljava/util/List;I)V
    .locals 2

    .line 1201
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-gt v0, p2, :cond_0

    .line 1202
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1204
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1205
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    if-le v1, v0, :cond_1

    .line 1206
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p1, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1209
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1210
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1211
    instance-of v1, v0, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_2

    .line 1212
    check-cast v0, Lnet/sf/json/JSONArray;

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, p1, v1}, Lnet/sf/json/JSONArray;->processArrayDimensions(Lnet/sf/json/JSONArray;Ljava/util/List;I)V

    goto :goto_1

    :cond_3
    return-void
.end method

.method private processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_1

    .line 2530
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnet/sf/json/JsonConfig;->findJsonValueProcessor(Ljava/lang/Class;)Lnet/sf/json/processors/JsonValueProcessor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2532
    invoke-interface {v0, p1, p2}, Lnet/sf/json/processors/JsonValueProcessor;->processArrayValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    .line 2533
    invoke-static {p1}, Lnet/sf/json/processors/JsonVerifier;->isValidJsonValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2534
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

    .line 2538
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->_processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public static toArray(Lnet/sf/json/JSONArray;)Ljava/lang/Object;
    .locals 1

    .line 241
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toArray(Lnet/sf/json/JSONArray;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1

    .line 248
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 249
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 250
    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toArray(Lnet/sf/json/JSONArray;Ljava/lang/Class;Ljava/util/Map;)Ljava/lang/Object;
    .locals 1

    .line 265
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 266
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 267
    invoke-virtual {v0, p2}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 268
    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toArray(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 8

    .line 332
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 333
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 334
    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 337
    :cond_0
    invoke-static {p0}, Lnet/sf/json/JSONArray;->getDimensions(Lnet/sf/json/JSONArray;)[I

    move-result-object v1

    if-nez v0, :cond_1

    .line 338
    const-class v3, Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-object v3, v0

    :goto_0
    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    .line 340
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v3

    :goto_1
    if-ge v2, v3, :cond_7

    .line 342
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 343
    invoke-static {v4}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    .line 344
    invoke-static {v1, v2, v6}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_3

    .line 346
    :cond_2
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 347
    const-class v7, Lnet/sf/json/JSONArray;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 348
    check-cast v4, Lnet/sf/json/JSONArray;

    invoke-static {v4, p1, p2}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v2, v4}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    .line 349
    :cond_3
    const-class v7, Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Ljava/lang/Boolean;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v5}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Ljava/lang/Character;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Lnet/sf/json/JSONFunction;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    .line 360
    :cond_4
    :try_start_0
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v7, v6}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v5

    .line 362
    check-cast v4, Lnet/sf/json/JSONObject;

    invoke-static {v4, v5, p2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v2, v4}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    .line 366
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 364
    throw p0

    :cond_5
    :goto_2
    if-eqz v0, :cond_6

    .line 353
    invoke-virtual {v0, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 354
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v5

    invoke-virtual {v5, v0, v4}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 357
    :cond_6
    invoke-static {v1, v2, v4}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_7
    return-object v1
.end method

.method public static toArray(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 8

    .line 275
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getRootClass()Ljava/lang/Class;

    move-result-object v0

    .line 276
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getClassMap()Ljava/util/Map;

    move-result-object v1

    .line 278
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    if-nez v0, :cond_0

    .line 279
    const-class v0, Ljava/lang/Object;

    :cond_0
    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 282
    :cond_1
    invoke-static {p0}, Lnet/sf/json/JSONArray;->getDimensions(Lnet/sf/json/JSONArray;)[I

    move-result-object v2

    if-nez v0, :cond_2

    .line 283
    const-class v4, Ljava/lang/Object;

    goto :goto_0

    :cond_2
    move-object v4, v0

    :goto_0
    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    .line 285
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v4

    :goto_1
    if-ge v3, v4, :cond_e

    .line 287
    invoke-virtual {p0, v3}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 288
    invoke-static {v5}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v5, 0x0

    .line 289
    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_3

    .line 291
    :cond_3
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 292
    const-class v7, Lnet/sf/json/JSONArray;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 293
    check-cast v5, Lnet/sf/json/JSONArray;

    invoke-static {v5, v0, v1}, Lnet/sf/json/JSONArray;->toArray(Lnet/sf/json/JSONArray;Ljava/lang/Class;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_3

    .line 294
    :cond_4
    const-class v7, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_c

    const-class v7, Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_c

    const-class v7, Ljava/lang/Character;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_c

    const-class v7, Lnet/sf/json/JSONFunction;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_2

    .line 303
    :cond_5
    invoke-static {v6}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_a

    if-eqz v0, :cond_7

    .line 304
    const-class v6, Ljava/lang/Byte;

    invoke-virtual {v6, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_6

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {v6, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 306
    :cond_6
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(Ljava/lang/String;)Ljava/lang/Byte;

    move-result-object v5

    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    :cond_7
    if-eqz v0, :cond_9

    .line 307
    const-class v6, Ljava/lang/Short;

    invoke-virtual {v6, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_8

    sget-object v6, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {v6, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 309
    :cond_8
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v5

    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    .line 311
    :cond_9
    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    :cond_a
    if-eqz v0, :cond_b

    .line 315
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v6

    .line 316
    invoke-virtual {v6, v0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 317
    invoke-virtual {v6, v1}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 318
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5, v6}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    .line 320
    :cond_b
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_3

    :cond_c
    :goto_2
    if-eqz v0, :cond_d

    .line 298
    invoke-virtual {v0, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_d

    .line 299
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v6, v0, v5}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 302
    :cond_d
    invoke-static {v2, v3, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_e
    return-object v2
.end method

.method public static toCollection(Lnet/sf/json/JSONArray;)Ljava/util/Collection;
    .locals 1

    .line 378
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public static toCollection(Lnet/sf/json/JSONArray;Ljava/lang/Class;)Ljava/util/Collection;
    .locals 1

    .line 385
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 386
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 387
    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public static toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;
    .locals 9

    .line 396
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getCollectionType()Ljava/lang/Class;

    move-result-object v0

    .line 398
    invoke-virtual {v0}, Ljava/lang/Class;->isInterface()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 399
    const-class v1, Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 400
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    .line 401
    :cond_0
    const-class v1, Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 402
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    goto :goto_0

    .line 404
    :cond_1
    new-instance p0, Lnet/sf/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unknown interface: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 408
    :cond_2
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 416
    :goto_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getRootClass()Ljava/lang/Class;

    move-result-object v1

    .line 417
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getClassMap()Ljava/util/Map;

    move-result-object v2

    .line 419
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_9

    .line 421
    invoke-virtual {p0, v4}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 423
    invoke-static {v5}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v5, 0x0

    .line 424
    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    .line 426
    :cond_3
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 427
    const-class v7, Lnet/sf/json/JSONArray;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 428
    check-cast v5, Lnet/sf/json/JSONArray;

    invoke-static {v5, p1}, Lnet/sf/json/JSONArray;->toCollection(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 429
    :cond_4
    const-class v7, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_7

    const-class v7, Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-static {v6}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_7

    const-class v7, Ljava/lang/Character;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_7

    const-class v7, Lnet/sf/json/JSONFunction;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_2

    :cond_5
    if-eqz v1, :cond_6

    .line 441
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v6

    .line 442
    invoke-virtual {v6, v1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 443
    invoke-virtual {v6, v2}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 444
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5, v6}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 446
    :cond_6
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    :goto_2
    if-eqz v1, :cond_8

    .line 434
    invoke-virtual {v1, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 435
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v6, v1, v5}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 438
    :cond_8
    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_9
    return-object v0

    :catch_0
    move-exception p0

    .line 412
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 410
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static toList(Lnet/sf/json/JSONArray;)Ljava/util/List;
    .locals 1

    .line 544
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static toList(Lnet/sf/json/JSONArray;Ljava/lang/Class;)Ljava/util/List;
    .locals 1

    .line 554
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 555
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 556
    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static toList(Lnet/sf/json/JSONArray;Ljava/lang/Class;Ljava/util/Map;)Ljava/util/List;
    .locals 1

    .line 574
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    .line 575
    invoke-virtual {v0, p1}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 576
    invoke-virtual {v0, p2}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 577
    invoke-static {p0, v0}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static toList(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/util/List;
    .locals 7

    .line 632
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 636
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 637
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 639
    invoke-virtual {p0, v2}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 640
    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 641
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 643
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 644
    const-class v6, Lnet/sf/json/JSONArray;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 645
    check-cast v3, Lnet/sf/json/JSONArray;

    invoke-static {v3, p1, p2}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 646
    :cond_2
    const-class v6, Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_4

    const-class v6, Ljava/lang/Boolean;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {v4}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_4

    const-class v6, Ljava/lang/Character;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_4

    const-class v6, Lnet/sf/json/JSONFunction;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 653
    :cond_3
    :try_start_0
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->getNewBeanInstanceStrategy()Lnet/sf/json/util/NewBeanInstanceStrategy;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Lnet/sf/json/util/NewBeanInstanceStrategy;->newInstance(Ljava/lang/Class;Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v4

    .line 655
    check-cast v3, Lnet/sf/json/JSONObject;

    invoke-static {v3, v4, p2}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 659
    new-instance p1, Lnet/sf/json/JSONException;

    invoke-direct {p1, p0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 657
    throw p0

    .line 650
    :cond_4
    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0

    .line 633
    :cond_6
    :goto_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static toList(Lnet/sf/json/JSONArray;Lnet/sf/json/JsonConfig;)Ljava/util/List;
    .locals 8

    .line 587
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 588
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 591
    :cond_0
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getRootClass()Ljava/lang/Class;

    move-result-object v0

    .line 592
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->getClassMap()Ljava/util/Map;

    move-result-object v1

    .line 594
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 595
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_7

    .line 597
    invoke-virtual {p0, v4}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 598
    invoke-static {v5}, Lnet/sf/json/util/JSONUtils;->isNull(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v5, 0x0

    .line 599
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 601
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 602
    const-class v7, Lnet/sf/json/JSONArray;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 603
    check-cast v5, Lnet/sf/json/JSONArray;

    invoke-static {v5, v0, v1}, Lnet/sf/json/JSONArray;->toList(Lnet/sf/json/JSONArray;Ljava/lang/Class;Ljava/util/Map;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 604
    :cond_2
    const-class v7, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v6}, Lnet/sf/json/util/JSONUtils;->isNumber(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Ljava/lang/Character;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_5

    const-class v7, Lnet/sf/json/JSONFunction;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 615
    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->copy()Lnet/sf/json/JsonConfig;

    move-result-object v6

    .line 616
    invoke-virtual {v6, v0}, Lnet/sf/json/JsonConfig;->setRootClass(Ljava/lang/Class;)V

    .line 617
    invoke-virtual {v6, v1}, Lnet/sf/json/JsonConfig;->setClassMap(Ljava/util/Map;)V

    .line 618
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5, v6}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 620
    :cond_4
    check-cast v5, Lnet/sf/json/JSONObject;

    invoke-static {v5}, Lnet/sf/json/JSONObject;->toBean(Lnet/sf/json/JSONObject;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_1
    if-eqz v0, :cond_6

    .line 608
    invoke-virtual {v0, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 609
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v6, v0, v5}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 612
    :cond_6
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_7
    return-object v2
.end method


# virtual methods
.method protected _processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 2

    .line 2505
    instance-of v0, p1, Lnet/sf/json/util/JSONTokener;

    if-eqz v0, :cond_0

    .line 2506
    check-cast p1, Lnet/sf/json/util/JSONTokener;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->_fromJSONTokener(Lnet/sf/json/util/JSONTokener;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p1, :cond_1

    .line 2507
    const-class v0, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2508
    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2509
    :cond_1
    instance-of v0, p1, Ljava/lang/annotation/Annotation;

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isAnnotation()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2513
    :cond_2
    invoke-super {p0, p1, p2}, Lnet/sf/json/AbstractJSON;->_processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 2511
    :cond_3
    new-instance p1, Lnet/sf/json/JSONException;

    const-string p2, "Unsupported type"

    invoke-direct {p1, p2}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public add(ILjava/lang/Object;)V
    .locals 1

    .line 1237
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->add(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V

    return-void
.end method

.method public add(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)V
    .locals 1

    .line 1241
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-direct {p0, p2, p3}, Lnet/sf/json/JSONArray;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1

    .line 1245
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->add(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public add(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z
    .locals 0

    .line 1249
    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    const/4 p1, 0x1

    return p1
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 1

    .line 1268
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->addAll(ILjava/util/Collection;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public addAll(ILjava/util/Collection;Lnet/sf/json/JsonConfig;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 1272
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1276
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1277
    iget-object v1, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    add-int/lit8 v2, v0, 0x1

    add-int/2addr v0, p1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v3, p3}, Lnet/sf/json/JSONArray;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    return v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1

    .line 1254
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->addAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public addAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z
    .locals 1

    if-eqz p1, :cond_2

    .line 1258
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1261
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1262
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method protected addString(Ljava/lang/String;)Lnet/sf/json/JSONArray;
    .locals 1

    if-eqz p1, :cond_0

    .line 2486
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public clear()V
    .locals 1

    .line 1283
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p1, :cond_2

    .line 1287
    instance-of v1, p1, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_2

    .line 1288
    check-cast p1, Lnet/sf/json/JSONArray;

    .line 1289
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v1

    .line 1290
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    return v0

    :cond_0
    if-le v1, v2, :cond_1

    const/4 p1, 0x1

    return p1

    .line 1295
    :cond_1
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    return v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 1303
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->contains(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public contains(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Z
    .locals 1

    .line 1307
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-direct {p0, p1, p2}, Lnet/sf/json/JSONArray;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 1

    .line 1311
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->containsAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public containsAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z
    .locals 1

    .line 1315
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public discard(I)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1325
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-object p0
.end method

.method public discard(Ljava/lang/Object;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1336
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public element(D)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1385
    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, p1, p2}, Ljava/lang/Double;-><init>(D)V

    .line 1386
    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    .line 1387
    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(I)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1397
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ID)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1469
    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, p2, p3}, Ljava/lang/Double;-><init>(D)V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(II)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1483
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(IJ)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1497
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/lang/Object;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1557
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1574
    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->testValidity(Ljava/lang/Object;)V

    if-ltz p1, :cond_2

    .line 1578
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1579
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-direct {p0, p2, p3}, Lnet/sf/json/JSONArray;->processValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1581
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 1582
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONNull;)Lnet/sf/json/JSONArray;

    goto :goto_0

    .line 1584
    :cond_1
    invoke-virtual {p0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    :goto_1
    return-object p0

    .line 1576
    :cond_2
    new-instance p2, Lnet/sf/json/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JSONArray["

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public element(ILjava/lang/String;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1603
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->element(ILjava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    if-ltz p1, :cond_4

    .line 1623
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    if-nez p2, :cond_0

    .line 1625
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    const-string p3, ""

    invoke-interface {p2, p1, p3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1626
    :cond_0
    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1628
    :try_start_0
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p2, p3}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p3

    invoke-interface {v0, p1, p3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1630
    :catch_0
    iget-object p3, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1633
    :cond_1
    iget-object p3, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p2}, Lnet/sf/json/util/JSONUtils;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1636
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eq p1, v0, :cond_3

    .line 1637
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONNull;)Lnet/sf/json/JSONArray;

    goto :goto_0

    .line 1639
    :cond_3
    invoke-virtual {p0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    :goto_1
    return-object p0

    .line 1621
    :cond_4
    new-instance p2, Lnet/sf/json/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JSONArray["

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public element(ILjava/util/Collection;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1425
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->element(ILjava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1439
    instance-of v0, p2, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_3

    if-ltz p1, :cond_2

    .line 1443
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1444
    iget-object p3, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p3, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1446
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 1447
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONNull;)Lnet/sf/json/JSONArray;

    goto :goto_0

    .line 1449
    :cond_1
    invoke-virtual {p0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    :goto_1
    return-object p0

    .line 1441
    :cond_2
    new-instance p2, Lnet/sf/json/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JSONArray["

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1453
    :cond_3
    invoke-static {p2, p3}, Lnet/sf/json/JSONArray;->_fromCollection(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->element(ILjava/util/Collection;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/util/Map;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1511
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->element(ILjava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(ILjava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1525
    instance-of v0, p2, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_3

    if-ltz p1, :cond_2

    .line 1529
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1530
    iget-object p3, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p3, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1532
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 1533
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONNull;)Lnet/sf/json/JSONArray;

    goto :goto_0

    .line 1535
    :cond_1
    invoke-virtual {p0, p2, p3}, Lnet/sf/json/JSONArray;->element(Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    :goto_1
    return-object p0

    .line 1527
    :cond_2
    new-instance p2, Lnet/sf/json/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JSONArray["

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1539
    :cond_3
    invoke-static {p2, p3}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->element(ILjava/util/Map;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(IZ)Lnet/sf/json/JSONArray;
    .locals 0

    if-eqz p2, :cond_0

    .line 1411
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(J)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1673
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    invoke-static {v0}, Lnet/sf/json/util/JSONUtils;->transformNumber(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1712
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 0

    .line 1724
    invoke-direct {p0, p1, p2}, Lnet/sf/json/JSONArray;->addValue(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1736
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    if-nez p1, :cond_0

    .line 1749
    iget-object p1, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    const-string p2, ""

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1750
    :cond_0
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->hasQuotes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1751
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1752
    :cond_1
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1753
    iget-object p1, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1754
    :cond_2
    invoke-static {p1, p2}, Lnet/sf/json/util/JSONUtils;->isJsonKeyword(Ljava/lang/String;Lnet/sf/json/JsonConfig;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1755
    invoke-virtual {p2}, Lnet/sf/json/JsonConfig;->isJavascriptCompliant()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "undefined"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1756
    iget-object p1, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1758
    :cond_3
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1760
    :cond_4
    invoke-static {p1}, Lnet/sf/json/util/JSONUtils;->mayBeJSON(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1762
    :try_start_0
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p1, p2}, Lnet/sf/json/JSONSerializer;->toJSON(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSON;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lnet/sf/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1764
    :catch_0
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1767
    :cond_5
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-object p0
.end method

.method public element(Ljava/util/Collection;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1358
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1369
    instance-of v0, p1, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_0

    .line 1370
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 1373
    :cond_0
    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->_fromCollection(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->element(Ljava/util/Collection;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/util/Map;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1684
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->element(Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Ljava/util/Map;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1695
    instance-of v0, p1, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    .line 1696
    iget-object p2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 1699
    :cond_0
    invoke-static {p1, p2}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->element(Lnet/sf/json/JSONObject;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public element(Lnet/sf/json/JSONNull;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1651
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public element(Lnet/sf/json/JSONObject;)Lnet/sf/json/JSONArray;
    .locals 1

    .line 1662
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public element(Z)Lnet/sf/json/JSONArray;
    .locals 0

    if-eqz p1, :cond_0

    .line 1347
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->element(Ljava/lang/Object;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 10

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 1780
    :cond_1
    instance-of v2, p1, Lnet/sf/json/JSONArray;

    if-nez v2, :cond_2

    return v1

    .line 1784
    :cond_2
    check-cast p1, Lnet/sf/json/JSONArray;

    .line 1786
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v3

    if-eq v2, v3, :cond_3

    return v1

    .line 1790
    :cond_3
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_12

    .line 1792
    invoke-virtual {p0, v3}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 1793
    invoke-virtual {p1, v3}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 1796
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v6

    invoke-virtual {v6, v4}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1798
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v4

    invoke-virtual {v4, v5}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_1

    :cond_4
    return v1

    .line 1805
    :cond_5
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v6

    invoke-virtual {v6, v5}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    return v1

    .line 1811
    :cond_6
    instance-of v6, v4, Lnet/sf/json/JSONArray;

    if-eqz v6, :cond_7

    instance-of v7, v5, Lnet/sf/json/JSONArray;

    if-eqz v7, :cond_7

    .line 1812
    check-cast v4, Lnet/sf/json/JSONArray;

    .line 1813
    check-cast v5, Lnet/sf/json/JSONArray;

    .line 1814
    invoke-virtual {v5, v4}, Lnet/sf/json/JSONArray;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1818
    :cond_7
    instance-of v7, v4, Ljava/lang/String;

    if-eqz v7, :cond_8

    instance-of v8, v5, Lnet/sf/json/JSONFunction;

    if-eqz v8, :cond_8

    .line 1819
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1822
    :cond_8
    instance-of v8, v4, Lnet/sf/json/JSONFunction;

    if-eqz v8, :cond_9

    instance-of v9, v5, Ljava/lang/String;

    if-eqz v9, :cond_9

    .line 1823
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1826
    :cond_9
    instance-of v9, v4, Lnet/sf/json/JSONObject;

    if-eqz v9, :cond_a

    instance-of v9, v5, Lnet/sf/json/JSONObject;

    if-eqz v9, :cond_a

    .line 1827
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    :cond_a
    if-eqz v6, :cond_b

    .line 1830
    instance-of v6, v5, Lnet/sf/json/JSONArray;

    if-eqz v6, :cond_b

    .line 1831
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    :cond_b
    if-eqz v8, :cond_c

    .line 1834
    instance-of v6, v5, Lnet/sf/json/JSONFunction;

    if-eqz v6, :cond_c

    .line 1835
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    :cond_c
    if-eqz v7, :cond_d

    .line 1840
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1843
    :cond_d
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_e

    .line 1844
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1848
    :cond_e
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v6

    .line 1850
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v7

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Lnet/sf/ezmorph/MorpherRegistry;->getMorpherFor(Ljava/lang/Class;)Lnet/sf/ezmorph/Morpher;

    move-result-object v7

    if-eqz v6, :cond_f

    .line 1852
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v8

    if-eq v6, v8, :cond_f

    .line 1853
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    :cond_f
    if-eqz v7, :cond_10

    .line 1857
    invoke-static {}, Lnet/sf/ezmorph/object/IdentityObjectMorpher;->getInstance()Lnet/sf/ezmorph/object/IdentityObjectMorpher;

    move-result-object v6

    if-eq v7, v6, :cond_10

    .line 1858
    invoke-static {}, Lnet/sf/json/util/JSONUtils;->getMorpherRegistry()Lnet/sf/ezmorph/MorpherRegistry;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7, v4}, Lnet/sf/ezmorph/MorpherRegistry;->morph(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    .line 1864
    :cond_10
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    return v1

    :cond_11
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_12
    return v0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 1

    .line 1886
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(I)Z
    .locals 4

    .line 1899
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1901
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

    .line 1904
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

    .line 1909
    :cond_3
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] is not a Boolean."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDouble(I)D
    .locals 4

    .line 1921
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "] is not a number."

    const-string v2, "JSONArray["

    if-eqz v0, :cond_1

    .line 1924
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

    .line 1927
    :catch_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1930
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInt(I)I
    .locals 3

    .line 1943
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1945
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getDouble(I)D

    move-result-wide v0

    double-to-int p1, v0

    :goto_0
    return p1

    .line 1947
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] is not a number."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getJSONArray(I)Lnet/sf/json/JSONArray;
    .locals 3

    .line 1959
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1960
    instance-of v1, v0, Lnet/sf/json/JSONArray;

    if-eqz v1, :cond_0

    .line 1961
    check-cast v0, Lnet/sf/json/JSONArray;

    return-object v0

    .line 1963
    :cond_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] is not a JSONArray."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getJSONObject(I)Lnet/sf/json/JSONObject;
    .locals 3

    .line 1975
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1976
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object v1

    invoke-virtual {v1, v0}, Lnet/sf/json/JSONNull;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1978
    new-instance p1, Lnet/sf/json/JSONObject;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p1

    .line 1979
    :cond_0
    instance-of v1, v0, Lnet/sf/json/JSONObject;

    if-eqz v1, :cond_1

    .line 1980
    check-cast v0, Lnet/sf/json/JSONObject;

    return-object v0

    .line 1982
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] is not a JSONObject."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLong(I)J
    .locals 3

    .line 1994
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1996
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getDouble(I)D

    move-result-wide v0

    double-to-long v0, v0

    :goto_0
    return-wide v0

    .line 1998
    :cond_1
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] is not a number."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 3

    .line 2009
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2011
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2013
    :cond_0
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONArray["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] not found."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 3

    .line 2019
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v1, 0x1d

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2020
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2021
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 1

    .line 2027
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public isArray()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 2035
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isExpandElements()Z
    .locals 1

    .line 2039
    iget-boolean v0, p0, Lnet/sf/json/JSONArray;->expandElements:Z

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 2046
    new-instance v0, Lnet/sf/json/JSONArray$JSONArrayListIterator;

    invoke-direct {v0, p0}, Lnet/sf/json/JSONArray$JSONArrayListIterator;-><init>(Lnet/sf/json/JSONArray;)V

    return-object v0
.end method

.method public join(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 2059
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->join(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public join(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4

    .line 2072
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    .line 2073
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    if-lez v2, :cond_0

    .line 2077
    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2079
    :cond_0
    iget-object v3, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz p2, :cond_1

    .line 2080
    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2082
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 1

    .line 2086
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->lastIndexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1

    const/4 v0, 0x0

    .line 2090
    invoke-virtual {p0, v0}, Lnet/sf/json/JSONArray;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 3

    if-ltz p1, :cond_0

    .line 2094
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-gt p1, v0, :cond_0

    .line 2097
    new-instance v0, Lnet/sf/json/JSONArray$JSONArrayListIterator;

    invoke-direct {v0, p0, p1}, Lnet/sf/json/JSONArray$JSONArrayListIterator;-><init>(Lnet/sf/json/JSONArray;I)V

    return-object v0

    .line 2095
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public opt(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_1

    .line 2107
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public optBoolean(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 2119
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->optBoolean(IZ)Z

    move-result p1

    return p1
.end method

.method public optBoolean(IZ)Z
    .locals 0

    .line 2133
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getBoolean(I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method public optDouble(I)D
    .locals 2

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 2148
    invoke-virtual {p0, p1, v0, v1}, Lnet/sf/json/JSONArray;->optDouble(ID)D

    move-result-wide v0

    return-wide v0
.end method

.method public optDouble(ID)D
    .locals 0

    .line 2162
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getDouble(I)D

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    return-wide p2
.end method

.method public optInt(I)I
    .locals 1

    const/4 v0, 0x0

    .line 2177
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->optInt(II)I

    move-result p1

    return p1
.end method

.method public optInt(II)I
    .locals 0

    .line 2191
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getInt(I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method public optJSONArray(I)Lnet/sf/json/JSONArray;
    .locals 1

    .line 2205
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 2206
    instance-of v0, p1, Lnet/sf/json/JSONArray;

    if-eqz v0, :cond_0

    check-cast p1, Lnet/sf/json/JSONArray;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public optJSONObject(I)Lnet/sf/json/JSONObject;
    .locals 1

    .line 2218
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 2219
    instance-of v0, p1, Lnet/sf/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p1, Lnet/sf/json/JSONObject;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public optLong(I)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 2231
    invoke-virtual {p0, p1, v0, v1}, Lnet/sf/json/JSONArray;->optLong(IJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public optLong(IJ)J
    .locals 0

    .line 2245
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->getLong(I)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    return-wide p2
.end method

.method public optString(I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    .line 2260
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public optString(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2272
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2273
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    return-object p2
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1

    .line 2277
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 2281
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1

    .line 2285
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->removeAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public removeAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z
    .locals 1

    .line 2289
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 1

    .line 2293
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->retainAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z

    move-result p1

    return p1
.end method

.method public retainAll(Ljava/util/Collection;Lnet/sf/json/JsonConfig;)Z
    .locals 1

    .line 2297
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-static {p1, p2}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 2301
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lnet/sf/json/JSONArray;->set(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public set(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 1

    .line 2305
    invoke-virtual {p0, p1}, Lnet/sf/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 2306
    invoke-virtual {p0, p1, p2, p3}, Lnet/sf/json/JSONArray;->element(ILjava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    return-object v0
.end method

.method public setExpandElements(Z)V
    .locals 0

    .line 2311
    iput-boolean p1, p0, Lnet/sf/json/JSONArray;->expandElements:Z

    return-void
.end method

.method public size()I
    .locals 1

    .line 2320
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .locals 1

    .line 2324
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 2331
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 1

    .line 2335
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public toJSONObject(Lnet/sf/json/JSONArray;)Lnet/sf/json/JSONObject;
    .locals 4

    if-eqz p1, :cond_2

    .line 2349
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2352
    :cond_0
    new-instance v0, Lnet/sf/json/JSONObject;

    invoke-direct {v0}, Lnet/sf/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    .line 2353
    :goto_0
    invoke-virtual {p1}, Lnet/sf/json/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2354
    invoke-virtual {p1, v1}, Lnet/sf/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1}, Lnet/sf/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lnet/sf/json/JSONObject;->element(Ljava/lang/String;Ljava/lang/Object;)Lnet/sf/json/JSONObject;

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
    .locals 2

    .line 2372
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {p0, v1}, Lnet/sf/json/JSONArray;->join(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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

    if-nez p1, :cond_0

    .line 2392
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x0

    .line 2394
    invoke-virtual {p0, p1, v0}, Lnet/sf/json/JSONArray;->toString(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString(II)Ljava/lang/String;
    .locals 8

    .line 2409
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "[]"

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    .line 2414
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2417
    :cond_1
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    .line 2419
    iget-object v0, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_4

    :cond_2
    add-int v2, p2, p1

    const/16 v4, 0xa

    .line 2422
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0x20

    if-ge v5, v0, :cond_5

    if-lez v5, :cond_3

    const-string v7, ",\n"

    .line 2425
    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    const/4 v7, 0x0

    :goto_1
    if-ge v7, v2, :cond_4

    .line 2428
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 2430
    :cond_4
    iget-object v6, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, p1, v2}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 2432
    :cond_5
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 p1, 0x0

    :goto_2
    if-ge p1, p2, :cond_6

    .line 2434
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_6
    const/4 p1, 0x0

    :goto_3
    if-ge p1, p2, :cond_7

    .line 2437
    invoke-virtual {v1, v3, v6}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_7
    :goto_4
    const/16 p1, 0x5d

    .line 2440
    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2441
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/Writer;)Ljava/io/Writer;
    .locals 4

    .line 2456
    :try_start_0
    invoke-virtual {p0}, Lnet/sf/json/JSONArray;->size()I

    move-result v0

    const/16 v1, 0x5b

    .line 2458
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    if-eqz v2, :cond_0

    const/16 v2, 0x2c

    .line 2462
    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    .line 2464
    :cond_0
    iget-object v2, p0, Lnet/sf/json/JSONArray;->elements:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 2465
    instance-of v3, v2, Lnet/sf/json/JSONObject;

    if-eqz v3, :cond_1

    .line 2466
    check-cast v2, Lnet/sf/json/JSONObject;

    invoke-virtual {v2, p1}, Lnet/sf/json/JSONObject;->write(Ljava/io/Writer;)Ljava/io/Writer;

    goto :goto_1

    .line 2467
    :cond_1
    instance-of v3, v2, Lnet/sf/json/JSONArray;

    if-eqz v3, :cond_2

    .line 2468
    check-cast v2, Lnet/sf/json/JSONArray;

    invoke-virtual {v2, p1}, Lnet/sf/json/JSONArray;->write(Ljava/io/Writer;)Ljava/io/Writer;

    goto :goto_1

    .line 2470
    :cond_2
    invoke-static {v2}, Lnet/sf/json/util/JSONUtils;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/16 v0, 0x5d

    .line 2474
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2477
    new-instance v0, Lnet/sf/json/JSONException;

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
