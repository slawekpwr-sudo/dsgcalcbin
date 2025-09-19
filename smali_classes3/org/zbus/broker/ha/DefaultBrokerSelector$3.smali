.class Lorg/zbus/broker/ha/DefaultBrokerSelector$3;
.super Ljava/lang/Object;
.source "DefaultBrokerSelector.java"

# interfaces
.implements Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;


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

    .line 217
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$3;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector$3;->this$0:Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->access$400(Lorg/zbus/broker/ha/DefaultBrokerSelector;Lorg/zbus/broker/ha/ServerEntry;)V

    return-void
.end method
