.class public Lcom/umeng/union/internal/s$i;
.super Ljava/lang/Object;
.source "UMAdTrackApiImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/s;->a(Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Z

.field public final synthetic c:Lcom/umeng/union/internal/r$a;

.field public final synthetic d:Lcom/umeng/union/internal/s;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/s$i;->d:Lcom/umeng/union/internal/s;

    iput-object p2, p0, Lcom/umeng/union/internal/s$i;->a:Lcom/umeng/union/internal/p;

    iput-boolean p3, p0, Lcom/umeng/union/internal/s$i;->b:Z

    iput-object p4, p0, Lcom/umeng/union/internal/s$i;->c:Lcom/umeng/union/internal/r$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/t;->a()Lcom/umeng/union/internal/q;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/s$i;->a:Lcom/umeng/union/internal/p;

    iget-boolean v2, p0, Lcom/umeng/union/internal/s$i;->b:Z

    iget-object v3, p0, Lcom/umeng/union/internal/s$i;->c:Lcom/umeng/union/internal/r$a;

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/union/internal/q;->a(Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V

    return-void
.end method
