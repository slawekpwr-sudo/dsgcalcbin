.class Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;
.super Ljava/lang/Object;
.source "PullToZoomScrollViewEx.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInternalScrollChanged(IIII)V
    .locals 2

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isPullToZoomEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isParallax()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 56
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onScrollChanged --> getScrollY() = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object p3, p3, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootView:Landroid/view/View;

    check-cast p3, Landroid/widget/ScrollView;

    invoke-virtual {p3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I

    move-result p1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p2

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object p2, p2, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootView:Landroid/view/View;

    check-cast p2, Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p2

    add-int/2addr p1, p2

    int-to-float p1, p1

    .line 58
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "onScrollChanged --> f = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x0

    const/4 p3, 0x0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_0

    .line 59
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I

    move-result p2

    int-to-float p2, p2

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    const-wide v0, 0x3fe4cccccccccccdL    # 0.65

    float-to-double p1, p1

    mul-double p1, p1, v0

    double-to-int p1, p1

    .line 61
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object p2

    neg-int p1, p1

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->scrollTo(II)V

    goto :goto_0

    .line 62
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getScrollY()I

    move-result p1

    if-eqz p1, :cond_1

    .line 63
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1, p3, p3}, Landroid/widget/FrameLayout;->scrollTo(II)V

    :cond_1
    :goto_0
    return-void
.end method
