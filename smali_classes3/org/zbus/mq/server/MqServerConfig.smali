.class public Lorg/zbus/mq/server/MqServerConfig;
.super Ljava/lang/Object;
.source "MqServerConfig.java"


# instance fields
.field public cleanMqInterval:J

.field public eventDriver:Lorg/zbus/net/IoDriver;

.field public httpProxyConfigList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;",
            ">;"
        }
    .end annotation
.end field

.field public mqFilterPersist:Z

.field public registerToken:Ljava/lang/String;

.field public serverHost:Ljava/lang/String;

.field public serverMainIpOrder:Ljava/lang/String;

.field public serverName:Ljava/lang/String;

.field public serverPort:I

.field public sslCertificateFile:Ljava/lang/String;

.field public sslPrivateKeyFile:Ljava/lang/String;

.field public storePath:Ljava/lang/String;

.field public trackReportInterval:J

.field public trackServerList:Ljava/lang/String;

.field public verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    const-string v0, "0.0.0.0"

    .line 50
    iput-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    const/16 v0, 0x3cc3

    .line 51
    iput v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lorg/zbus/mq/server/MqServerConfig;->verbose:Z

    const-string v1, "/tmp/zbus/mq"

    .line 57
    iput-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    const-string v1, ""

    .line 58
    iput-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->registerToken:Ljava/lang/String;

    .line 60
    iput-boolean v0, p0, Lorg/zbus/mq/server/MqServerConfig;->mqFilterPersist:Z

    const-string v0, "ZbusServer"

    .line 61
    iput-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverName:Ljava/lang/String;

    const-wide/16 v0, 0xbb8

    .line 62
    iput-wide v0, p0, Lorg/zbus/mq/server/MqServerConfig;->cleanMqInterval:J

    const-wide/16 v0, 0x1388

    .line 63
    iput-wide v0, p0, Lorg/zbus/mq/server/MqServerConfig;->trackReportInterval:J

    return-void
.end method


# virtual methods
.method public getCleanMqInterval()J
    .locals 2

    .line 152
    iget-wide v0, p0, Lorg/zbus/mq/server/MqServerConfig;->cleanMqInterval:J

    return-wide v0
.end method

.method public getEventDriver()Lorg/zbus/net/IoDriver;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-object v0
.end method

.method public getHttpProxyConfigList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;",
            ">;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->httpProxyConfigList:Ljava/util/List;

    return-object v0
.end method

.method public getRegisterToken()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->registerToken:Ljava/lang/String;

    return-object v0
.end method

.method public getServerAddress()Ljava/lang/String;
    .locals 2

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerHost()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    return-object v0
.end method

.method public getServerMainIpOrder()Ljava/lang/String;
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverMainIpOrder:Ljava/lang/String;

    return-object v0
.end method

.method public getServerName()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverName:Ljava/lang/String;

    return-object v0
.end method

.method public getServerPort()I
    .locals 1

    .line 88
    iget v0, p0, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    return v0
.end method

.method public getSslCertificateFile()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    return-object v0
.end method

.method public getSslPrivateKeyFile()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    return-object v0
.end method

.method public getStorePath()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    return-object v0
.end method

.method public getTrackReportInterval()J
    .locals 2

    .line 160
    iget-wide v0, p0, Lorg/zbus/mq/server/MqServerConfig;->trackReportInterval:J

    return-wide v0
.end method

.method public getTrackServerList()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    return-object v0
.end method

.method public isMqFilterPersist()Z
    .locals 1

    .line 136
    iget-boolean v0, p0, Lorg/zbus/mq/server/MqServerConfig;->mqFilterPersist:Z

    return v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lorg/zbus/mq/server/MqServerConfig;->verbose:Z

    return v0
.end method

.method public loadFromXml(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 230
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    .line 231
    invoke-virtual {p0, v0}, Lorg/zbus/mq/server/MqServerConfig;->loadFromXml(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public loadFromXml(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    .line 226
    invoke-virtual {p0, v0}, Lorg/zbus/mq/server/MqServerConfig;->loadFromXml(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public loadFromXml(Lorg/xml/sax/InputSource;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v0

    .line 193
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 194
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 195
    invoke-virtual {v1, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Lorg/xml/sax/InputSource;)Lorg/w3c/dom/Document;

    move-result-object p1

    const-string v1, "//server"

    const-string v2, "host"

    .line 198
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0.0.0.0"

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    const-string v2, "port"

    .line 199
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x3cc3

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    const-string v2, "mqStore"

    .line 200
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "./store"

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    const-string v2, "verbose"

    .line 201
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lorg/zbus/mq/server/MqServerConfig;->verbose:Z

    const-string v2, "registerToken"

    .line 202
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, ""

    invoke-static {v2, v4}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->registerToken:Ljava/lang/String;

    const-string v2, "mqFilter"

    .line 203
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lorg/zbus/mq/server/MqServerConfig;->mqFilterPersist:Z

    const-string v2, "mainIpOrder"

    .line 204
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->serverMainIpOrder:Ljava/lang/String;

    const-string v2, "trackServerList"

    .line 205
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    const-string v2, "sslCertificateFile"

    .line 207
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    const-string v2, "sslPrivateKeyFile"

    .line 208
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    const-string v1, "//http-proxy/*"

    .line 210
    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v1

    .line 211
    sget-object v2, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v1, p1, v2}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/NodeList;

    if-eqz p1, :cond_0

    .line 212
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_0

    .line 213
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->httpProxyConfigList:Ljava/util/List;

    .line 214
    :goto_0
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-ge v3, v1, :cond_0

    .line 215
    invoke-interface {p1, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    .line 216
    new-instance v2, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;

    invoke-direct {v2}, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;-><init>()V

    .line 217
    sget-object v4, Ljavax/xml/xpath/XPathConstants;->STRING:Ljavax/xml/namespace/QName;

    const-string v5, "name"

    invoke-interface {v0, v5, v1, v4}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, v2, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->entry:Ljava/lang/String;

    .line 218
    sget-object v4, Ljavax/xml/xpath/XPathConstants;->STRING:Ljavax/xml/namespace/QName;

    const-string v5, "target"

    invoke-interface {v0, v5, v1, v4}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v2, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->target:Ljava/lang/String;

    .line 219
    iget-object v1, p0, Lorg/zbus/mq/server/MqServerConfig;->httpProxyConfigList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setCleanMqInterval(J)V
    .locals 0

    .line 156
    iput-wide p1, p0, Lorg/zbus/mq/server/MqServerConfig;->cleanMqInterval:J

    return-void
.end method

.method public setEventDriver(Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-void
.end method

.method public setHttpProxyConfigList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;",
            ">;)V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->httpProxyConfigList:Ljava/util/List;

    return-void
.end method

.method public setMqFilterPersist(Z)V
    .locals 0

    .line 140
    iput-boolean p1, p0, Lorg/zbus/mq/server/MqServerConfig;->mqFilterPersist:Z

    return-void
.end method

.method public setRegisterToken(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->registerToken:Ljava/lang/String;

    return-void
.end method

.method public setServerHost(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    return-void
.end method

.method public setServerMainIpOrder(Ljava/lang/String;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverMainIpOrder:Ljava/lang/String;

    return-void
.end method

.method public setServerName(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverName:Ljava/lang/String;

    return-void
.end method

.method public setServerPort(I)V
    .locals 0

    .line 92
    iput p1, p0, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    return-void
.end method

.method public setSslCertificateFile(Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    return-void
.end method

.method public setSslPrivateKeyFile(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    return-void
.end method

.method public setStorePath(Ljava/lang/String;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    return-void
.end method

.method public setTrackReportInterval(J)V
    .locals 0

    .line 164
    iput-wide p1, p0, Lorg/zbus/mq/server/MqServerConfig;->trackReportInterval:J

    return-void
.end method

.method public setTrackServerList(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lorg/zbus/mq/server/MqServerConfig;->verbose:Z

    return-void
.end method
