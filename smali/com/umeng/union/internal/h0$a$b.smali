.class public Lcom/umeng/union/internal/h0$a$b;
.super Ljava/lang/Object;
.source "UMAdInterstitial.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0$a;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lcom/umeng/union/internal/u;

.field public final synthetic c:Lcom/umeng/union/internal/h0$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0$a;Landroid/app/Activity;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$a$b;->c:Lcom/umeng/union/internal/h0$a;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$a$b;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/umeng/union/internal/h0$a$b;->b:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/h0$a$b;->c:Lcom/umeng/union/internal/h0$a;

    iget-object v1, v0, Lcom/umeng/union/internal/h0$a;->d:Lcom/umeng/union/internal/h0;

    iget-object v2, p0, Lcom/umeng/union/internal/h0$a$b;->a:Landroid/app/Activity;

    iget-object v3, v0, Lcom/umeng/union/internal/h0$a;->b:Lcom/umeng/union/internal/p;

    iget-object v0, v0, Lcom/umeng/union/internal/h0$a;->c:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/umeng/union/internal/h0$a$b;->b:Lcom/umeng/union/internal/u;

    invoke-static {v1, v2, v3, v0, v4}, Lcom/umeng/union/internal/h0;->a(Lcom/umeng/union/internal/h0;Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "show interstitial dialog failed:"

    aput-object v3, v1, v2

    .line 3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Interstitial"

    invoke-static {v0, v1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
