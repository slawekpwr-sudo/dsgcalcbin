.class public Lcom/umeng/union/internal/h0$b;
.super Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
.source "UMAdInterstitial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Lcom/umeng/union/internal/u;

.field public final synthetic c:Lcom/umeng/union/internal/h0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$b;->c:Lcom/umeng/union/internal/h0;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$b;->a:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/h0$b;->b:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/h0$b;->c:Lcom/umeng/union/internal/h0;

    invoke-static {v0}, Lcom/umeng/union/internal/h0;->b(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/internal/i0;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/umeng/union/internal/i0;->b()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    new-instance v1, Lcom/umeng/union/internal/h0$b$a;

    invoke-direct {v1, p0, v0}, Lcom/umeng/union/internal/h0$b$a;-><init>(Lcom/umeng/union/internal/h0$b;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/h0$b;->c:Lcom/umeng/union/internal/h0;

    invoke-static {v0}, Lcom/umeng/union/internal/h0;->b(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/internal/i0;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/i0;->a(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public onDetached()V
    .locals 0

    return-void
.end method
