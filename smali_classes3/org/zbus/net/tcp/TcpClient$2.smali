.class Lorg/zbus/net/tcp/TcpClient$2;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lorg/zbus/net/Client$DisconnectedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/tcp/TcpClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/net/tcp/TcpClient;


# direct methods
.method constructor <init>(Lorg/zbus/net/tcp/TcpClient;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$2;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-static {}, Lorg/zbus/net/tcp/TcpClient;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/zbus/net/tcp/TcpClient$2;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v2, v2, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lorg/zbus/net/tcp/TcpClient$2;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget v2, v2, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "Disconnected from(%s:%d)"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$2;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-virtual {v0}, Lorg/zbus/net/tcp/TcpClient;->ensureConnectedAsync()V

    return-void
.end method
