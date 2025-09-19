.class Lorg/zbus/net/tcp/TcpClient$5;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/tcp/TcpClient;->ensureConnectedAsync()V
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

    .line 176
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$5;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 180
    :try_start_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$5;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-virtual {v0}, Lorg/zbus/net/tcp/TcpClient;->ensureConnected()V

    .line 181
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$5;->this$0:Lorg/zbus/net/tcp/TcpClient;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/zbus/net/tcp/TcpClient;->access$102(Lorg/zbus/net/tcp/TcpClient;Ljava/lang/Thread;)Ljava/lang/Thread;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 185
    invoke-static {}, Lorg/zbus/net/tcp/TcpClient;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_1
    :goto_0
    return-void
.end method
