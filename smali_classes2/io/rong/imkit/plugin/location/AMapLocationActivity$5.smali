.class Lio/rong/imkit/plugin/location/AMapLocationActivity$5;
.super Ljava/lang/Object;
.source "AMapLocationActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 478
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 481
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-static {p1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1602(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    .line 482
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 488
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p1

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1700(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result v0

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1900(Lio/rong/imkit/plugin/location/AMapLocationActivity;)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    .line 489
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1700(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p2

    sub-float/2addr p1, p2

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1800(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p2

    sub-float/2addr p1, p2

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_1

    .line 490
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p2

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1802(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    .line 491
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    sget-object p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_DOWN:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2000(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;)Z

    move-result p1

    return p1

    .line 493
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result p2

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1802(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    .line 494
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    sget-object p2, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_UP:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2000(Lio/rong/imkit/plugin/location/AMapLocationActivity;Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;)Z

    move-result p1

    return p1

    .line 500
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1602(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    .line 501
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2100(Lio/rong/imkit/plugin/location/AMapLocationActivity;)I

    move-result p1

    if-ne p1, v0, :cond_3

    .line 502
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$2102(Lio/rong/imkit/plugin/location/AMapLocationActivity;I)I

    return v0

    .line 505
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1802(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    goto :goto_0

    .line 484
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result v0

    invoke-static {p1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1702(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    .line 485
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1600(Lio/rong/imkit/plugin/location/AMapLocationActivity;)F

    move-result v0

    invoke-static {p1, v0}, Lio/rong/imkit/plugin/location/AMapLocationActivity;->access$1802(Lio/rong/imkit/plugin/location/AMapLocationActivity;F)F

    :cond_5
    :goto_0
    return p2
.end method
