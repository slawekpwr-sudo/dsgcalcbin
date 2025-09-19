.class final Lnet/sf/json/util/PropertyExclusionClassMatcher$DefaultPropertyExclusionClassMatcher;
.super Lnet/sf/json/util/PropertyExclusionClassMatcher;
.source "PropertyExclusionClassMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sf/json/util/PropertyExclusionClassMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DefaultPropertyExclusionClassMatcher"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Lnet/sf/json/util/PropertyExclusionClassMatcher;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/sf/json/util/PropertyExclusionClassMatcher$1;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lnet/sf/json/util/PropertyExclusionClassMatcher$DefaultPropertyExclusionClassMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public getMatch(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 44
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
