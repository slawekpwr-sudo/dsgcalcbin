.class public Lcom/umeng/union/internal/z$b;
.super Ljava/lang/Object;
.source "UMUnionImpl.java"

# interfaces
.implements Lcom/umeng/union/api/UMUnionApi$AdLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/z;->loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

.field public final synthetic b:Lcom/umeng/union/internal/z;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/z;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/z$b;->b:Lcom/umeng/union/internal/z;

    iput-object p2, p0, Lcom/umeng/union/internal/z$b;->a:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdDisplay;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z$b;->a:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    invoke-virtual {p2, v0}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->setAdCloseListener(Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    .line 2
    new-instance v0, Lcom/umeng/union/internal/z$b$a;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/z$b$a;-><init>(Lcom/umeng/union/internal/z$b;Lcom/umeng/union/api/UMUnionApi$AdType;)V

    invoke-virtual {p2, v0}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V

    .line 28
    invoke-virtual {p2}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->show()V

    return-void
.end method
