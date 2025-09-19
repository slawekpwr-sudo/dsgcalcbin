.class public Lorg/zbus/mq/disk/DiskQueueBlock;
.super Ljava/lang/Object;
.source "DiskQueueBlock.java"


# static fields
.field private static final BLOCK_FILE_SUFFIX:Ljava/lang/String; = ".blk"

.field private static final BLOCK_SIZE:I = 0x2000000

.field static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private final EOF:I

.field private blockFile:Ljava/io/RandomAccessFile;

.field private blockFilePath:Ljava/lang/String;

.field private byteBuffer:Ljava/nio/ByteBuffer;

.field private fileChannel:Ljava/nio/channels/FileChannel;

.field private index:Lorg/zbus/mq/disk/DiskQueueIndex;

.field private mappedBlock:Ljava/nio/MappedByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/disk/DiskQueueBlock;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/io/RandomAccessFile;Ljava/nio/channels/FileChannel;Ljava/nio/ByteBuffer;Ljava/nio/MappedByteBuffer;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->EOF:I

    .line 32
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFilePath:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    .line 34
    iput-object p3, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFile:Ljava/io/RandomAccessFile;

    .line 35
    iput-object p4, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 36
    iput-object p5, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    .line 37
    iput-object p6, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/lang/String;)V
    .locals 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->EOF:I

    .line 41
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    .line 42
    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFilePath:Ljava/lang/String;

    .line 44
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 45
    new-instance p2, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {p2, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFile:Ljava/io/RandomAccessFile;

    .line 46
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 47
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->fileChannel:Ljava/nio/channels/FileChannel;

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    const-wide/32 v4, 0x2000000

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    .line 48
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->load()Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 50
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method static synthetic access$000(Lorg/zbus/mq/disk/DiskQueueBlock;)Ljava/nio/MappedByteBuffer;
    .locals 0

    .line 16
    iget-object p0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    return-object p0
.end method

.method public static formatBlockFilePath(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, p2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, p2, p1

    const/4 p0, 0x2

    const-string p1, ".blk"

    aput-object p1, p2, p0

    const-string p0, "%s_%d%s"

    invoke-static {p0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 135
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    if-nez v0, :cond_0

    return-void

    .line 138
    :cond_0
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueueBlock;->sync()V

    .line 139
    new-instance v0, Lorg/zbus/mq/disk/DiskQueueBlock$1;

    invoke-direct {v0, p0}, Lorg/zbus/mq/disk/DiskQueueBlock$1;-><init>(Lorg/zbus/mq/disk/DiskQueueBlock;)V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 153
    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    .line 154
    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    .line 155
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->fileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 156
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 158
    sget-object v1, Lorg/zbus/mq/disk/DiskQueueBlock;->log:Lorg/zbus/kit/log/Logger;

    const-string v2, "close fqueue block file failed"

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public duplicate()Lorg/zbus/mq/disk/DiskQueueBlock;
    .locals 8

    .line 55
    new-instance v7, Lorg/zbus/mq/disk/DiskQueueBlock;

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFilePath:Ljava/lang/String;

    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFile:Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->fileChannel:Ljava/nio/channels/FileChannel;

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    .line 56
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-object v6, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/zbus/mq/disk/DiskQueueBlock;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/io/RandomAccessFile;Ljava/nio/channels/FileChannel;Ljava/nio/ByteBuffer;Ljava/nio/MappedByteBuffer;)V

    return-object v7
.end method

.method public eof()Z
    .locals 2

    .line 79
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadPosition()I

    move-result v0

    if-lez v0, :cond_0

    .line 80
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getBlockFilePath()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->blockFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public isSpaceAvailable(I)Z
    .locals 1

    add-int/lit8 p1, p1, 0x4

    .line 74
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWritePosition()I

    move-result v0

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x4

    const/high16 v0, 0x2000000

    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public putEOF()V
    .locals 2

    .line 68
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWritePosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 69
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public read()[B
    .locals 5

    .line 108
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v0

    .line 109
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadPosition()I

    move-result v1

    .line 110
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v2

    .line 111
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWritePosition()I

    move-result v3

    const/4 v4, 0x0

    if-ne v0, v2, :cond_0

    if-lt v1, v3, :cond_0

    return-object v4

    .line 115
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 116
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    if-gtz v0, :cond_1

    return-object v4

    .line 120
    :cond_1
    new-array v0, v0, [B

    .line 121
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 122
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    array-length v3, v0

    add-int/2addr v1, v3

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {v2, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadPosition(I)V

    .line 123
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadCounter()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadCounter(I)V

    return-object v0
.end method

.method public sync()V
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->mappedBlock:Ljava/nio/MappedByteBuffer;

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0}, Ljava/nio/MappedByteBuffer;->force()Ljava/nio/MappedByteBuffer;

    :cond_0
    return-void
.end method

.method public write([B)I
    .locals 4

    .line 84
    array-length v0, p1

    add-int/lit8 v1, v0, 0x4

    .line 86
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWritePosition()I

    move-result v2

    .line 87
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 88
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 89
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 90
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    add-int/2addr v2, v1

    invoke-virtual {p1, v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWritePosition(I)V

    .line 91
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteCounter()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteCounter(I)V

    return v1
.end method

.method public write([BII)I
    .locals 3

    add-int/lit8 v0, p3, 0x4

    .line 97
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWritePosition()I

    move-result v1

    .line 98
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 99
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 100
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 101
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWritePosition(I)V

    .line 102
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueBlock;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteCounter()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteCounter(I)V

    return v0
.end method
