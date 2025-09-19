.class public Lcom/umeng/union/internal/z$a;
.super Ljava/lang/Object;
.source "UMUnionImpl.java"

# interfaces
.implements Lcom/umeng/union/api/UMUnionApi$AdLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/z;->loadNotificationAd()V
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
.field public final synthetic a:Lcom/umeng/union/internal/z;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/z;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/z$a;->a:Lcom/umeng/union/internal/z;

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
    .locals 0

    .line 1
    invoke-virtual {p2}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->show()V

    return-void
.end method
