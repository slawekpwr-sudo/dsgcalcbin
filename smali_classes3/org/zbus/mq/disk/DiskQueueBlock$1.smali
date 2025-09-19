.class Lorg/zbus/mq/disk/DiskQueueBlock$1;
.super Ljava/lang/Object;
.source "DiskQueueBlock.java"

# interfaces
.implements Ljava/security/PrivilegedAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/disk/DiskQueueBlock;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/security/PrivilegedAction<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/mq/disk/DiskQueueBlock;


# direct methods
.method constructor <init>(Lorg/zbus/mq/disk/DiskQueueBlock;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock$1;->this$0:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 4

    .line 143
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock$1;->this$0:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-static {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->access$000(Lorg/zbus/mq/disk/DiskQueueBlock;)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "cleaner"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 144
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 145
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock$1;->this$0:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-static {v1}, Lorg/zbus/mq/disk/DiskQueueBlock;->access$000(Lorg/zbus/mq/disk/DiskQueueBlock;)Ljava/nio/MappedByteBuffer;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/misc/Cleaner;

    .line 146
    invoke-virtual {v0}, Lsun/misc/Cleaner;->clean()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 148
    sget-object v1, Lorg/zbus/mq/disk/DiskQueueBlock;->log:Lorg/zbus/kit/log/Logger;

    const-string v2, "close fqueue block file failed"

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
