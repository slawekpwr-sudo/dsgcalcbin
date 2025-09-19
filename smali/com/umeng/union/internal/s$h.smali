.class public Lcom/umeng/union/internal/s$h;
.super Ljava/lang/Object;
.source "UMAdTrackApiImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/s;->a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Lcom/umeng/union/internal/s;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;Ljava/lang/String;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/s$h;->d:Lcom/umeng/union/internal/s;

    iput-object p2, p0, Lcom/umeng/union/internal/s$h;->a:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/s$h;->b:Ljava/lang/String;

    iput p4, p0, Lcom/umeng/union/internal/s$h;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/t;->a()Lcom/umeng/union/internal/q;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/s$h;->a:Lcom/umeng/union/internal/p;

    iget-object v2, p0, Lcom/umeng/union/internal/s$h;->b:Ljava/lang/String;

    iget v3, p0, Lcom/umeng/union/internal/s$h;->c:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/union/internal/q;->a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    return-void
.end method
