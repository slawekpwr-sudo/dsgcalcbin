.class public Lcom/umeng/union/internal/o0$b$d$a;
.super Lcom/umeng/union/internal/r$a;
.source "UMAdSplash.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b$d;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/umeng/union/internal/o0$b$d;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b$d;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b$d$a;->a:Landroid/view/View;

    invoke-direct {p0}, Lcom/umeng/union/internal/r$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    invoke-virtual {v0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d$a;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onClicked(Landroid/view/View;)V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d;->b:Landroid/view/ViewGroup;

    new-instance v1, Lcom/umeng/union/internal/o0$b$d$a$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/o0$b$d$a$a;-><init>(Lcom/umeng/union/internal/o0$b$d$a;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "Splash"

    .line 5
    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 6
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x8ba

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    .line 7
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d;->b:Landroid/view/ViewGroup;

    new-instance v1, Lcom/umeng/union/internal/o0$b$d$a$b;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/o0$b$d$a$b;-><init>(Lcom/umeng/union/internal/o0$b$d$a;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 14
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d;->d:Lcom/umeng/union/internal/o0$b;

    invoke-virtual {v0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x7e4

    .line 15
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
