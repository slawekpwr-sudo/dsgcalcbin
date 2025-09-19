.class Lio/rong/imkit/plugin/location/AMapLocationActivity$10;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;->resetViewHeight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

.field final synthetic val$params:Landroid/widget/FrameLayout$LayoutParams;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0

    .line 773
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    iput-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;->val$params:Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 776
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2500(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$10;->val$params:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
