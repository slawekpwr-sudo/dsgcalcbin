.class public Lorg/zbus/mq/server/ReplyKit;
.super Ljava/lang/Object;
.source "ReplyKit.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 44
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/16 p0, 0xc8

    .line 46
    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 47
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 49
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply200WithBody(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 34
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/16 v1, 0xc8

    .line 36
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 37
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    .line 39
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply400(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 88
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 v1, 0x190

    .line 89
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 90
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 91
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "Bad format: %s"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 92
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 77
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    .line 78
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 p0, 0x193

    .line 79
    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 80
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, p0, v2

    const-string v1, "MQ(%s) forbbiden"

    .line 81
    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 83
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply404(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 54
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 p0, 0x194

    .line 56
    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 57
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, p0, v2

    const-string v1, "MQ(%s) Not Found"

    .line 58
    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 60
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply406(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 97
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/16 p0, 0x196

    .line 99
    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 102
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public static reply502(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 65
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 p0, 0x194

    .line 67
    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 68
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, p0, v2

    const-string v1, "MQ(%s) Service Down"

    .line 69
    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 71
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
