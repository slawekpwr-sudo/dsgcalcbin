.class final Lio/rong/imlib/navigation/NavigationCacheHelper$1;
.super Ljava/lang/Object;
.source "NavigationCacheHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/navigation/NavigationCacheHelper;->sortComplexConnectionEntry([Lio/rong/imlib/NativeObject$ConnectionEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/rong/imlib/NativeObject$ConnectionEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/rong/imlib/NativeObject$ConnectionEntry;Lio/rong/imlib/NativeObject$ConnectionEntry;)I
    .locals 1

    .line 210
    invoke-virtual {p1}, Lio/rong/imlib/NativeObject$ConnectionEntry;->getError()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Lio/rong/imlib/NativeObject$ConnectionEntry;->getError()I

    move-result v0

    if-nez v0, :cond_0

    .line 211
    invoke-virtual {p1}, Lio/rong/imlib/NativeObject$ConnectionEntry;->getDuration()I

    move-result p1

    invoke-virtual {p2}, Lio/rong/imlib/NativeObject$ConnectionEntry;->getDuration()I

    move-result p2

    sub-int/2addr p1, p2

    return p1

    .line 213
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/NativeObject$ConnectionEntry;->getError()I

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 205
    check-cast p1, Lio/rong/imlib/NativeObject$ConnectionEntry;

    check-cast p2, Lio/rong/imlib/NativeObject$ConnectionEntry;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/navigation/NavigationCacheHelper$1;->compare(Lio/rong/imlib/NativeObject$ConnectionEntry;Lio/rong/imlib/NativeObject$ConnectionEntry;)I

    move-result p1

    return p1
.end method
