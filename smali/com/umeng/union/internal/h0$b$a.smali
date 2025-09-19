.class public Lcom/umeng/union/internal/h0$b$a;
.super Ljava/lang/Object;
.source "UMAdInterstitial.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0$b;->onAttached()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/umeng/union/internal/h0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0$b;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$b$a;->b:Lcom/umeng/union/internal/h0$b;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$b$a;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/h0$b$a;->b:Lcom/umeng/union/internal/h0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/h0$b;->a:Lcom/umeng/union/internal/p;

    new-instance v2, Lcom/umeng/union/internal/h0$b$a$a;

    invoke-direct {v2, p0}, Lcom/umeng/union/internal/h0$b$a$a;-><init>(Lcom/umeng/union/internal/h0$b$a;)V

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 18
    iget-object v0, p0, Lcom/umeng/union/internal/h0$b$a;->a:Landroid/view/View;

    const/16 v1, 0x14

    invoke-static {v0, v1, v1}, Lcom/umeng/union/internal/u0;->a(Landroid/view/View;II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 20
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/h0$b$a;->b:Lcom/umeng/union/internal/h0$b;

    iget-object v2, v2, Lcom/umeng/union/internal/h0$b;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v1, v2, v0}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
