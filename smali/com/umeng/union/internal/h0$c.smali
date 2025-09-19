.class public Lcom/umeng/union/internal/h0$c;
.super Ljava/lang/Object;
.source "UMAdInterstitial.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/graphics/Bitmap;

.field public final synthetic b:Lcom/umeng/union/internal/h0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$c;->b:Lcom/umeng/union/internal/h0;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$c;->a:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/umeng/union/internal/h0$c;->b:Lcom/umeng/union/internal/h0;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/umeng/union/internal/h0;->a(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/i0;)Lcom/umeng/union/internal/i0;

    .line 3
    :try_start_0
    iget-object p1, p0, Lcom/umeng/union/internal/h0$c;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/umeng/union/internal/h0$c;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
