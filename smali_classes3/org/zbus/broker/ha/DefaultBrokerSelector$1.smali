.class Lorg/zbus/broker/ha/DefaultBrokerSelector$1;
.super Ljava/lang/Object;
.source "DefaultBrokerSelector.java"

# interfaces
.implements Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;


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

    .line 197
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$1;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServerJoin(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$1;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$000(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->isNewServer(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$1;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$100(Lorg/zbus/broker/ha/DefaultBrokerSelector;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
