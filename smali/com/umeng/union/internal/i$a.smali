.class public Lcom/umeng/union/internal/i$a;
.super Ljava/lang/Object;
.source "UMUnionActivityListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/i;->c(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lcom/umeng/union/internal/i;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/i;Landroid/app/Activity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/i$a;->b:Lcom/umeng/union/internal/i;

    iput-object p2, p0, Lcom/umeng/union/internal/i$a;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/g0;->a()Lcom/umeng/union/internal/g0;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/i$a;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/g0;->a(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
