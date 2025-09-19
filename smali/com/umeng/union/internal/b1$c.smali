.class public Lcom/umeng/union/internal/b1$c;
.super Landroid/animation/AnimatorListenerAdapter;
.source "UMAdSwipeDismissTouchListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b1;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup$LayoutParams;

.field public final synthetic b:I

.field public final synthetic c:Lcom/umeng/union/internal/b1;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/b1;Landroid/view/ViewGroup$LayoutParams;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    iput-object p2, p0, Lcom/umeng/union/internal/b1$c;->a:Landroid/view/ViewGroup$LayoutParams;

    iput p3, p0, Lcom/umeng/union/internal/b1$c;->b:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    invoke-static {p1}, Lcom/umeng/union/internal/b1;->c(Lcom/umeng/union/internal/b1;)Landroid/view/View$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    invoke-static {v0}, Lcom/umeng/union/internal/b1;->b(Lcom/umeng/union/internal/b1;)Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 3
    iget-object p1, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    invoke-static {p1}, Lcom/umeng/union/internal/b1;->b(Lcom/umeng/union/internal/b1;)Landroid/view/View;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 4
    iget-object p1, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    invoke-static {p1}, Lcom/umeng/union/internal/b1;->b(Lcom/umeng/union/internal/b1;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 5
    iget-object p1, p0, Lcom/umeng/union/internal/b1$c;->a:Landroid/view/ViewGroup$LayoutParams;

    iget v0, p0, Lcom/umeng/union/internal/b1$c;->b:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 6
    iget-object p1, p0, Lcom/umeng/union/internal/b1$c;->c:Lcom/umeng/union/internal/b1;

    invoke-static {p1}, Lcom/umeng/union/internal/b1;->b(Lcom/umeng/union/internal/b1;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/b1$c;->a:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
