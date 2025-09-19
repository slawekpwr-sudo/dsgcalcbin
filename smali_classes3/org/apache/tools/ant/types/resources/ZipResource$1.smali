.class Lorg/apache/tools/ant/types/resources/ZipResource$1;
.super Ljava/io/FilterInputStream;
.source "ZipResource.java"


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/types/resources/ZipResource;

.field private final synthetic val$z:Lorg/apache/tools/zip/ZipFile;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/types/resources/ZipResource;Ljava/io/InputStream;Lorg/apache/tools/zip/ZipFile;)V
    .locals 0

    .line 137
    invoke-direct {p0, p2}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ZipResource$1;->this$0:Lorg/apache/tools/ant/types/resources/ZipResource;

    iput-object p3, p0, Lorg/apache/tools/ant/types/resources/ZipResource$1;->val$z:Lorg/apache/tools/zip/ZipFile;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ZipResource$1;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ZipResource$1;->val$z:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipFile;->close()V

    return-void
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 144
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource$1;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 146
    throw v0
.end method
