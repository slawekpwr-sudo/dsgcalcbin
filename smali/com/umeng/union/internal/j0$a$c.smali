.class public Lcom/umeng/union/internal/j0$a$c;
.super Ljava/lang/Object;
.source "UMAdNative.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/j0$a;->bindView(Landroid/content/Context;Lcom/umeng/union/widget/UMNativeLayout;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/List;

.field public final synthetic b:Landroid/view/View$OnClickListener;

.field public final synthetic c:Lcom/umeng/union/internal/j0$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j0$a;Ljava/util/List;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j0$a$c;->c:Lcom/umeng/union/internal/j0$a;

    iput-object p2, p0, Lcom/umeng/union/internal/j0$a$c;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/umeng/union/internal/j0$a$c;->b:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j0$a$c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 2
    iget-object v2, p0, Lcom/umeng/union/internal/j0$a$c;->b:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_0
    return-void
.end method
