.class public abstract Lnet/ClientFactory;
.super Ljava/lang/Object;
.source "ClientFactory.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ:",
        "Ljava/lang/Object;",
        "RES:",
        "Ljava/lang/Object;",
        "T::",
        "Lnet/Client<",
        "TREQ;TRES;>;>",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field protected eventDriver:Lnet/IoDriver;

.field protected ownEventDriver:Z

.field protected final serverAddress:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 17
    new-instance v0, Lnet/IoDriver;

    invoke-direct {v0}, Lnet/IoDriver;-><init>()V

    invoke-direct {p0, p1, v0}, Lnet/ClientFactory;-><init>(Ljava/lang/String;Lnet/IoDriver;)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lnet/ClientFactory;->ownEventDriver:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lnet/IoDriver;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lnet/ClientFactory;->ownEventDriver:Z

    .line 23
    iput-object p1, p0, Lnet/ClientFactory;->serverAddress:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lnet/ClientFactory;->eventDriver:Lnet/IoDriver;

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

    .line 47
    iget-boolean v0, p0, Lnet/ClientFactory;->ownEventDriver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/ClientFactory;->eventDriver:Lnet/IoDriver;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Lnet/IoDriver;->close()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lnet/ClientFactory;->eventDriver:Lnet/IoDriver;

    :cond_0
    return-void
.end method

.method public abstract createObject()Lnet/Client;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public destroyObject(Lnet/Client;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 37
    :try_start_0
    invoke-interface {p1}, Lnet/Client;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 39
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public getServerAddress()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lnet/ClientFactory;->serverAddress:Ljava/lang/String;

    return-object v0
.end method

.method public validateObject(Lnet/Client;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 32
    :cond_0
    invoke-interface {p1}, Lnet/Client;->hasConnected()Z

    move-result p1

    :goto_0
    return p1
.end method
