.class Lorg/zbus/mq/disk/DiskQueuePool$2;
.super Ljava/lang/Object;
.source "DiskQueuePool.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/disk/DiskQueuePool;->scanDir(Ljava/io/File;)V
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

    .line 108
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueuePool$2;->this$0:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 111
    invoke-static {p2}, Lorg/zbus/mq/disk/DiskQueueIndex;->isIndexFile(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
