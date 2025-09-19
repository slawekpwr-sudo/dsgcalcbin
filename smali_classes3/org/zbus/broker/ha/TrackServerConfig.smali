.class public Lorg/zbus/broker/ha/TrackServerConfig;
.super Ljava/lang/Object;
.source "TrackServerConfig.java"


# instance fields
.field public eventDriver:Lorg/zbus/net/IoDriver;

.field public serverHost:Ljava/lang/String;

.field public serverPort:I

.field public sslCertificateFile:Ljava/lang/String;

.field public sslPrivateKeyFile:Ljava/lang/String;

.field public verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "0.0.0.0"

    .line 40
    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverHost:Ljava/lang/String;

    const/16 v0, 0x3cc3

    .line 41
    iput v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverPort:I

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->verbose:Z

    return-void
.end method


# virtual methods
.method public getEventDriver()Lorg/zbus/net/IoDriver;
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-object v0
.end method

.method public getServerAddress()Ljava/lang/String;
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverHost:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerHost()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverHost:Ljava/lang/String;

    return-object v0
.end method

.method public getServerPort()I
    .locals 1

    .line 62
    iget v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverPort:I

    return v0
.end method

.method public getSslCertificateFile()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->sslCertificateFile:Ljava/lang/String;

    return-object v0
.end method

.method public getSslPrivateKeyFile()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    return-object v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lorg/zbus/broker/ha/TrackServerConfig;->verbose:Z

    return v0
.end method

.method public loadFromXml(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    .line 122
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackServerConfig;->loadFromXml(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public loadFromXml(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackServerConfig;->loadFromXml(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public loadFromXml(Lorg/xml/sax/InputSource;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v0

    .line 105
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 106
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 107
    invoke-virtual {v1, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Lorg/xml/sax/InputSource;)Lorg/w3c/dom/Document;

    move-result-object p1

    const-string v1, "//server"

    const-string v2, "host"

    .line 110
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0.0.0.0"

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverHost:Ljava/lang/String;

    const-string v2, "port"

    .line 111
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x411a

    invoke-static {v2, v3}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverPort:I

    const-string v2, "verbose"

    .line 112
    invoke-static {v0, p1, v1, v2}, Lorg/zbus/kit/ConfigKit;->xeval(Ljavax/xml/xpath/XPath;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lorg/zbus/kit/ConfigKit;->valueOf(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->verbose:Z

    return-void
.end method

.method public setEventDriver(Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-void
.end method

.method public setServerHost(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverHost:Ljava/lang/String;

    return-void
.end method

.method public setServerPort(I)V
    .locals 0

    .line 66
    iput p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->serverPort:I

    return-void
.end method

.method public setSslCertificateFile(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->sslCertificateFile:Ljava/lang/String;

    return-void
.end method

.method public setSslPrivateKeyFile(Ljava/lang/String;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 82
    iput-boolean p1, p0, Lorg/zbus/broker/ha/TrackServerConfig;->verbose:Z

    return-void
.end method
