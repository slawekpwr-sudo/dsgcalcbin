.class public final Lcom/youdao/sdk/app/other/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/youdao/sdk/app/other/b;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lcom/youdao/sdk/app/HttpErrorCode;)V
    .locals 2

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "check auth error:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/youdao/sdk/app/HttpErrorCode;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/String;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/youdao/sdk/app/other/b;->a:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/youdao/sdk/app/Auth;->access$000(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
