.class public Lcom/umeng/union/internal/j0$a;
.super Lcom/umeng/union/UMNativeAD;
.source "UMAdNative.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/j0;->b(Lcom/umeng/union/internal/p;)Lcom/umeng/union/UMNativeAD;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private a:Z

.field public final synthetic b:Lcom/umeng/union/internal/p;

.field public final synthetic c:Lcom/umeng/union/internal/j0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j0;Lcom/umeng/union/internal/p;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j0$a;->c:Lcom/umeng/union/internal/j0;

    iput-object p2, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-direct {p0}, Lcom/umeng/union/UMNativeAD;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/content/Context;Lcom/umeng/union/widget/UMNativeLayout;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/umeng/union/widget/UMNativeLayout;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-boolean p1, p0, Lcom/umeng/union/internal/j0$a;->a:Z

    const/16 v0, 0x7da

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    const-string p1, "already called bindView."

    new-array p2, v1, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    const-string p3, "Native"

    .line 3
    invoke-static {p3, p2}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5
    invoke-virtual {p0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 6
    invoke-virtual {p2, v0, p1}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void

    .line 10
    :cond_1
    iput-boolean v1, p0, Lcom/umeng/union/internal/j0$a;->a:Z

    .line 11
    new-instance p1, Lcom/umeng/union/internal/j0$a$a;

    invoke-direct {p1, p0, p2}, Lcom/umeng/union/internal/j0$a$a;-><init>(Lcom/umeng/union/internal/j0$a;Lcom/umeng/union/widget/UMNativeLayout;)V

    .line 88
    invoke-virtual {p2, p1}, Lcom/umeng/union/widget/UMNativeLayout;->setOnStatusListener(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    if-eqz p3, :cond_3

    .line 89
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    .line 97
    :cond_2
    new-instance p2, Lcom/umeng/union/internal/j0$a$b;

    invoke-direct {p2, p0, p1}, Lcom/umeng/union/internal/j0$a$b;-><init>(Lcom/umeng/union/internal/j0$a;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    .line 127
    new-instance p1, Lcom/umeng/union/internal/j0$a$c;

    invoke-direct {p1, p0, p3, p2}, Lcom/umeng/union/internal/j0$a$c;-><init>(Lcom/umeng/union/internal/j0$a;Ljava/util/List;Landroid/view/View$OnClickListener;)V

    invoke-static {p1}, Lcom/umeng/union/internal/h;->e(Ljava/lang/Runnable;)V

    return-void

    .line 128
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string p2, "exposed param error: clickViews empty."

    .line 129
    invoke-virtual {p1, v0, p2}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;->onError(ILjava/lang/String;)V

    :cond_4
    return-void
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIconUrl()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->j()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImageUrl()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->k()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrice()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->m()I

    move-result v0

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->r()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
