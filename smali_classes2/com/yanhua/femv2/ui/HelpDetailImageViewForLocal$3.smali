.class Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;
.super Ljava/lang/Object;
.source "HelpDetailImageViewForLocal.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scaleAnimation(FFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

.field final synthetic val$x:F

.field final synthetic val$y:F


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    iput p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->val$x:F

    iput p3, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->val$y:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 375
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$800(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)F

    move-result v0

    div-float/2addr p1, v0

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$900(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/graphics/Matrix;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->val$x:F

    iget v2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->val$y:F

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 377
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$900(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 378
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$1000(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V

    return-void
.end method
