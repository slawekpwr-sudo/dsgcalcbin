.class Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;
.super Ljava/lang/Object;
.source "SegmentControlView.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalViewPagerListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;


# direct methods
.method private constructor <init>(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;)V
    .locals 0

    .line 589
    iput-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$1;)V
    .locals 0

    .line 589
    invoke-direct {p0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;-><init>(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 593
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-static {p3}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->access$100(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 594
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-static {p3, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->access$202(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;I)I

    .line 595
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-static {p3, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->access$302(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;I)I

    .line 596
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-static {p1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->access$402(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;F)F

    .line 597
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-virtual {p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    :cond_0
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 607
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-static {v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->access$100(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 609
    :cond_0
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;->this$0:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    invoke-virtual {v0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setSelectedIndex(I)V

    :goto_0
    return-void
.end method
