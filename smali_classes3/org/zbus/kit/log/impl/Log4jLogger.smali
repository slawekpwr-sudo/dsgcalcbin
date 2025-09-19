.class Lorg/zbus/kit/log/impl/Log4jLogger;
.super Lorg/zbus/kit/log/Logger;
.source "Log4jLoggerFactory.java"


# static fields
.field private static final callerFQCN:Ljava/lang/String;


# instance fields
.field private log:Lorg/apache/log4j/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lorg/zbus/kit/log/impl/Log4jLogger;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Lorg/zbus/kit/log/Logger;-><init>()V

    .line 46
    invoke-static {p1}, Lorg/apache/log4j/Logger;->getLogger(Ljava/lang/Class;)Lorg/apache/log4j/Logger;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lorg/zbus/kit/log/Logger;-><init>()V

    .line 50
    invoke-static {p1}, Lorg/apache/log4j/Logger;->getLogger(Ljava/lang/String;)Lorg/apache/log4j/Logger;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 4

    .line 83
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->DEBUG:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public debug(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 87
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->DEBUG:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 54
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 55
    iget-object p2, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v0, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v1, Lorg/apache/log4j/Level;->DEBUG:Lorg/apache/log4j/Level;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, p1, v2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 4

    .line 99
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->ERROR:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 103
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->ERROR:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs error(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 69
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 70
    iget-object p2, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v0, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v1, Lorg/apache/log4j/Level;->ERROR:Lorg/apache/log4j/Level;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, p1, v2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public fatal(Ljava/lang/String;)V
    .locals 4

    .line 107
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->FATAL:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public fatal(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 111
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->FATAL:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public info(Ljava/lang/String;)V
    .locals 4

    .line 75
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->INFO:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public info(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 79
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->INFO:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs info(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 59
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 60
    iget-object p2, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v0, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v1, Lorg/apache/log4j/Level;->INFO:Lorg/apache/log4j/Level;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, p1, v2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public isDebugEnabled()Z
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    invoke-virtual {v0}, Lorg/apache/log4j/Logger;->isDebugEnabled()Z

    move-result v0

    return v0
.end method

.method public isErrorEnabled()Z
    .locals 2

    .line 127
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/apache/log4j/Level;->ERROR:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1}, Lorg/apache/log4j/Logger;->isEnabledFor(Lorg/apache/log4j/Priority;)Z

    move-result v0

    return v0
.end method

.method public isFatalEnabled()Z
    .locals 2

    .line 131
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/apache/log4j/Level;->FATAL:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1}, Lorg/apache/log4j/Logger;->isEnabledFor(Lorg/apache/log4j/Priority;)Z

    move-result v0

    return v0
.end method

.method public isInfoEnabled()Z
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    invoke-virtual {v0}, Lorg/apache/log4j/Logger;->isInfoEnabled()Z

    move-result v0

    return v0
.end method

.method public isTraceEnabled()Z
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    invoke-virtual {v0}, Lorg/apache/log4j/Logger;->isTraceEnabled()Z

    move-result v0

    return v0
.end method

.method public isWarnEnabled()Z
    .locals 2

    .line 123
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/apache/log4j/Level;->WARN:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1}, Lorg/apache/log4j/Logger;->isEnabledFor(Lorg/apache/log4j/Priority;)Z

    move-result v0

    return v0
.end method

.method public trace(Ljava/lang/String;)V
    .locals 4

    .line 136
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->TRACE:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public trace(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 141
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->TRACE:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public warn(Ljava/lang/String;)V
    .locals 4

    .line 91
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->WARN:Lorg/apache/log4j/Level;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 95
    iget-object v0, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v1, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v2, Lorg/apache/log4j/Level;->WARN:Lorg/apache/log4j/Level;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs warn(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 64
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 65
    iget-object p2, p0, Lorg/zbus/kit/log/impl/Log4jLogger;->log:Lorg/apache/log4j/Logger;

    sget-object v0, Lorg/zbus/kit/log/impl/Log4jLogger;->callerFQCN:Ljava/lang/String;

    sget-object v1, Lorg/apache/log4j/Level;->WARN:Lorg/apache/log4j/Level;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, p1, v2}, Lorg/apache/log4j/Logger;->log(Ljava/lang/String;Lorg/apache/log4j/Priority;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method
