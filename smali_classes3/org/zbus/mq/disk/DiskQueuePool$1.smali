.class Lorg/zbus/mq/disk/DiskQueuePool$1;
.super Ljava/lang/Object;
.source "DiskQueuePool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/disk/DiskQueuePool;-><init>(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/mq/disk/DiskQueuePool;


# direct methods
.method constructor <init>(Lorg/zbus/mq/disk/DiskQueuePool;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueuePool$1;->this$0:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 71
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool$1;->this$0:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-static {v0}, Lorg/zbus/mq/disk/DiskQueuePool;->access$000(Lorg/zbus/mq/disk/DiskQueuePool;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/disk/DiskQueue;

    .line 72
    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->sync()V

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool$1;->this$0:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-static {v0}, Lorg/zbus/mq/disk/DiskQueuePool;->access$100(Lorg/zbus/mq/disk/DiskQueuePool;)V

    return-void
.end method
