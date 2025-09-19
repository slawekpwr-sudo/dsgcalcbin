.class Lorg/zbus/broker/ha/TrackSub$1;
.super Ljava/lang/Object;
.source "TrackSub.java"

# interfaces
.implements Lorg/zbus/net/Client$DisconnectedHandler;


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

.field final synthetic val$client:Lorg/zbus/net/http/MessageClient;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackSub;Lorg/zbus/net/http/MessageClient;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$1;->this$0:Lorg/zbus/broker/ha/TrackSub;

    iput-object p2, p0, Lorg/zbus/broker/ha/TrackSub$1;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$1;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackSub;->access$000(Lorg/zbus/broker/ha/TrackSub;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackSub$1;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 73
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$1;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-virtual {v0}, Lorg/zbus/net/http/MessageClient;->ensureConnectedAsync()V

    return-void
.end method
