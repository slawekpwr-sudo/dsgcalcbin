.class final Lorg/zbus/broker/ha/TrackServer$9;
.super Ljava/lang/Thread;
.source "TrackServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/broker/ha/TrackServer;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$server:Lorg/zbus/broker/ha/TrackServer;


# direct methods
.method constructor <init>(Lorg/zbus/broker/ha/TrackServer;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackServer$9;->val$server:Lorg/zbus/broker/ha/TrackServer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 289
    :try_start_0
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer$9;->val$server:Lorg/zbus/broker/ha/TrackServer;

    invoke-virtual {v0}, Lorg/zbus/broker/ha/TrackServer;->close()V

    .line 290
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const-string v1, "TrackServer shutdown completed"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 292
    invoke-static {}, Lorg/zbus/broker/ha/TrackServer;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
