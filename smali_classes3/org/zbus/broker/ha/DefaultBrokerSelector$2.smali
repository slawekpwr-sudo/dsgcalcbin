.class Lorg/zbus/broker/ha/DefaultBrokerSelector$2;
.super Ljava/lang/Object;
.source "DefaultBrokerSelector.java"

# interfaces
.implements Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/DefaultBrokerSelector;->subscribeNotification()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServerLeave(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$000(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->removeServer(Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$200(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 209
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$200(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/broker/Broker;

    if-nez v1, :cond_0

    .line 210
    monitor-exit v0

    return-void

    .line 211
    :cond_0
    invoke-static {}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v2

    const-string v3, "Destroy broker to(%s)"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-virtual {v2, v3, v4}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 212
    invoke-interface {v1}, Lorg/zbus/broker/Broker;->close()V

    .line 213
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
