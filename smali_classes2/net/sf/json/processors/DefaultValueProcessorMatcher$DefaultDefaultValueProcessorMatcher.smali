.class final Lnet/sf/json/processors/DefaultValueProcessorMatcher$DefaultDefaultValueProcessorMatcher;
.super Lnet/sf/json/processors/DefaultValueProcessorMatcher;
.source "DefaultValueProcessorMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sf/json/processors/DefaultValueProcessorMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DefaultDefaultValueProcessorMatcher"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Lnet/sf/json/processors/DefaultValueProcessorMatcher;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/sf/json/processors/DefaultValueProcessorMatcher$1;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lnet/sf/json/processors/DefaultValueProcessorMatcher$DefaultDefaultValueProcessorMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public getMatch(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 45
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
