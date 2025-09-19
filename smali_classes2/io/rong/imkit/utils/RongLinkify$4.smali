.class final Lio/rong/imkit/utils/RongLinkify$4;
.super Ljava/lang/Object;
.source "RongLinkify.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/utils/RongLinkify;->pruneOverlaps(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/rong/imkit/utils/RongLinkify$LinkSpec;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 532
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Lio/rong/imkit/utils/RongLinkify$LinkSpec;Lio/rong/imkit/utils/RongLinkify$LinkSpec;)I
    .locals 4

    .line 534
    iget v0, p1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    iget v1, p2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    const/4 v2, -0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 538
    :cond_0
    iget v0, p1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    iget v1, p2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->start:I

    const/4 v3, 0x1

    if-le v0, v1, :cond_1

    return v3

    .line 542
    :cond_1
    iget v0, p1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget v1, p2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    if-ge v0, v1, :cond_2

    return v3

    .line 546
    :cond_2
    iget p1, p1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    iget p2, p2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;->end:I

    if-le p1, p2, :cond_3

    return v2

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 532
    check-cast p1, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    check-cast p2, Lio/rong/imkit/utils/RongLinkify$LinkSpec;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/utils/RongLinkify$4;->compare(Lio/rong/imkit/utils/RongLinkify$LinkSpec;Lio/rong/imkit/utils/RongLinkify$LinkSpec;)I

    move-result p1

    return p1
.end method
