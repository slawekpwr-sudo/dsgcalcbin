.class public Lcom/umeng/union/internal/p0$a;
.super Lcom/umeng/union/api/UMUnionApi$AdEventListener;
.source "UMAdUndefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/p0;->a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/p0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/p0$a;->a:Lcom/umeng/union/internal/p0;

    invoke-direct {p0}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onClicked(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object p1

    check-cast p1, Lcom/umeng/union/internal/z;

    .line 2
    invoke-virtual {p1}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 4
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {p1, v0}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onClicked(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    :cond_0
    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onExposed()V
    .locals 2

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/z;

    .line 2
    invoke-virtual {v0}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    sget-object v1, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onShow(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    :cond_0
    return-void
.end method
