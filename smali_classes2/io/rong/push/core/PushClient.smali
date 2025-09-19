.class Lio/rong/push/core/PushClient;
.super Ljava/lang/Object;
.source "PushClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/push/core/PushClient$QueryMethod;,
        Lio/rong/push/core/PushClient$QueryCallback;,
        Lio/rong/push/core/PushClient$ConnectStatusCallback;,
        Lio/rong/push/core/PushClient$ClientListener;,
        Lio/rong/push/core/PushClient$PushReader;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PushClient"


# instance fields
.field private connectCallback:Lio/rong/push/core/PushClient$ConnectStatusCallback;

.field private context:Landroid/content/Context;

.field private deviceInfo:Ljava/lang/String;

.field private in:Lio/rong/push/core/PushProtocalStack$MessageInputStream;

.field private listener:Lio/rong/push/core/PushClient$ClientListener;

.field public os:Ljava/io/OutputStream;

.field private out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

.field private queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

.field private reader:Lio/rong/push/core/PushClient$PushReader;

.field private running:Z

.field private socket:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lio/rong/push/core/PushClient$ClientListener;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lio/rong/push/core/PushClient;->context:Landroid/content/Context;

    .line 33
    iput-object p3, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    .line 34
    iput-object p2, p0, Lio/rong/push/core/PushClient;->deviceInfo:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lio/rong/push/core/PushClient;)Z
    .locals 0

    .line 16
    iget-boolean p0, p0, Lio/rong/push/core/PushClient;->running:Z

    return p0
.end method

.method static synthetic access$200(Lio/rong/push/core/PushClient;)Lio/rong/push/core/PushProtocalStack$MessageInputStream;
    .locals 0

    .line 16
    iget-object p0, p0, Lio/rong/push/core/PushClient;->in:Lio/rong/push/core/PushProtocalStack$MessageInputStream;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/push/core/PushClient;Lio/rong/push/core/PushProtocalStack$Message;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1}, Lio/rong/push/core/PushClient;->handleMessage(Lio/rong/push/core/PushProtocalStack$Message;)V

    return-void
.end method

.method static synthetic access$400(Lio/rong/push/core/PushClient;)Lio/rong/push/core/PushClient$ClientListener;
    .locals 0

    .line 16
    iget-object p0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    return-object p0
.end method

.method private handleMessage(Lio/rong/push/core/PushProtocalStack$Message;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 147
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage, msg type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/push/core/PushProtocalStack$Message;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushClient"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    sget-object v0, Lio/rong/push/core/PushClient$1;->$SwitchMap$io$rong$push$core$PushProtocalStack$Message$Type:[I

    invoke-virtual {p1}, Lio/rong/push/core/PushProtocalStack$Message;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/push/core/PushProtocalStack$Message$Type;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 p1, 0x5

    if-eq v0, p1, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    iget-object p1, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz p1, :cond_7

    .line 178
    invoke-interface {p1}, Lio/rong/push/core/PushClient$ClientListener;->onDisConnected()V

    goto :goto_0

    .line 171
    :cond_2
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v0, :cond_7

    .line 172
    check-cast p1, Lio/rong/push/core/PushProtocalStack$PublishMessage;

    .line 173
    invoke-interface {v0, p1}, Lio/rong/push/core/PushClient$ClientListener;->onMessageArrived(Lio/rong/push/core/PushProtocalStack$PublishMessage;)V

    goto :goto_0

    .line 159
    :cond_3
    check-cast p1, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;

    .line 160
    invoke-virtual {p1}, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;->getStatus()I

    move-result v0

    .line 161
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queryAck status:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "content:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;->getDataAsString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v1, p0, Lio/rong/push/core/PushClient;->queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

    if-eqz v1, :cond_7

    .line 163
    sget-object v1, Lio/rong/push/core/PushProtocalStack$QueryAckMessage$QueryStatus;->STATUS_OK:Lio/rong/push/core/PushProtocalStack$QueryAckMessage$QueryStatus;

    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$QueryAckMessage$QueryStatus;->get()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 164
    iget-object v0, p0, Lio/rong/push/core/PushClient;->queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

    invoke-virtual {p1}, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;->getDataAsString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lio/rong/push/core/PushClient$QueryCallback;->onSuccess(Ljava/lang/String;)V

    goto :goto_0

    .line 166
    :cond_4
    iget-object p1, p0, Lio/rong/push/core/PushClient;->queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

    invoke-interface {p1}, Lio/rong/push/core/PushClient$QueryCallback;->onFailure()V

    goto :goto_0

    .line 155
    :cond_5
    iget-object p1, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz p1, :cond_7

    .line 156
    invoke-interface {p1}, Lio/rong/push/core/PushClient$ClientListener;->onPingSuccess()V

    goto :goto_0

    .line 150
    :cond_6
    iget-object p1, p0, Lio/rong/push/core/PushClient;->connectCallback:Lio/rong/push/core/PushClient$ConnectStatusCallback;

    if-eqz p1, :cond_7

    .line 151
    invoke-interface {p1}, Lio/rong/push/core/PushClient$ConnectStatusCallback;->onConnected()V

    :cond_7
    :goto_0
    return-void
.end method


# virtual methods
.method public connect(Ljava/lang/String;ILjava/lang/String;Lio/rong/push/core/PushClient$ConnectStatusCallback;)V
    .locals 6

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connect, deviceId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", host = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", port = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushClient"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 41
    :try_start_0
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V

    iput-object v2, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    .line 42
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 43
    iget-object p1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    const/16 p2, 0xfa0

    invoke-virtual {p1, v2, p2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 44
    iget-object p1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 45
    new-instance p2, Lio/rong/push/core/PushProtocalStack$MessageInputStream;

    invoke-direct {p2, p1}, Lio/rong/push/core/PushProtocalStack$MessageInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Lio/rong/push/core/PushClient;->in:Lio/rong/push/core/PushProtocalStack$MessageInputStream;

    .line 46
    iget-object p1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushClient;->os:Ljava/io/OutputStream;

    .line 47
    new-instance p1, Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    iget-object p2, p0, Lio/rong/push/core/PushClient;->os:Ljava/io/OutputStream;

    invoke-direct {p1, p2}, Lio/rong/push/core/PushProtocalStack$MessageOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    .line 48
    iput-object p4, p0, Lio/rong/push/core/PushClient;->connectCallback:Lio/rong/push/core/PushClient$ConnectStatusCallback;

    .line 50
    new-instance p1, Lio/rong/push/core/PushProtocalStack$ConnectMessage;

    const/16 p2, 0x12c

    const/4 v2, 0x1

    invoke-direct {p1, p3, v2, p2}, Lio/rong/push/core/PushProtocalStack$ConnectMessage;-><init>(Ljava/lang/String;ZI)V

    .line 51
    iget-object p2, p0, Lio/rong/push/core/PushClient;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string p3, "%s-%s-%s"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "AndroidPush"

    aput-object v5, v3, v4

    iget-object v4, p0, Lio/rong/push/core/PushClient;->deviceInfo:Ljava/lang/String;

    aput-object v4, v3, v2

    const/4 v4, 0x2

    const-string v5, "2.9.1"

    aput-object v5, v3, v4

    invoke-static {p3, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->setWill(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object p2, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    invoke-virtual {p2, p1}, Lio/rong/push/core/PushProtocalStack$MessageOutputStream;->writeMessage(Lio/rong/push/core/PushProtocalStack$Message;)V

    .line 54
    new-instance p1, Lio/rong/push/core/PushClient$PushReader;

    invoke-direct {p1, p0, v0}, Lio/rong/push/core/PushClient$PushReader;-><init>(Lio/rong/push/core/PushClient;Lio/rong/push/core/PushClient$1;)V

    iput-object p1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    .line 55
    iput-boolean v2, p0, Lio/rong/push/core/PushClient;->running:Z

    .line 56
    iget-object p1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    invoke-virtual {p1}, Lio/rong/push/core/PushClient$PushReader;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "connect IOException"

    .line 58
    invoke-static {v1, p2}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz p4, :cond_0

    .line 61
    invoke-interface {p4, v0}, Lio/rong/push/core/PushClient$ConnectStatusCallback;->onError(Ljava/io/IOException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public disconnect()V
    .locals 3

    const-string v0, "PushClient"

    const-string v1, "disconnect"

    .line 100
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    :try_start_0
    iget-object v1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    if-eqz v1, :cond_0

    .line 103
    iget-object v1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    invoke-virtual {v1}, Lio/rong/push/core/PushClient$PushReader;->interrupt()V

    const/4 v1, 0x0

    .line 104
    iput-boolean v1, p0, Lio/rong/push/core/PushClient;->running:Z

    const/4 v1, 0x0

    .line 105
    iput-object v1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    .line 107
    :cond_0
    iget-object v1, p0, Lio/rong/push/core/PushClient;->in:Lio/rong/push/core/PushProtocalStack$MessageInputStream;

    if-eqz v1, :cond_1

    .line 108
    iget-object v1, p0, Lio/rong/push/core/PushClient;->in:Lio/rong/push/core/PushProtocalStack$MessageInputStream;

    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->close()V

    .line 110
    :cond_1
    iget-object v1, p0, Lio/rong/push/core/PushClient;->os:Ljava/io/OutputStream;

    if-eqz v1, :cond_2

    .line 111
    iget-object v1, p0, Lio/rong/push/core/PushClient;->os:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 114
    :cond_2
    iget-object v1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    if-eqz v1, :cond_3

    .line 115
    iget-object v1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    :cond_3
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v0, :cond_4

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "disconnect IOException"

    .line 117
    invoke-static {v0, v2}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 120
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v0, :cond_4

    .line 121
    :goto_0
    invoke-interface {v0}, Lio/rong/push/core/PushClient$ClientListener;->onDisConnected()V

    :cond_4
    return-void

    .line 120
    :goto_1
    iget-object v1, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v1, :cond_5

    .line 121
    invoke-interface {v1}, Lio/rong/push/core/PushClient$ClientListener;->onDisConnected()V

    :cond_5
    throw v0
.end method

.method public ping()V
    .locals 3

    .line 67
    :try_start_0
    iget-object v0, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    new-instance v1, Lio/rong/push/core/PushProtocalStack$PingReqMessage;

    invoke-direct {v1}, Lio/rong/push/core/PushProtocalStack$PingReqMessage;-><init>()V

    invoke-virtual {v0, v1}, Lio/rong/push/core/PushProtocalStack$MessageOutputStream;->writeMessage(Lio/rong/push/core/PushProtocalStack$Message;)V

    goto :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    invoke-interface {v0}, Lio/rong/push/core/PushClient$ClientListener;->onPingFailure()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "PushClient"

    const-string v2, "ping IOException"

    .line 74
    invoke-static {v1, v2}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 76
    iget-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    if-eqz v0, :cond_1

    .line 77
    invoke-interface {v0}, Lio/rong/push/core/PushClient$ClientListener;->onPingFailure()V

    :cond_1
    :goto_0
    return-void
.end method

.method public query(Lio/rong/push/core/PushClient$QueryMethod;Ljava/lang/String;Ljava/lang/String;Lio/rong/push/core/PushClient$QueryCallback;)V
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "query. topic:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/push/core/PushClient$QueryMethod;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", queryInfo:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushClient"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iput-object p4, p0, Lio/rong/push/core/PushClient;->queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

    .line 85
    :try_start_0
    iget-object p4, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    if-eqz p4, :cond_0

    iget-object p4, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {p4}, Ljava/net/Socket;->isConnected()Z

    move-result p4

    if-eqz p4, :cond_0

    iget-object p4, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    if-eqz p4, :cond_0

    .line 86
    iget-object p4, p0, Lio/rong/push/core/PushClient;->out:Lio/rong/push/core/PushProtocalStack$MessageOutputStream;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$QueryMessage;

    invoke-virtual {p1}, Lio/rong/push/core/PushClient$QueryMethod;->getMethodName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2, p3}, Lio/rong/push/core/PushProtocalStack$QueryMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, v0}, Lio/rong/push/core/PushProtocalStack$MessageOutputStream;->writeMessage(Lio/rong/push/core/PushProtocalStack$Message;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 90
    iget-object p1, p0, Lio/rong/push/core/PushClient;->queryCallback:Lio/rong/push/core/PushClient$QueryCallback;

    invoke-interface {p1}, Lio/rong/push/core/PushClient$QueryCallback;->onFailure()V

    :cond_0
    :goto_0
    return-void
.end method

.method public reset()V
    .locals 3

    const-string v0, "PushClient"

    const-string v1, "reset"

    .line 126
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    :try_start_0
    iget-object v1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 129
    iget-object v1, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    invoke-virtual {v1}, Lio/rong/push/core/PushClient$PushReader;->interrupt()V

    const/4 v1, 0x0

    .line 130
    iput-boolean v1, p0, Lio/rong/push/core/PushClient;->running:Z

    .line 131
    iput-object v2, p0, Lio/rong/push/core/PushClient;->reader:Lio/rong/push/core/PushClient$PushReader;

    .line 133
    :cond_0
    iget-object v1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    if-eqz v1, :cond_1

    .line 134
    iget-object v1, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    .line 135
    iput-object v2, p0, Lio/rong/push/core/PushClient;->socket:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "reset IOException"

    .line 138
    invoke-static {v0, v2}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public uninit()V
    .locals 1

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lio/rong/push/core/PushClient;->listener:Lio/rong/push/core/PushClient$ClientListener;

    .line 96
    invoke-virtual {p0}, Lio/rong/push/core/PushClient;->disconnect()V

    return-void
.end method
