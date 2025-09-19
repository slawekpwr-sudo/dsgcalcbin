.class Lorg/zbus/broker/ha/TrackServer$5;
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

    .line 174
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$5;->this$0:Lorg/zbus/broker/ha/TrackServer;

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

    .line 174
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackServer$5;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object p2

    .line 178
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer$5;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v1}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Lorg/zbus/broker/ha/ServerEntryTable;->removeServerEntry(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "entry_remove"

    .line 181
    invoke-virtual {p1, p2}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 182
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackServer$5;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {p2, p1}, Lorg/zbus/broker/ha/TrackServer;->access$400(Lorg/zbus/broker/ha/TrackServer;Lorg/zbus/net/http/Message;)V

    return-void
.end method
