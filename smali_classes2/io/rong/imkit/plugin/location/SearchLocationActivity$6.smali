.class Lio/rong/imkit/plugin/location/SearchLocationActivity$6;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;->searchLocationByKeyword(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

.field final synthetic val$keyword:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    iput-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->val$keyword:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPoiItemSearched(Lcom/amap/api/services/core/PoiItem;I)V
    .locals 0

    return-void
.end method

.method public onPoiSearched(Lcom/amap/api/services/poisearch/PoiResult;I)V
    .locals 8

    const/16 p2, 0x8

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 149
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 150
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p1

    .line 152
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 153
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 154
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/PoiItem;

    .line 155
    new-instance v4, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;

    iget-object v5, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {v3}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/amap/api/services/core/PoiItem;->getSnippet()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v5, v6, v7}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    invoke-virtual {v3}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setLongitude(D)V

    .line 157
    invoke-virtual {v3}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setLatitude(D)V

    .line 158
    invoke-virtual {v3}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->setPoi(Ljava/lang/String;)V

    .line 159
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 161
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$600(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 163
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    new-instance p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->val$keyword:Ljava/lang/String;

    invoke-direct {p2, p1, p1, v1, v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/content/Context;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$302(Lio/rong/imkit/plugin/location/SearchLocationActivity;Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    .line 164
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$300(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_2

    .line 166
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$000(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 167
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$600(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 169
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$600(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 170
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$600(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_ext_search_no_result:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$6;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setVisibility(I)V

    :goto_2
    return-void
.end method
