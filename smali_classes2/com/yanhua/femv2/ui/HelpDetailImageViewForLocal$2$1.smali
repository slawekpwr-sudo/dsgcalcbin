.class Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;
.super Ljava/lang/Object;
.source "HelpDetailImageViewForLocal.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 129
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$500(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/widget/OverScroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$500(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/widget/OverScroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/OverScroller;->getCurrX()I

    move-result p1

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$200(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I

    move-result v0

    sub-int v0, p1, v0

    .line 133
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$202(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$500(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/widget/OverScroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result p1

    .line 136
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$300(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I

    move-result v1

    sub-int v1, p1, v1

    .line 137
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object v2, v2, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v2, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$302(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;->this$1:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$000(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V

    :cond_0
    return-void
.end method
