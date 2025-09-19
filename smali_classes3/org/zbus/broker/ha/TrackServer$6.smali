.class Lorg/zbus/broker/ha/TrackServer$6;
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

    .line 186
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$6;->this$0:Lorg/zbus/broker/ha/TrackServer;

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

    .line 186
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackServer$6;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$6;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$000(Lorg/zbus/broker/ha/TrackServer;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "%s"

    invoke-virtual {v0, p1, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 192
    :cond_0
    iget-object p1, p0, Lorg/zbus/broker/ha/TrackServer$6;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {p1}, Lorg/zbus/broker/ha/TrackServer;->access$500(Lorg/zbus/broker/ha/TrackServer;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    new-instance p1, Lorg/zbus/net/http/Message;

    invoke-direct {p1}, Lorg/zbus/net/http/Message;-><init>()V

    const/16 v0, 0xc8

    .line 195
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    const-string v0, "pub_all"

    .line 196
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 197
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$6;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zbus/broker/ha/ServerEntryTable;->pack()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 198
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
