.class Lio/rong/imkit/plugin/location/SearchLocationActivity$7;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchNextPageByKeyword(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPoiItemSearched(Lcom/amap/api/services/core/PoiItem;I)V
    .locals 0

    return-void
.end method

.method public onPoiSearched(Lcom/amap/api/services/poisearch/PoiResult;I)V
    .locals 6

    if-eqz p1, :cond_1

    .line 196
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 197
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p1

    .line 199
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 200
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 201
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/core/PoiItem;

    .line 202
    new-instance v2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;

    iget-object v3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {v1}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/amap/api/services/core/PoiItem;->getSnippet()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-virtual {v1}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setLongitude(D)V

    .line 204
    invoke-virtual {v1}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setLatitude(D)V

    .line 205
    invoke-virtual {v1}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setPoi(Ljava/lang/String;)V

    .line 206
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 208
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$300(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->addItems(Ljava/util/List;)V

    .line 209
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$7;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$300(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method
