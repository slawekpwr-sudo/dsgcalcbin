.class public abstract Lcom/yanhua/rong_yun_server/RSConnectParams;
.super Ljava/lang/Object;
.source "RSConnectParams.java"


# instance fields
.field protected encoding:Ljava/lang/String;

.field protected host:Ljava/lang/String;

.field protected language:Ljava/lang/String;

.field protected port:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "utf-8"

    .line 12
    iput-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->encoding:Ljava/lang/String;

    const-string v0, "en"

    .line 14
    iput-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->language:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public checkArgs()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->host:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->port:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/rong_yun_server/Utils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Host or port cannot be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->port:Ljava/lang/String;

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->host:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->language:Ljava/lang/String;

    return-void
.end method

.method public setPort(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RSConnectParams;->port:Ljava/lang/String;

    return-void
.end method
