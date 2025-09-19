.class public final Lcom/umeng/union/internal/b0$a;
.super Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
.source "UMAdBannerDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0;->b(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/e0;

.field public final synthetic b:Lcom/umeng/union/internal/d0;

.field public final synthetic c:Lcom/umeng/union/internal/u;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/e0;Lcom/umeng/union/internal/d0;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$a;->a:Lcom/umeng/union/internal/e0;

    iput-object p2, p0, Lcom/umeng/union/internal/b0$a;->b:Lcom/umeng/union/internal/d0;

    iput-object p3, p0, Lcom/umeng/union/internal/b0$a;->c:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/b0$a;->a:Lcom/umeng/union/internal/e0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/umeng/union/internal/b0$a$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/b0$a$a;-><init>(Lcom/umeng/union/internal/b0$a;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDetached()V
    .locals 0

    return-void
.end method
