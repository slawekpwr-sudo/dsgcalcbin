.class Lorg/zbus/broker/ha/TrackSub$5;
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

    .line 119
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$5;->this$0:Lorg/zbus/broker/ha/TrackSub;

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

    .line 119
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/TrackSub$5;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object p1

    .line 123
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackSub$5;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {p2}, Lorg/zbus/broker/ha/TrackSub;->access$500(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 124
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackSub$5;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {p2}, Lorg/zbus/broker/ha/TrackSub;->access$500(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;->onServerLeave(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
