.class Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;
.super Landroid/widget/BaseAdapter;
.source "SearchLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private keyword:Ljava/lang/String;

.field private searchList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/content/Context;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 249
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    .line 254
    iput-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->context:Landroid/content/Context;

    .line 255
    iput-object p3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    .line 256
    iput-object p4, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->keyword:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;",
            ">;)V"
        }
    .end annotation

    .line 287
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 288
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 299
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$000(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 302
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 279
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 280
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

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

    .line 262
    iget-object p3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->searchList:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;

    if-nez p2, :cond_0

    .line 264
    new-instance p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;-><init>(Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;)V

    .line 265
    iget-object p3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->context:Landroid/content/Context;

    sget v0, Lio/rong/imkit/R$layout;->rc_location_search_item:I

    const/4 v1, 0x0

    invoke-static {p3, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 266
    sget v0, Lio/rong/imkit/R$id;->rc_search_name:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;->tvName:Landroid/widget/TextView;

    .line 267
    sget v0, Lio/rong/imkit/R$id;->rc_search_address:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;->tvAddress:Landroid/widget/TextView;

    .line 268
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 270
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;

    move-object v4, p3

    move-object p3, p2

    move-object p2, v4

    .line 272
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    iget-object v1, p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;->tvName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->keyword:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$700(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    iget-object p2, p2, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter$SearchViewHolder;->tvAddress:Landroid/widget/TextView;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->getAddress()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->keyword:Ljava/lang/String;

    invoke-static {v0, p2, p1, v1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$800(Lio/rong/imkit/plugin/location/SearchLocationActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    return-object p3
.end method
