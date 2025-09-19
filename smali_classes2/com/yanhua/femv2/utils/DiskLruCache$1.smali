.class Lcom/yanhua/femv2/utils/DiskLruCache$1;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/utils/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DiskLruCache;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DiskLruCache;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lcom/yanhua/femv2/utils/DiskLruCache$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    monitor-enter v0

    .line 156
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$000(Lcom/yanhua/femv2/utils/DiskLruCache;)Ljava/io/Writer;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 157
    monitor-exit v0

    return-object v2

    .line 159
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$100(Lcom/yanhua/femv2/utils/DiskLruCache;)V

    .line 160
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$200(Lcom/yanhua/femv2/utils/DiskLruCache;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 161
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$300(Lcom/yanhua/femv2/utils/DiskLruCache;)V

    .line 162
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$1;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$402(Lcom/yanhua/femv2/utils/DiskLruCache;I)I

    .line 164
    :cond_1
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
