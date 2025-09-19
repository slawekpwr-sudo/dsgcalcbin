.class Lorg/zbus/net/tcp/TcpClient$1;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lorg/zbus/net/Client$ConnectedHandler;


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

    .line 77
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$1;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 80
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient$1;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient$1;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget v1, v1, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "Connection(%s:%d) OK"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-static {}, Lorg/zbus/net/tcp/TcpClient;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    return-void
.end method
