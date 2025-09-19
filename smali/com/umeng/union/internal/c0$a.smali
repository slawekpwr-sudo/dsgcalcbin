.class public Lcom/umeng/union/internal/c0$a;
.super Ljava/lang/Object;
.source "UMAdBannerFloatingWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/c0;->a(Lcom/umeng/union/internal/e0;)Lcom/umeng/union/internal/b1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/e0;

.field public final synthetic b:Lcom/umeng/union/internal/c0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/c0;Lcom/umeng/union/internal/e0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/c0$a;->b:Lcom/umeng/union/internal/c0;

    iput-object p2, p0, Lcom/umeng/union/internal/c0$a;->a:Lcom/umeng/union/internal/e0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/c0$a;->a:Lcom/umeng/union/internal/e0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->b()Landroid/view/View$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method
