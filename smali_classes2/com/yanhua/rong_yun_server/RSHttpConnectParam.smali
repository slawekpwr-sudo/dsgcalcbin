.class public Lcom/yanhua/rong_yun_server/RSHttpConnectParam;
.super Lcom/yanhua/rong_yun_server/RSConnectParams;
.source "RSHttpConnectParam.java"


# instance fields
.field private cerPath:Ljava/lang/String;

.field private isDbgServer:Z

.field private protocol:Ljava/lang/String;

.field private rootPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Lcom/yanhua/rong_yun_server/RSConnectParams;-><init>()V

    const-string v0, "http"

    .line 10
    iput-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->protocol:Ljava/lang/String;

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->isDbgServer:Z

    return-void
.end method


# virtual methods
.method public checkArgs()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->encoding:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 53
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->language:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 55
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 56
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->protocol:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->host:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->port:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 58
    iget-object v2, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->protocol:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->host:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->port:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 59
    iget-boolean v2, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->isDbgServer:Z

    if-eqz v2, :cond_0

    const-string v2, "/yh_tomcat_server_manager"

    goto :goto_0

    :cond_0
    const-string v2, "/technician"

    :goto_0
    aput-object v2, v0, v1

    const-string v1, "%s://%s:%s%s"

    .line 58
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    goto :goto_1

    .line 57
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Argument(s) is invalidate when Make the server\'s root URL."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 63
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->cerPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    .line 64
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Cer-path cannot be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_2
    return-void

    .line 62
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Root path cannot be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 54
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Language argument can not be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_7
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Encoding argument can not be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCerPath()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->cerPath:Ljava/lang/String;

    return-object v0
.end method

.method public getProtocol()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->protocol:Ljava/lang/String;

    return-object v0
.end method

.method public getRootPath()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    return-object v0
.end method

.method public isDbgServer()Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->isDbgServer:Z

    return v0
.end method

.method public setCerPath(Ljava/lang/String;)Lcom/yanhua/rong_yun_server/RSHttpConnectParam;
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->cerPath:Ljava/lang/String;

    return-object p0
.end method

.method public setDbgServer(Z)V
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->isDbgServer:Z

    return-void
.end method

.method public setProtocol(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->protocol:Ljava/lang/String;

    return-void
.end method

.method public setRootPath(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->rootPath:Ljava/lang/String;

    return-void
.end method
