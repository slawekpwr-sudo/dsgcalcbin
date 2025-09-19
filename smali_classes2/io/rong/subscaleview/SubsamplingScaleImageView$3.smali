.class Lio/rong/subscaleview/SubsamplingScaleImageView$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SubsamplingScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;


# direct methods
.method constructor <init>(Lio/rong/subscaleview/SubsamplingScaleImageView;)V
    .locals 0

    .line 664
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$3;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 667
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$3;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->performClick()Z

    const/4 p1, 0x1

    return p1
.end method
