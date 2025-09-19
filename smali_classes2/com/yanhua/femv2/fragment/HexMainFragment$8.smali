.class Lcom/yanhua/femv2/fragment/HexMainFragment$8;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->startAnim(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 1249
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$8;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1253
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$8;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$1300(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/ui/HexMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/HexMenuView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1254
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$8;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$1300(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/ui/HexMenuView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/HexMenuView;->requestLayout()V

    return-void
.end method
