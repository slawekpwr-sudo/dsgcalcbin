.class Lorg/zbus/broker/ha/DefaultBrokerSelector$5;
.super Ljava/lang/Object;
.source "DefaultBrokerSelector.java"

# interfaces
.implements Lorg/zbus/broker/ha/TrackSub$PubAllHandler;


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

    .line 229
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPubAll(Lorg/zbus/broker/ha/ServerEntryTable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$002(Lorg/zbus/broker/ha/DefaultBrokerSelector;Lorg/zbus/broker/ha/ServerEntryTable;)Lorg/zbus/broker/ha/ServerEntryTable;

    .line 232
    iget-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$000(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable;->serverSet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 233
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v1, v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$100(Lorg/zbus/broker/ha/DefaultBrokerSelector;Ljava/lang/String;)V

    goto :goto_0

    .line 235
    :cond_0
    iget-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$500(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
