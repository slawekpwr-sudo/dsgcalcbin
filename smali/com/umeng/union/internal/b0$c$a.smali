.class public Lcom/umeng/union/internal/b0$c$a;
.super Lcom/umeng/union/internal/r$a;
.source "UMAdBannerDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0$c;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/umeng/union/internal/b0$c;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/b0$c;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$c$a;->b:Lcom/umeng/union/internal/b0$c;

    iput-object p2, p0, Lcom/umeng/union/internal/b0$c$a;->a:Landroid/view/View;

    invoke-direct {p0}, Lcom/umeng/union/internal/r$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/b0$c$a;->b:Lcom/umeng/union/internal/b0$c;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$c;->c:Lcom/umeng/union/internal/u;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/umeng/union/internal/b0$c$a;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onClicked(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/b0$c$a;->b:Lcom/umeng/union/internal/b0$c;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$c;->c:Lcom/umeng/union/internal/u;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x7e4

    .line 6
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
