.class public Lcom/umeng/union/internal/b0$a$a$a;
.super Lcom/umeng/union/internal/r$a;
.source "UMAdBannerDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0$a$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/b0$a$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/b0$a$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$a$a$a;->a:Lcom/umeng/union/internal/b0$a$a;

    invoke-direct {p0}, Lcom/umeng/union/internal/r$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/b0$a$a$a;->a:Lcom/umeng/union/internal/b0$a$a;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$a;->c:Lcom/umeng/union/internal/u;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onExposed()V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/b0$a$a$a;->a:Lcom/umeng/union/internal/b0$a$a;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$a;->c:Lcom/umeng/union/internal/u;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x7da

    .line 6
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
