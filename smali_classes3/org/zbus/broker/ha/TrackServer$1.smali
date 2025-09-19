.class Lorg/zbus/broker/ha/TrackServer$1;
.super Ljava/lang/Object;
.source "TrackServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/TrackServer;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/broker/ha/TrackServer;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackServer;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$1;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 98
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$1;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$000(Lorg/zbus/broker/ha/TrackServer;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$1;->this$0:Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/broker/ha/TrackServer;->access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zbus/broker/ha/ServerEntryTable;->dump()V

    :cond_0
    return-void
.end method
