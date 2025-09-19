.class public Lcom/umeng/union/internal/e0$a;
.super Landroid/graphics/drawable/shapes/RectShape;
.source "UMAdBannerViewDelegate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/e0;-><init>(Landroid/content/Context;Lcom/umeng/union/internal/d0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/umeng/union/internal/e0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/e0;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/e0$a;->b:Lcom/umeng/union/internal/e0;

    iput p2, p0, Lcom/umeng/union/internal/e0$a;->a:I

    invoke-direct {p0}, Landroid/graphics/drawable/shapes/RectShape;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2

    const v0, -0x141415

    .line 1
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 2
    invoke-virtual {p0}, Landroid/graphics/drawable/shapes/RectShape;->rect()Landroid/graphics/RectF;

    move-result-object v0

    iget v1, p0, Lcom/umeng/union/internal/e0$a;->a:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1, v1, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method
