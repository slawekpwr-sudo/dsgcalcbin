.class Lorg/zbus/net/tcp/TcpClient$4;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/tcp/TcpClient;->startHeartbeat(I)V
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

    .line 142
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$4;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 145
    :try_start_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$4;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-virtual {v0}, Lorg/zbus/net/tcp/TcpClient;->heartbeat()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    invoke-static {}, Lorg/zbus/net/tcp/TcpClient;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
