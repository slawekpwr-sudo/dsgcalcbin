.class Lorg/apache/tools/ant/taskdefs/Replace$FileInput;
.super Ljava/lang/Object;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileInput"
.end annotation


# static fields
.field private static final BUFF_SIZE:I = 0x1000


# instance fields
.field private buffer:[C

.field private outputBuffer:Ljava/lang/StringBuffer;

.field private reader:Ljava/io/Reader;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    .line 315
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    const/16 v0, 0x1000

    new-array v0, v0, [C

    .line 316
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    .line 317
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 318
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    goto :goto_0

    .line 320
    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    :goto_0
    return-void
.end method


# virtual methods
.method close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method closeQuietly()V
    .locals 1

    .line 361
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    return-void
.end method

.method getOutputBuffer()Ljava/lang/StringBuffer;
    .locals 1

    .line 331
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method readChunk()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    invoke-virtual {v0, v1}, Ljava/io/Reader;->read([C)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 345
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    invoke-direct {v3, v4, v1, v0}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0
.end method
