.class public Lcom/umeng/union/internal/j$a;
.super Ljava/lang/Object;
.source "UMUnionActivityMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/internal/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/j;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j$a;->a:Lcom/umeng/union/internal/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/j$a;->a:Lcom/umeng/union/internal/j;

    invoke-static {v0}, Lcom/umeng/union/internal/j;->a(Lcom/umeng/union/internal/j;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/umeng/union/internal/j$a;->a:Lcom/umeng/union/internal/j;

    invoke-static {v1}, Lcom/umeng/union/internal/j;->b(Lcom/umeng/union/internal/j;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/umeng/union/internal/j$a;->a:Lcom/umeng/union/internal/j;

    invoke-static {v1}, Lcom/umeng/union/internal/j;->a(Lcom/umeng/union/internal/j;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/umeng/union/internal/j;->a(Lcom/umeng/union/internal/j;Z)Z

    return-void
.end method
