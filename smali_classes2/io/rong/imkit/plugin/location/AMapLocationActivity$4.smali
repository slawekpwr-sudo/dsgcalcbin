.class Lio/rong/imkit/plugin/location/AMapLocationActivity$4;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;->initNearbyView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;)V
    .locals 0

    .line 460
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 463
    :goto_0
    iget-object p4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    move-result-object p4

    invoke-virtual {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->getCount()I

    move-result p4

    if-ge p2, p4, :cond_1

    .line 464
    iget-object p4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    move-result-object p4

    invoke-virtual {p4, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;

    if-ne p2, p3, :cond_0

    const/4 p5, 0x1

    .line 466
    invoke-virtual {p4, p5}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setChecked(Z)V

    .line 467
    iget-object p5, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getLongitude()D

    move-result-wide v0

    invoke-static {p5, v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$602(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D

    .line 468
    iget-object p5, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getLatitude()D

    move-result-wide v0

    invoke-static {p5, v0, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$402(Lio/rong/imkit/plugin/location/AMapLocationActivity;D)D

    .line 469
    iget-object p5, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->getPoi()Ljava/lang/String;

    move-result-object p4

    invoke-static {p5, p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$802(Lio/rong/imkit/plugin/location/AMapLocationActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 470
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D

    move-result-wide v1

    iget-object p4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)D

    move-result-wide v3

    iget-object p4, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$800(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1500(Lio/rong/imkit/plugin/location/AMapLocationActivity;DDLjava/lang/String;)V

    goto :goto_1

    .line 472
    :cond_0
    invoke-virtual {p4, p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$MapNearbyInfo;->setChecked(Z)V

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 475
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1400(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$NearbyListAdapter;->notifyDataSetChanged()V

    return-void
.end method
