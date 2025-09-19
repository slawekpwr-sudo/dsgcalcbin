.class Lorg/zbus/broker/ha/TrackSub$3;
.super Ljava/lang/Object;
.source "TrackSub.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/TrackSub;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/broker/ha/TrackSub;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackSub;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$3;->this$0:Lorg/zbus/broker/ha/TrackSub;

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

    .line 87
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackSub$3;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-static {}, Lorg/zbus/broker/ha/TrackSub;->access$100()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "%s"

    invoke-virtual {v0, v4, v2}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 91
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    iget-object v2, p0, Lorg/zbus/broker/ha/TrackSub$3;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v2}, Lorg/zbus/broker/ha/TrackSub;->access$300(Lorg/zbus/broker/ha/TrackSub;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/net/http/Message$MessageHandler;

    if-eqz v2, :cond_0

    .line 95
    invoke-interface {v2, p1, p2}, Lorg/zbus/net/http/Message$MessageHandler;->handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    return-void

    .line 99
    :cond_0
    invoke-static {}, Lorg/zbus/broker/ha/TrackSub;->access$100()Lorg/zbus/kit/log/Logger;

    move-result-object p2

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v3

    aput-object p1, v2, v1

    const-string p1, "Missing handler for command(%s)\n%s"

    invoke-virtual {p2, p1, v2}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
