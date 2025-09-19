.class public Lcom/umeng/union/internal/g0$a;
.super Ljava/lang/Object;
.source "UMAdFloatingIconManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/g0;->a(Landroid/app/Activity;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/p;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/g0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/g0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/g0$a;->a:Lcom/umeng/union/internal/g0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/g0$a;->a:Lcom/umeng/union/internal/g0;

    invoke-static {v0}, Lcom/umeng/union/internal/g0;->a(Lcom/umeng/union/internal/g0;)Lcom/umeng/union/internal/g0$d;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/g0$a;->a:Lcom/umeng/union/internal/g0;

    invoke-static {v0}, Lcom/umeng/union/internal/g0;->a(Lcom/umeng/union/internal/g0;)Lcom/umeng/union/internal/g0$d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/g0$d;->a(Landroid/view/View;)V

    :cond_0
    return-void
.end method
