.class Lorg/zbus/broker/ha/TrackServer$3;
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

    .line 133
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$3;->this$0:Lorg/zbus/broker/ha/TrackServer;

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

    .line 133
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackServer$3;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackServer$3;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {p2}, Lorg/zbus/broker/ha/TrackServer;->access$000(Lorg/zbus/broker/ha/TrackServer;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 137
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "%s"

    invoke-virtual {p2, v1, v0}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    .line 142
    :cond_1
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$3;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/zbus/broker/ha/ServerEntryTable;->removeServer(Ljava/lang/String;)V

    const-string p2, "server_leave"

    .line 144
    invoke-virtual {p1, p2}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 145
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackServer$3;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {p2, p1}, Lorg/zbus/broker/ha/TrackServer;->access$400(Lorg/zbus/broker/ha/TrackServer;Lorg/zbus/net/http/Message;)V

    return-void
.end method
