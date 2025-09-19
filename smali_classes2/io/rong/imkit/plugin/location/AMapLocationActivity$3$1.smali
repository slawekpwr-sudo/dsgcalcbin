.class Lio/rong/imkit/plugin/location/AMapLocationActivity$3$1;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Lcom/amap/api/maps2d/AMap$CancelableCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/plugin/location/AMapLocationActivity$3;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapLocationActivity$3;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$3$1;->this$1:Lio/rong/imkit/plugin/location/AMapLocationActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onFinish()V
    .locals 2

    .line 302
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$3$1;->this$1:Lio/rong/imkit/plugin/location/AMapLocationActivity$3;

    iget-object v0, v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1300(Lio/rong/imkit/plugin/location/AMapLocationActivity;)Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$3$1;->this$1:Lio/rong/imkit/plugin/location/AMapLocationActivity$3;

    iget-object v1, v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$3;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps2d/AMap$OnCameraChangeListener;)V

    return-void
.end method
