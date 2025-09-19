.class public abstract Lcom/umeng/union/internal/w;
.super Ljava/lang/Object;
.source "UMAdLoadModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String; = "Load"


# instance fields
.field private final b:Lcom/umeng/union/api/UMUnionApi$AdLoadListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field public e:I

.field public f:J


# direct methods
.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/umeng/union/internal/w;->b:Lcom/umeng/union/api/UMUnionApi$AdLoadListener;

    .line 3
    iput-object p1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/w;)Lcom/umeng/union/api/UMUnionApi$AdLoadListener;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/w;->b:Lcom/umeng/union/api/UMUnionApi$AdLoadListener;

    return-object p0
.end method


# virtual methods
.method public abstract a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/internal/p;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract a()Lcom/umeng/union/internal/p;
.end method

.method public a(I)V
    .locals 1

    const/16 v0, 0x5dc

    if-ge p1, v0, :cond_0

    .line 3
    iput v0, p0, Lcom/umeng/union/internal/w;->e:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x1388

    .line 5
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/umeng/union/internal/w;->e:I

    :goto_0
    return-void
.end method

.method public a(Landroid/app/Activity;)V
    .locals 1

    .line 2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/umeng/union/internal/w;->d:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 6
    iget-object v0, p0, Lcom/umeng/union/internal/w;->b:Lcom/umeng/union/api/UMUnionApi$AdLoadListener;

    iget-object v1, p0, Lcom/umeng/union/internal/w;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-interface {v0, v1, p1}, Lcom/umeng/union/api/UMUnionApi$AdLoadListener;->onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/union/internal/w;->f:J

    .line 2
    invoke-virtual {p0}, Lcom/umeng/union/internal/w;->c()V

    .line 3
    new-instance v0, Lcom/umeng/union/internal/w$a;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/w$a;-><init>(Lcom/umeng/union/internal/w;)V

    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method
