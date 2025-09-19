.class public Lcom/umeng/union/internal/p0$b$a;
.super Ljava/lang/Object;
.source "UMAdUndefine.java"

# interfaces
.implements Lcom/umeng/union/api/UMUnionApi$AdLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/p0$b;->run()V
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
.field public final synthetic a:Lcom/umeng/union/internal/p0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/p0$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/p0$b$a;->a:Lcom/umeng/union/internal/p0$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdDisplay;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;->show()V

    return-void
.end method
