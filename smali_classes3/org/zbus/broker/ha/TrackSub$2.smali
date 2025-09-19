.class Lorg/zbus/broker/ha/TrackSub$2;
.super Ljava/lang/Object;
.source "TrackSub.java"

# interfaces
.implements Lorg/zbus/net/Client$ConnectedHandler;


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

.field final synthetic val$address:Ljava/lang/String;

.field final synthetic val$client:Lorg/zbus/net/http/MessageClient;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackSub;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub$2;->this$0:Lorg/zbus/broker/ha/TrackSub;

    iput-object p2, p0, Lorg/zbus/broker/ha/TrackSub$2;->val$address:Ljava/lang/String;

    iput-object p3, p0, Lorg/zbus/broker/ha/TrackSub$2;->val$client:Lorg/zbus/net/http/MessageClient;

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

    .line 80
    invoke-static {}, Lorg/zbus/broker/ha/TrackSub;->access$100()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/zbus/broker/ha/TrackSub$2;->val$address:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "TrackServer(%s) connected"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 81
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$2;->this$0:Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackSub;->access$000(Lorg/zbus/broker/ha/TrackSub;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackSub$2;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub$2;->this$0:Lorg/zbus/broker/ha/TrackSub;

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackSub$2;->val$client:Lorg/zbus/net/http/MessageClient;

    invoke-static {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->access$200(Lorg/zbus/broker/ha/TrackSub;Lorg/zbus/net/http/MessageClient;)V

    return-void
.end method
