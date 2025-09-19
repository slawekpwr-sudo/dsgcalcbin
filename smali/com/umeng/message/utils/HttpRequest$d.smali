.class public abstract Lcom/umeng/message/utils/HttpRequest$d;
.super Ljava/lang/Object;
.source "HttpRequest.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/utils/HttpRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TV;>;"
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 641
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract b()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract c()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public call()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 662
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest$d;->b()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/umeng/message/utils/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 671
    :try_start_1
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest$d;->c()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 674
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    move-object v1, v0

    const/4 v0, 0x0

    goto :goto_0

    :catch_1
    move-exception v1

    .line 668
    :try_start_2
    new-instance v2, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v2, v1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :catch_2
    move-exception v1

    .line 665
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v1

    .line 671
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest$d;->c()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_1

    :catch_3
    move-exception v2

    if-nez v0, :cond_0

    .line 674
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, v2}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 676
    :cond_0
    :goto_1
    throw v1
.end method
