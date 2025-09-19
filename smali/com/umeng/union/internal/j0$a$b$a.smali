.class public Lcom/umeng/union/internal/j0$a$b$a;
.super Lcom/umeng/union/internal/r$a;
.source "UMAdNative.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/j0$a$b;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/umeng/union/internal/j0$a$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j0$a$b;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j0$a$b$a;->b:Lcom/umeng/union/internal/j0$a$b;

    iput-object p2, p0, Lcom/umeng/union/internal/j0$a$b$a;->a:Landroid/view/View;

    invoke-direct {p0}, Lcom/umeng/union/internal/r$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$b$a;->b:Lcom/umeng/union/internal/j0$a$b;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$b$a;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onClicked(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "Native"

    .line 3
    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$b$a;->b:Lcom/umeng/union/internal/j0$a$b;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0x89a

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    .line 6
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$b$a;->b:Lcom/umeng/union/internal/j0$a$b;

    iget-object v0, v0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    invoke-virtual {v0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x7e4

    .line 7
    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
