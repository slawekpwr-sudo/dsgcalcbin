.class final Lnet/sf/json/util/CycleDetectionStrategy$LenientCycleDetectionStrategy;
.super Lnet/sf/json/util/CycleDetectionStrategy;
.source "CycleDetectionStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sf/json/util/CycleDetectionStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LenientCycleDetectionStrategy"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Lnet/sf/json/util/CycleDetectionStrategy;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/sf/json/util/CycleDetectionStrategy$1;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lnet/sf/json/util/CycleDetectionStrategy$LenientCycleDetectionStrategy;-><init>()V

    return-void
.end method


# virtual methods
.method public handleRepeatedReferenceAsArray(Ljava/lang/Object;)Lnet/sf/json/JSONArray;
    .locals 0

    .line 67
    new-instance p1, Lnet/sf/json/JSONArray;

    invoke-direct {p1}, Lnet/sf/json/JSONArray;-><init>()V

    return-object p1
.end method

.method public handleRepeatedReferenceAsObject(Ljava/lang/Object;)Lnet/sf/json/JSONObject;
    .locals 1

    .line 71
    new-instance p1, Lnet/sf/json/JSONObject;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lnet/sf/json/JSONObject;-><init>(Z)V

    return-object p1
.end method
