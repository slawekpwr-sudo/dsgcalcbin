.class Lio/rong/subscaleview/SubsamplingScaleImageView$1;
.super Ljava/lang/Object;
.source "SubsamplingScaleImageView.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/subscaleview/SubsamplingScaleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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

    .line 332
    iput-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 334
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$000(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 335
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$102(Lio/rong/subscaleview/SubsamplingScaleImageView;I)I

    .line 336
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-static {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$000(Lio/rong/subscaleview/SubsamplingScaleImageView;)Landroid/view/View$OnLongClickListener;

    move-result-object v1

    invoke-static {p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$201(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V

    .line 337
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    invoke-virtual {p1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->performLongClick()Z

    .line 338
    iget-object p1, p0, Lio/rong/subscaleview/SubsamplingScaleImageView$1;->this$0:Lio/rong/subscaleview/SubsamplingScaleImageView;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lio/rong/subscaleview/SubsamplingScaleImageView;->access$301(Lio/rong/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return v0
.end method
