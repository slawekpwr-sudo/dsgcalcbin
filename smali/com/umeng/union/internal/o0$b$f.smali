.class public Lcom/umeng/union/internal/o0$b$f;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout;

.field public final synthetic c:I

.field public final synthetic d:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$f;->d:Lcom/umeng/union/internal/o0$b;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b$f;->a:Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b$f;->b:Lcom/umeng/union/widget/UMNativeLayout;

    iput p4, p0, Lcom/umeng/union/internal/o0$b$f;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$f;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$f;->a:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$f;->b:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$f;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    .line 4
    iget v1, p0, Lcom/umeng/union/internal/o0$b$f;->c:I

    sub-int/2addr v1, v0

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {v0}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 5
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$f;->b:Lcom/umeng/union/widget/UMNativeLayout;

    sget v1, Lcom/umeng/union/R$id;->umeng_splash_action_layout:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 6
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x43080000    # 136.0f

    .line 7
    invoke-static {v2}, Lcom/umeng/union/internal/x0;->a(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 8
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
