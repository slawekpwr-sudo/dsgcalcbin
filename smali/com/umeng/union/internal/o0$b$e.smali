.class public Lcom/umeng/union/internal/o0$b$e;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Lcom/umeng/union/internal/n0$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/n0;

.field public final synthetic b:Landroid/view/View$OnClickListener;

.field public final synthetic c:Landroid/widget/ImageView;

.field public final synthetic d:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;Lcom/umeng/union/internal/n0;Landroid/view/View$OnClickListener;Landroid/widget/ImageView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$e;->d:Lcom/umeng/union/internal/o0$b;

    iput-object p2, p0, Lcom/umeng/union/internal/o0$b$e;->a:Lcom/umeng/union/internal/n0;

    iput-object p3, p0, Lcom/umeng/union/internal/o0$b$e;->b:Landroid/view/View$OnClickListener;

    iput-object p4, p0, Lcom/umeng/union/internal/o0$b$e;->c:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$e;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "clicked"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$e;->a:Lcom/umeng/union/internal/n0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/n0;->a(Lcom/umeng/union/internal/n0$a;)V

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$e;->a:Lcom/umeng/union/internal/n0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/n0;->b()V

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "splash shake shake"

    aput-object v2, v0, v1

    const-string v1, "Splash"

    .line 6
    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 7
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$e;->b:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$e;->c:Landroid/widget/ImageView;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 9
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$e;->d:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    const/16 v2, 0xbb9

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->c(Lcom/umeng/union/internal/p;I)V

    return-void
.end method
