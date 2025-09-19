.class public abstract Lorg/zbus/net/ClientFactory;
.super Ljava/lang/Object;
.source "ClientFactory.java"

# interfaces
.implements Lorg/zbus/kit/pool/ObjectFactory;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ:",
        "Ljava/lang/Object;",
        "RES:",
        "Ljava/lang/Object;",
        "T::",
        "Lorg/zbus/net/Client<",
        "TREQ;TRES;>;>",
        "Ljava/lang/Object;",
        "Lorg/zbus/kit/pool/ObjectFactory<",
        "TT;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field protected eventDriver:Lorg/zbus/net/IoDriver;

.field protected ownEventDriver:Z

.field protected final serverAddress:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lorg/zbus/net/ClientFactory;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/ClientFactory;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 19
    new-instance v0, Lorg/zbus/net/IoDriver;

    invoke-direct {v0}, Lorg/zbus/net/IoDriver;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/zbus/net/ClientFactory;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    const/4 p1, 0x1

    .line 20
    iput-boolean p1, p0, Lorg/zbus/net/ClientFactory;->ownEventDriver:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lorg/zbus/net/ClientFactory;->ownEventDriver:Z

    .line 24
    iput-object p1, p0, Lorg/zbus/net/ClientFactory;->serverAddress:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lorg/zbus/net/ClientFactory;->eventDriver:Lorg/zbus/net/IoDriver;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-boolean v0, p0, Lorg/zbus/net/ClientFactory;->ownEventDriver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/net/ClientFactory;->eventDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->close()V

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lorg/zbus/net/ClientFactory;->eventDriver:Lorg/zbus/net/IoDriver;

    :cond_0
    return-void
.end method

.method public bridge synthetic createObject()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    invoke-virtual {p0}, Lorg/zbus/net/ClientFactory;->createObject()Lorg/zbus/net/Client;

    move-result-object v0

    return-object v0
.end method

.method public abstract createObject()Lorg/zbus/net/Client;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public bridge synthetic destroyObject(Ljava/lang/Object;)V
    .locals 0

    .line 10
    check-cast p1, Lorg/zbus/net/Client;

    invoke-virtual {p0, p1}, Lorg/zbus/net/ClientFactory;->destroyObject(Lorg/zbus/net/Client;)V

    return-void
.end method

.method public destroyObject(Lorg/zbus/net/Client;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 41
    :try_start_0
    invoke-interface {p1}, Lorg/zbus/net/Client;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 43
    sget-object v0, Lorg/zbus/net/ClientFactory;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public getServerAddress()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lorg/zbus/net/ClientFactory;->serverAddress:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic validateObject(Ljava/lang/Object;)Z
    .locals 0

    .line 10
    check-cast p1, Lorg/zbus/net/Client;

    invoke-virtual {p0, p1}, Lorg/zbus/net/ClientFactory;->validateObject(Lorg/zbus/net/Client;)Z

    move-result p1

    return p1
.end method

.method public validateObject(Lorg/zbus/net/Client;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 35
    :cond_0
    invoke-interface {p1}, Lorg/zbus/net/Client;->hasConnected()Z

    move-result p1

    return p1
.end method
