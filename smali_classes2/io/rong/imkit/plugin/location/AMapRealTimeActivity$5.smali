.class Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;
.super Ljava/lang/Object;
.source "AMapRealTimeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->removeParticipantTitleIcon(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

.field final synthetic val$userTarget:Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;->val$userTarget:Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 305
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->access$400(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;->val$userTarget:Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    iget-object v1, v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
