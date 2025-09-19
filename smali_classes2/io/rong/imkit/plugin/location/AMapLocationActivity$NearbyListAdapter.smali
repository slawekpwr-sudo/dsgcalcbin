.class Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;
.super Landroid/widget/BaseAdapter;
.source "AMapLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NearbyListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field nearbyInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;",
            ">;)V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 318
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    .line 322
    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->context:Landroid/content/Context;

    .line 323
    iput-object p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;",
            ">;)V"
        }
    .end annotation

    .line 376
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 377
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 372
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 358
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 359
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 329
    iget-object p3, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->nearbyInfoList:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;

    if-nez p2, :cond_0

    .line 331
    new-instance p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;-><init>(Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;)V

    .line 332
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->context:Landroid/content/Context;

    sget v1, Lio/rong/imkit/R$layout;->rc_map_nearby_info_item:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 333
    sget v1, Lio/rong/imkit/R$id;->rc_nearby_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyName:Landroid/widget/TextView;

    .line 334
    sget v1, Lio/rong/imkit/R$id;->rc_nearby_address:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyAddress:Landroid/widget/TextView;

    .line 335
    sget v1, Lio/rong/imkit/R$id;->rc_nearby_checked:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->ivNearbyChecked:Landroid/widget/ImageView;

    .line 336
    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 338
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;

    move-object v4, v0

    move-object v0, p2

    move-object p2, v4

    :goto_0
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 341
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyAddress:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 342
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyName:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 344
    :cond_1
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyAddress:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 345
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyName:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->tvNearbyAddress:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 348
    :goto_1
    invoke-virtual {p3}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getChecked()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 349
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->ivNearbyChecked:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 351
    :cond_2
    iget-object p1, p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter$NearbyViewHolder;->ivNearbyChecked:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_2
    return-object v0
.end method
