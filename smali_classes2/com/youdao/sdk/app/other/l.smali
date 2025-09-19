.class public final Lcom/youdao/sdk/app/other/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Lcom/youdao/sdk/common/DownloadResponse;)V
    .locals 3

    const-string v0, "Failed to hit tracking endpoint: "

    if-eqz p2, :cond_2

    .line 161
    invoke-virtual {p2}, Lcom/youdao/sdk/common/DownloadResponse;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 167
    :cond_0
    invoke-static {p2}, Lcom/youdao/sdk/common/HttpResponses;->asResponseString(Lcom/youdao/sdk/common/DownloadResponse;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 170
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Successfully hit tracking endpoint: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 172
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 162
    :cond_2
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    return-void
.end method
