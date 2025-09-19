.class Lorg/zbus/rpc/direct/Service$1;
.super Ljava/lang/Object;
.source "Service.java"

# interfaces
.implements Lorg/zbus/net/Client$ConnectedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/rpc/direct/Service;->setupTracker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/rpc/direct/Service;


# direct methods
.method constructor <init>(Lorg/zbus/rpc/direct/Service;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-static {v0}, Lorg/zbus/rpc/direct/Service;->access$100(Lorg/zbus/rpc/direct/Service;)Lorg/zbus/broker/ha/TrackPub;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-static {v1}, Lorg/zbus/rpc/direct/Service;->access$000(Lorg/zbus/rpc/direct/Service;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackPub;->pubServerJoin(Ljava/lang/String;)V

    .line 87
    new-instance v0, Lorg/zbus/broker/ha/ServerEntry;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntry;-><init>()V

    .line 88
    iget-object v1, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-static {v1}, Lorg/zbus/rpc/direct/Service;->access$200(Lorg/zbus/rpc/direct/Service;)Lorg/zbus/rpc/direct/ServiceConfig;

    move-result-object v1

    iget-object v1, v1, Lorg/zbus/rpc/direct/ServiceConfig;->entryId:Ljava/lang/String;

    iput-object v1, v0, Lorg/zbus/broker/ha/ServerEntry;->entryId:Ljava/lang/String;

    .line 89
    iget-object v1, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-static {v1}, Lorg/zbus/rpc/direct/Service;->access$000(Lorg/zbus/rpc/direct/Service;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lorg/zbus/broker/ha/ServerEntry;->lastUpdateTime:J

    const/16 v1, 0x8

    .line 91
    iput v1, v0, Lorg/zbus/broker/ha/ServerEntry;->mode:I

    .line 93
    iget-object v1, p0, Lorg/zbus/rpc/direct/Service$1;->this$0:Lorg/zbus/rpc/direct/Service;

    invoke-static {v1}, Lorg/zbus/rpc/direct/Service;->access$100(Lorg/zbus/rpc/direct/Service;)Lorg/zbus/broker/ha/TrackPub;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/zbus/broker/ha/TrackPub;->pubEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V

    return-void
.end method
