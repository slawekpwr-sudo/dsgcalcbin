.class public Lcom/umeng/union/internal/z$b$a;
.super Lcom/umeng/union/api/UMUnionApi$AdEventListener;
.source "UMUnionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/z$b;->onSuccess(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdDisplay;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public final synthetic b:Lcom/umeng/union/internal/z$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/z$b;Lcom/umeng/union/api/UMUnionApi$AdType;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/z$b$a;->b:Lcom/umeng/union/internal/z$b;

    iput-object p2, p0, Lcom/umeng/union/internal/z$b$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-direct {p0}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onClicked(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/umeng/union/internal/z$b$a;->b:Lcom/umeng/union/internal/z$b;

    iget-object p1, p1, Lcom/umeng/union/internal/z$b;->b:Lcom/umeng/union/internal/z;

    invoke-virtual {p1}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/z$b$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {p1, v0}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onClicked(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    :cond_0
    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "code:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " message:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object p2, p0, Lcom/umeng/union/internal/z$b$a;->b:Lcom/umeng/union/internal/z$b;

    iget-object p2, p2, Lcom/umeng/union/internal/z$b;->b:Lcom/umeng/union/internal/z;

    invoke-virtual {p2}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/z$b$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {p2, v0, p1}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onExposed()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z$b$a;->b:Lcom/umeng/union/internal/z$b;

    iget-object v0, v0, Lcom/umeng/union/internal/z$b;->b:Lcom/umeng/union/internal/z;

    invoke-virtual {v0}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/umeng/union/internal/z$b$a;->a:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v0, v1}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onShow(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    :cond_0
    return-void
.end method
