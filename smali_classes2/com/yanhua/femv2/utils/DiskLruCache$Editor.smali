.class public final Lcom/yanhua/femv2/utils/DiskLruCache$Editor;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/utils/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Editor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/utils/DiskLruCache$Editor$FaultHidingOutputStream;
    }
.end annotation


# instance fields
.field private committed:Z

.field private final entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

.field private hasErrors:Z

.field final synthetic this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

.field private final written:[Z


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)V
    .locals 0

    .line 723
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 724
    iput-object p2, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    .line 725
    invoke-static {p2}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$600(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1800(Lcom/yanhua/femv2/utils/DiskLruCache;)I

    move-result p1

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->written:[Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Entry;Lcom/yanhua/femv2/utils/DiskLruCache$1;)V
    .locals 0

    .line 717
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;-><init>(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/utils/DiskLruCache$Editor;)Lcom/yanhua/femv2/utils/DiskLruCache$Entry;
    .locals 0

    .line 717
    iget-object p0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/utils/DiskLruCache$Editor;)[Z
    .locals 0

    .line 717
    iget-object p0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->written:[Z

    return-object p0
.end method

.method static synthetic access$2302(Lcom/yanhua/femv2/utils/DiskLruCache$Editor;Z)Z
    .locals 0

    .line 717
    iput-boolean p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->hasErrors:Z

    return p1
.end method


# virtual methods
.method public abort()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 825
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$2200(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Editor;Z)V

    return-void
.end method

.method public abortUnlessCommitted()V
    .locals 1

    .line 829
    iget-boolean v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->committed:Z

    if-nez v0, :cond_0

    .line 831
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->abort()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public commit()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 811
    iget-boolean v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->hasErrors:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 812
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    const/4 v2, 0x0

    invoke-static {v0, p0, v2}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$2200(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Editor;Z)V

    .line 813
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    iget-object v2, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-static {v2}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$1100(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/utils/DiskLruCache;->remove(Ljava/lang/String;)Z

    goto :goto_0

    .line 815
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v0, p0, v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$2200(Lcom/yanhua/femv2/utils/DiskLruCache;Lcom/yanhua/femv2/utils/DiskLruCache$Editor;Z)V

    .line 817
    :goto_0
    iput-boolean v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->committed:Z

    return-void
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 753
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->newInputStream(I)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 754
    invoke-static {p1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public newInputStream(I)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 733
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    monitor-enter v0

    .line 734
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$700(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Lcom/yanhua/femv2/utils/DiskLruCache$Editor;

    move-result-object v1

    if-ne v1, p0, :cond_1

    .line 737
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$600(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 738
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 741
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-virtual {v3, p1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    return-object v1

    .line 743
    :catch_0
    monitor-exit v0

    return-object v2

    .line 735
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 745
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public newOutputStream(I)Ljava/io/OutputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    .line 765
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1800(Lcom/yanhua/femv2/utils/DiskLruCache;)I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 770
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    monitor-enter v0

    .line 771
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$700(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Lcom/yanhua/femv2/utils/DiskLruCache$Editor;

    move-result-object v1

    if-ne v1, p0, :cond_1

    .line 774
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->access$600(Lcom/yanhua/femv2/utils/DiskLruCache$Entry;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 775
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->written:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p1

    .line 777
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->entry:Lcom/yanhua/femv2/utils/DiskLruCache$Entry;

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/utils/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 780
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 783
    :catch_0
    :try_start_2
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1900(Lcom/yanhua/femv2/utils/DiskLruCache;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 785
    :try_start_3
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 791
    :goto_0
    :try_start_4
    new-instance p1, Lcom/yanhua/femv2/utils/DiskLruCache$Editor$FaultHidingOutputStream;

    const/4 v2, 0x0

    invoke-direct {p1, p0, v1, v2}, Lcom/yanhua/femv2/utils/DiskLruCache$Editor$FaultHidingOutputStream;-><init>(Lcom/yanhua/femv2/utils/DiskLruCache$Editor;Ljava/io/OutputStream;Lcom/yanhua/femv2/utils/DiskLruCache$1;)V

    monitor-exit v0

    return-object p1

    .line 788
    :catch_1
    invoke-static {}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$2000()Ljava/io/OutputStream;

    move-result-object p1

    monitor-exit v0

    return-object p1

    .line 772
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 792
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1

    .line 766
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected index "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to be greater than 0 and less than the maximum value count of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    .line 768
    invoke-static {p1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1800(Lcom/yanhua/femv2/utils/DiskLruCache;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public set(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 799
    :try_start_0
    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/utils/DiskLruCache$Editor;->newOutputStream(I)Ljava/io/OutputStream;

    move-result-object p1

    sget-object v2, Lcom/yanhua/femv2/utils/Util;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 800
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 802
    invoke-static {v1}, Lcom/yanhua/femv2/utils/Util;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 803
    throw p1
.end method
