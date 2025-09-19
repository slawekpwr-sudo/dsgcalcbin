.class public Lcom/umeng/union/internal/s$b;
.super Ljava/lang/Object;
.source "UMAdTrackApiImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/s;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Lcom/umeng/union/internal/r$a;

.field public final synthetic c:Lcom/umeng/union/internal/s;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/s$b;->c:Lcom/umeng/union/internal/s;

    iput-object p2, p0, Lcom/umeng/union/internal/s$b;->a:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/s$b;->b:Lcom/umeng/union/internal/r$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/t;->a()Lcom/umeng/union/internal/q;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/s$b;->a:Lcom/umeng/union/internal/p;

    iget-object v2, p0, Lcom/umeng/union/internal/s$b;->b:Lcom/umeng/union/internal/r$a;

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/q;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    return-void
.end method
