.class public Lcom/umeng/union/internal/o0$b$b;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout;

.field public final synthetic c:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$b;->c:Lcom/umeng/union/internal/o0$b;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b$b;->a:Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b$b;->b:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/umeng/union/internal/o0$b$b;->c:Lcom/umeng/union/internal/o0$b;

    iget-object p1, p1, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {p1}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$b;->c:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v0}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/umeng/union/internal/o0$b$b;->c:Lcom/umeng/union/internal/o0$b;

    iget-object p1, p1, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 6
    :try_start_0
    iget-object p1, p0, Lcom/umeng/union/internal/o0$b$b;->c:Lcom/umeng/union/internal/o0$b;

    iget-object p1, p1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "exposed_skip"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    :catch_0
    iget-object p1, p0, Lcom/umeng/union/internal/o0$b$b;->a:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$b;->b:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
