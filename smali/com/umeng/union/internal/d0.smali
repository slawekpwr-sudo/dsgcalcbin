.class public Lcom/umeng/union/internal/d0;
.super Ljava/lang/Object;
.source "UMAdBannerModel.java"


# instance fields
.field private final a:Lcom/umeng/union/internal/p;

.field private final b:Ljava/lang/String;

.field private final c:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/umeng/union/internal/d0;->a:Lcom/umeng/union/internal/p;

    .line 3
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/union/internal/d0;->b:Ljava/lang/String;

    .line 4
    iput-object p2, p0, Lcom/umeng/union/internal/d0;->c:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/Bitmap;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->c:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public b()Lcom/umeng/union/internal/p;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->a:Lcom/umeng/union/internal/p;

    return-object v0
.end method

.method public c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->c:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public d()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->w()Z

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1
    :cond_0
    instance-of v0, p1, Lcom/umeng/union/internal/d0;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 4
    :cond_1
    check-cast p1, Lcom/umeng/union/internal/d0;

    .line 5
    invoke-virtual {p0}, Lcom/umeng/union/internal/d0;->hashCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/umeng/union/internal/d0;->hashCode()I

    move-result v2

    if-eq v0, v2, :cond_2

    return v1

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->b:Ljava/lang/String;

    iget-object p1, p1, Lcom/umeng/union/internal/d0;->b:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/d0;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    return v0
.end method
