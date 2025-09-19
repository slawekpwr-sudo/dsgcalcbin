.class public Lcom/youdao/sdk/app/HttpHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static postRequest(Ljava/lang/String;Ljava/util/Map;Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;",
            "I)V"
        }
    .end annotation

    .line 42
    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/youdao/sdk/app/other/c;

    invoke-direct {v1, p1, p0, p3, p2}, Lcom/youdao/sdk/app/other/c;-><init>(Ljava/util/Map;Ljava/lang/String;ILcom/youdao/sdk/app/HttpHelper$HttpJsonListener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 84
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "Unspecified error occured in request"

    .line 86
    invoke-static {p1, p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 87
    sget-object p0, Lcom/youdao/sdk/app/HttpErrorCode;->UNSPECIFICERROR:Lcom/youdao/sdk/app/HttpErrorCode;

    invoke-interface {p2, p0}, Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;->onError(Lcom/youdao/sdk/app/HttpErrorCode;)V

    :goto_0
    return-void
.end method
