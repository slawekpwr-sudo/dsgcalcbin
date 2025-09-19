.class Lio/rong/imkit/plugin/location/AMapLocationActivity$6;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;->updateNearByView(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

.field final synthetic val$poi:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->val$poi:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPoiItemSearched(Lcom/amap/api/services/core/PoiItem;I)V
    .locals 0

    return-void
.end method

.method public onPoiSearched(Lcom/amap/api/services/poisearch/PoiResult;I)V
    .locals 7

    if-eqz p1, :cond_1

    .line 584
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 585
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 586
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p1

    .line 589
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V

    .line 590
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->val$poi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setName(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 591
    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setChecked(Z)V

    .line 592
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setLongitude(D)V

    .line 593
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setLatitude(D)V

    .line 594
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->val$poi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setPoi(Ljava/lang/String;)V

    .line 595
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 598
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 599
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/core/PoiItem;

    .line 600
    new-instance v3, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;

    iget-object v4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {v2}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/amap/api/services/core/PoiItem;->getSnippet()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    invoke-virtual {v2}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setLongitude(D)V

    .line 602
    invoke-virtual {v2}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setLatitude(D)V

    .line 603
    invoke-virtual {v2}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setPoi(Ljava/lang/String;)V

    .line 604
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 608
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    invoke-direct {v1, p1, p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Landroid/content/Context;Ljava/util/List;)V

    invoke-static {p1, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1402(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    .line 609
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2200(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 610
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2200(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 611
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2300(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_1
    return-void
.end method
