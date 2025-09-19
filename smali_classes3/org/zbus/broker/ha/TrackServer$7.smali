.class Lorg/zbus/broker/ha/TrackServer$7;
.super Ljava/lang/Object;
.source "TrackServer.java"

# interfaces
.implements Lorg/zbus/net/Client$ConnectedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/TrackServer;->onNewServer(Ljava/lang/String;Lorg/zbus/net/Session;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/broker/ha/TrackServer;

.field final synthetic val$client:Lorg/zbus/net/http/MessageClient;

.field final synthetic val$serverAddr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackServer;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$7;->this$0:Lorg/zbus/broker/ha/TrackServer;

    iput-object p2, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$serverAddr:Ljava/lang/String;

    iput-object p3, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$serverAddr:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Connection to (%s) OK"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 216
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$7;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$600(Lorg/zbus/broker/ha/TrackServer;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$serverAddr:Ljava/lang/String;

    iget-object v2, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$7;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$serverAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/ServerEntryTable;->addServer(Ljava/lang/String;)V

    .line 219
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "server_join"

    .line 220
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 221
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$7;->val$serverAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setServer(Ljava/lang/String;)V

    .line 222
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$7;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v1, v0}, Lorg/zbus/broker/ha/TrackServer;->access$400(Lorg/zbus/broker/ha/TrackServer;Lorg/zbus/net/http/Message;)V

    return-void
.end method
