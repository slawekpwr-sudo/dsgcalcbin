.class Lorg/zbus/kit/log/impl/Sl4jLogger;
.super Lorg/zbus/kit/log/Logger;
.source "Sl4jLoggerFactory.java"


# instance fields
.field private final FQCN:Ljava/lang/String;

.field private log:Lorg/slf4j/Logger;


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lorg/zbus/kit/log/Logger;-><init>()V

    .line 48
    const-class v0, Lorg/zbus/kit/log/impl/Sl4jLogger;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    .line 51
    invoke-static {p1}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 54
    invoke-direct {p0}, Lorg/zbus/kit/log/Logger;-><init>()V

    .line 48
    const-class v0, Lorg/zbus/kit/log/impl/Sl4jLogger;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    .line 55
    invoke-static {p1}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/String;)Lorg/slf4j/Logger;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    check-cast v0, Ljava/lang/Throwable;

    invoke-virtual {p0, p1, v0}, Lorg/zbus/kit/log/impl/Sl4jLogger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public debug(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 76
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    instance-of v1, v0, Lorg/slf4j/spi/LocationAwareLogger;

    if-eqz v1, :cond_0

    .line 77
    move-object v2, v0

    check-cast v2, Lorg/slf4j/spi/LocationAwareLogger;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    const/16 v5, 0xa

    const/4 v7, 0x0

    move-object v6, p1

    move-object v8, p2

    invoke-interface/range {v2 .. v8}, Lorg/slf4j/spi/LocationAwareLogger;->log(Lorg/slf4j/Marker;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-interface {v0, p1, p2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 98
    check-cast v0, Ljava/lang/Throwable;

    invoke-virtual {p0, p1, v0}, Lorg/zbus/kit/log/impl/Sl4jLogger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 102
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    instance-of v1, v0, Lorg/slf4j/spi/LocationAwareLogger;

    if-eqz v1, :cond_0

    .line 103
    move-object v2, v0

    check-cast v2, Lorg/slf4j/spi/LocationAwareLogger;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    const/16 v5, 0x28

    const/4 v7, 0x0

    move-object v6, p1

    move-object v8, p2

    invoke-interface/range {v2 .. v8}, Lorg/slf4j/spi/LocationAwareLogger;->log(Lorg/slf4j/Marker;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 106
    :cond_0
    invoke-interface {v0, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public fatal(Ljava/lang/String;)V
    .locals 0

    .line 111
    invoke-virtual {p0, p1}, Lorg/zbus/kit/log/impl/Sl4jLogger;->error(Ljava/lang/String;)V

    return-void
.end method

.method public fatal(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 115
    invoke-virtual {p0, p1, p2}, Lorg/zbus/kit/log/impl/Sl4jLogger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public info(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    check-cast v0, Ljava/lang/Throwable;

    invoke-virtual {p0, p1, v0}, Lorg/zbus/kit/log/impl/Sl4jLogger;->info(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public info(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 63
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    instance-of v1, v0, Lorg/slf4j/spi/LocationAwareLogger;

    if-eqz v1, :cond_0

    .line 64
    move-object v2, v0

    check-cast v2, Lorg/slf4j/spi/LocationAwareLogger;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    const/16 v5, 0x14

    const/4 v7, 0x0

    move-object v6, p1

    move-object v8, p2

    invoke-interface/range {v2 .. v8}, Lorg/slf4j/spi/LocationAwareLogger;->log(Lorg/slf4j/Marker;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-interface {v0, p1, p2}, Lorg/slf4j/Logger;->info(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public isDebugEnabled()Z
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v0

    return v0
.end method

.method public isErrorEnabled()Z
    .locals 1

    .line 131
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isErrorEnabled()Z

    move-result v0

    return v0
.end method

.method public isFatalEnabled()Z
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isErrorEnabled()Z

    move-result v0

    return v0
.end method

.method public isInfoEnabled()Z
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isInfoEnabled()Z

    move-result v0

    return v0
.end method

.method public isTraceEnabled()Z
    .locals 1

    .line 154
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isTraceEnabled()Z

    move-result v0

    return v0
.end method

.method public isWarnEnabled()Z
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isWarnEnabled()Z

    move-result v0

    return v0
.end method

.method public trace(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 140
    check-cast v0, Ljava/lang/Throwable;

    invoke-virtual {p0, p1, v0}, Lorg/zbus/kit/log/impl/Sl4jLogger;->trace(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public trace(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 144
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    instance-of v1, v0, Lorg/slf4j/spi/LocationAwareLogger;

    if-eqz v1, :cond_0

    .line 145
    move-object v2, v0

    check-cast v2, Lorg/slf4j/spi/LocationAwareLogger;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v6, p1

    move-object v8, p2

    invoke-interface/range {v2 .. v8}, Lorg/slf4j/spi/LocationAwareLogger;->log(Lorg/slf4j/Marker;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 148
    :cond_0
    invoke-interface {v0, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public warn(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    check-cast v0, Ljava/lang/Throwable;

    invoke-virtual {p0, p1, v0}, Lorg/zbus/kit/log/impl/Sl4jLogger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 89
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->log:Lorg/slf4j/Logger;

    instance-of v1, v0, Lorg/slf4j/spi/LocationAwareLogger;

    if-eqz v1, :cond_0

    .line 90
    move-object v2, v0

    check-cast v2, Lorg/slf4j/spi/LocationAwareLogger;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/zbus/kit/log/impl/Sl4jLogger;->FQCN:Ljava/lang/String;

    const/16 v5, 0x1e

    const/4 v7, 0x0

    move-object v6, p1

    move-object v8, p2

    invoke-interface/range {v2 .. v8}, Lorg/slf4j/spi/LocationAwareLogger;->log(Lorg/slf4j/Marker;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-interface {v0, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
