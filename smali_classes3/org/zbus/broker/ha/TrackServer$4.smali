.class Lorg/zbus/broker/ha/TrackServer$4;
.super Ljava/lang/Object;
.source "TrackServer.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/ha/TrackServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/broker/ha/TrackServer;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackServer;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackServer$4;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$000(Lorg/zbus/broker/ha/TrackServer;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 153
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "%s"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/zbus/broker/ha/ServerEntry;->unpack(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntry;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v1}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/zbus/broker/ha/ServerEntryTable;->isNewServer(Lorg/zbus/broker/ha/ServerEntry;)Z

    move-result v1

    .line 164
    iget-object v2, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v2}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/zbus/broker/ha/ServerEntryTable;->updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V

    if-eqz v1, :cond_1

    .line 166
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    iget-object v0, v0, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-static {v1, v0, p2}, Lorg/zbus/broker/ha/TrackServer;->access$300(Lorg/zbus/broker/ha/TrackServer;Ljava/lang/String;Lorg/zbus/net/Session;)V

    :cond_1
    const-string p2, "entry_update"

    .line 169
    invoke-virtual {p1, p2}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 170
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackServer$4;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {p2, p1}, Lorg/zbus/broker/ha/TrackServer;->access$400(Lorg/zbus/broker/ha/TrackServer;Lorg/zbus/net/http/Message;)V

    return-void

    :catch_0
    move-exception p1

    .line 159
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
