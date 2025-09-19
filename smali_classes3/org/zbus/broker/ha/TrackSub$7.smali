.class Lorg/zbus/broker/ha/TrackSub$7;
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

    .line 145
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$7;->this$0:Lorg/zbus/broker/ha/TrackSub;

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

    .line 145
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackSub$7;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object p2

    .line 149
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object p1

    .line 150
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$7;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackSub;->access$700(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$7;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackSub;->access$700(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;->onEntryRemove(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
