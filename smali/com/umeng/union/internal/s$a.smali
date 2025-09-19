.class public Lcom/umeng/union/internal/s$a;
.super Ljava/lang/Object;
.source "UMAdTrackApiImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/s;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lcom/umeng/union/internal/s;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/s$a;->c:Lcom/umeng/union/internal/s;

    iput-object p2, p0, Lcom/umeng/union/internal/s$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    iput-object p3, p0, Lcom/umeng/union/internal/s$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/z;

    .line 2
    invoke-virtual {v0}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    iget-object v1, p0, Lcom/umeng/union/internal/s$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    iget-object v2, p0, Lcom/umeng/union/internal/s$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
