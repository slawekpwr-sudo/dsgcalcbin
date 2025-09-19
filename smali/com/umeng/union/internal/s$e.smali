.class public Lcom/umeng/union/internal/s$e;
.super Ljava/lang/Object;
.source "UMAdTrackApiImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/s;->c(Lcom/umeng/union/internal/p;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:I

.field public final synthetic c:Lcom/umeng/union/internal/s;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/s$e;->c:Lcom/umeng/union/internal/s;

    iput-object p2, p0, Lcom/umeng/union/internal/s$e;->a:Lcom/umeng/union/internal/p;

    iput p3, p0, Lcom/umeng/union/internal/s$e;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/t;->a()Lcom/umeng/union/internal/q;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/s$e;->a:Lcom/umeng/union/internal/p;

    iget v2, p0, Lcom/umeng/union/internal/s$e;->b:I

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/umeng/union/internal/q;->a(Lcom/umeng/union/internal/p;IILjava/lang/String;)V

    return-void
.end method
