.class Lio/rong/imkit/plugin/location/SearchLocationActivity$3;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;->initView()V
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

    .line 96
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 99
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$300(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;

    .line 100
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 101
    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->getLongitude()D

    move-result-wide p3

    const-string p5, "longitude"

    invoke-virtual {p2, p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 102
    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->getLatitude()D

    move-result-wide p3

    const-string p5, "latitude"

    invoke-virtual {p2, p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 103
    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity$SearchLocationInfo;->getPoi()Ljava/lang/String;

    move-result-object p1

    const-string p3, "poi"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 104
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    const/4 p3, -0x1

    invoke-virtual {p1, p3, p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->setResult(ILandroid/content/Intent;)V

    .line 105
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->finish()V

    return-void
.end method
