.class Lorg/zbus/broker/ha/TrackSub$6;
.super Ljava/lang/Object;
.source "TrackSub.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/TrackSub;->initDefaultHandlers()V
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

    .line 129
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$6;->this$0:Lorg/zbus/broker/ha/TrackSub;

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

    .line 129
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackSub$6;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    :try_start_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zbus/broker/ha/ServerEntry;->unpack(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntry;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackSub$6;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {p2}, Lorg/zbus/broker/ha/TrackSub;->access$600(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 140
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackSub$6;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {p2}, Lorg/zbus/broker/ha/TrackSub;->access$600(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;->onEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 136
    invoke-static {}, Lorg/zbus/broker/ha/TrackSub;->access$100()Lorg/zbus/kit/log/Logger;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
