.class public Lorg/zbus/mq/disk/DiskQueueIndex;
.super Ljava/lang/Object;
.source "DiskQueueIndex.java"


# static fields
.field private static final EXT_ITEM_CNT:I = 0x4

.field private static final EXT_ITEM_SIZE:I = 0x100

.field private static final EXT_OFFSET:I = 0x20

.field private static final FLAG_OFFSET:I = 0x4

.field private static final INDEX_FILE_SUFFIX:Ljava/lang/String; = ".idx"

.field private static final INDEX_SIZE:I = 0x420

.field private static final MAGIC:Ljava/lang/String; = "v100"

.field private static final READ_CNT_OFFSET:I = 0x10

.field private static final READ_NUM_OFFSET:I = 0x8

.field private static final READ_POS_OFFSET:I = 0xc

.field private static final WRITE_CNT_OFFSET:I = 0x1c

.field private static final WRITE_NUM_OFFSET:I = 0x14

.field private static final WRITE_POS_OFFSET:I = 0x18

.field static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private extentions:[Ljava/lang/String;

.field private fileChannel:Ljava/nio/channels/FileChannel;

.field private flag:I

.field private indexFile:Ljava/io/RandomAccessFile;

.field private volatile readCounter:I

.field private readIndex:Ljava/nio/MappedByteBuffer;

.field private volatile readNum:I

.field private volatile readPosition:I

.field private volatile writeCounter:I

.field private writeIndex:Ljava/nio/MappedByteBuffer;

.field private volatile writeNum:I

.field private volatile writePosition:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/disk/DiskQueueIndex;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 10

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    .line 32
    iput-object v1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->extentions:[Ljava/lang/String;

    .line 52
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "rw"

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    .line 55
    :try_start_1
    new-instance p1, Ljava/io/RandomAccessFile;

    invoke-direct {p1, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    new-array p1, v0, [B

    .line 57
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, p1, v3, v0}, Ljava/io/RandomAccessFile;->read([BII)I

    const-string v0, "v100"

    .line 58
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 61
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x420

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    .line 63
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 64
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 65
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    sub-long/2addr v2, v0

    long-to-int v0, v2

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 68
    :cond_0
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    const-wide/16 v0, 0x4

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 69
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->flag:I

    .line 70
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readNum:I

    .line 71
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readPosition:I

    .line 72
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readCounter:I

    .line 73
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeNum:I

    .line 74
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writePosition:I

    .line 75
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeCounter:I

    .line 77
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueueIndex;->readExt()V

    .line 79
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 80
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->fileChannel:Ljava/nio/channels/FileChannel;

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x420

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    .line 81
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->load()Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    .line 82
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    check-cast p1, Ljava/nio/MappedByteBuffer;

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    goto :goto_0

    .line 59
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "version mismatch"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 84
    :cond_2
    new-instance p1, Ljava/io/RandomAccessFile;

    invoke-direct {p1, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    .line 85
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 86
    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->fileChannel:Ljava/nio/channels/FileChannel;

    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x420

    invoke-virtual/range {v4 .. v9}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    .line 87
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    check-cast p1, Ljava/nio/MappedByteBuffer;

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    .line 88
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueueIndex;->putMagic()V

    .line 89
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putFlag(I)V

    .line 90
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadNum(I)V

    .line 91
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadPosition(I)V

    .line 92
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadCounter(I)V

    .line 93
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteNum(I)V

    .line 94
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWritePosition(I)V

    .line 95
    invoke-virtual {p0, v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteCounter(I)V

    .line 97
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueueIndex;->initExt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 100
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method static synthetic access$000(Lorg/zbus/mq/disk/DiskQueueIndex;)Ljava/nio/MappedByteBuffer;
    .locals 0

    .line 15
    iget-object p0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    return-object p0
.end method

.method public static formatIndexFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, p1, v1

    const/4 p0, 0x1

    const-string v1, ".idx"

    aput-object v1, p1, p0

    const-string p0, "%s%s"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static indexFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    const-string v1, ".idx"

    aput-object v1, v0, p0

    const-string p0, "%s%s"

    .line 118
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initExt()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    const/4 v1, 0x0

    .line 198
    invoke-virtual {p0, v0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putExt(ILjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static isIndexFile(Ljava/lang/String;)Z
    .locals 1

    const-string v0, ".idx"

    .line 105
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static parseQueueName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 109
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private readExt()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 203
    invoke-direct {p0, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->readExtByIndex(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private readExtByIndex(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    const/4 v0, 0x4

    if-ge p1, v0, :cond_2

    .line 211
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    mul-int/lit16 v1, p1, 0x100

    add-int/lit8 v1, v1, 0x20

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 212
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v0

    if-gtz v0, :cond_0

    .line 214
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->extentions:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    return-void

    :cond_0
    const/16 v1, 0xff

    if-gt v0, v1, :cond_1

    .line 220
    new-array v1, v0, [B

    .line 221
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Ljava/io/RandomAccessFile;->read([BII)I

    .line 222
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->extentions:[Ljava/lang/String;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    aput-object v2, v0, p1

    return-void

    .line 218
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "lenght of ext1 invalid, too long"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 209
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "idx invalid"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 269
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    if-nez v0, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueueIndex;->sync()V

    .line 273
    new-instance v0, Lorg/zbus/mq/disk/DiskQueueIndex$1;

    invoke-direct {v0, p0}, Lorg/zbus/mq/disk/DiskQueueIndex$1;-><init>(Lorg/zbus/mq/disk/DiskQueueIndex;)V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 287
    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    .line 288
    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    .line 289
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->fileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 290
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 292
    sget-object v1, Lorg/zbus/mq/disk/DiskQueueIndex;->log:Lorg/zbus/kit/log/Logger;

    const-string v2, "close fqueue index file failed"

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public getExt(I)Ljava/lang/String;
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    .line 248
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->extentions:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1

    .line 246
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "idx invalid"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getFlag()I
    .locals 1

    .line 122
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->flag:I

    return v0
.end method

.method public getReadCounter()I
    .locals 1

    .line 134
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readCounter:I

    return v0
.end method

.method public getReadNum()I
    .locals 1

    .line 126
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readNum:I

    return v0
.end method

.method public getReadPosition()I
    .locals 1

    .line 130
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readPosition:I

    return v0
.end method

.method public getWriteCounter()I
    .locals 1

    .line 146
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeCounter:I

    return v0
.end method

.method public getWriteNum()I
    .locals 1

    .line 138
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeNum:I

    return v0
.end method

.method public getWritePosition()I
    .locals 1

    .line 142
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writePosition:I

    return v0
.end method

.method public putExt(ILjava/lang/String;)V
    .locals 1

    if-ltz p1, :cond_2

    const/4 v0, 0x4

    if-ge p1, v0, :cond_2

    .line 230
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->extentions:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 231
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    mul-int/lit16 p1, p1, 0x100

    add-int/lit8 p1, p1, 0x20

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    if-nez p2, :cond_0

    .line 233
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/nio/MappedByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void

    .line 236
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0xff

    if-gt p1, v0, :cond_1

    .line 239
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/MappedByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 240
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/MappedByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void

    .line 237
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " too long"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 228
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "idx invalid"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public putFlag(I)V
    .locals 2

    .line 155
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 156
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 157
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->flag:I

    return-void
.end method

.method public putMagic()V
    .locals 2

    .line 150
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 151
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const-string v1, "v100"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public putReadCounter(I)V
    .locals 2

    .line 191
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 192
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 193
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readCounter:I

    return-void
.end method

.method public putReadNum(I)V
    .locals 2

    .line 179
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 180
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 181
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readNum:I

    return-void
.end method

.method public putReadPosition(I)V
    .locals 2

    .line 185
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 186
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 187
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readPosition:I

    return-void
.end method

.method public putWriteCounter(I)V
    .locals 2

    .line 173
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0x1c

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 174
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 175
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeCounter:I

    return-void
.end method

.method public putWriteNum(I)V
    .locals 2

    .line 167
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 168
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 169
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeNum:I

    return-void
.end method

.method public putWritePosition(I)V
    .locals 2

    .line 161
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 162
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 163
    iput p1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writePosition:I

    return-void
.end method

.method public reset()V
    .locals 3

    .line 252
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeCounter:I

    iget v1, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readCounter:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 253
    invoke-virtual {p0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadCounter(I)V

    .line 254
    invoke-virtual {p0, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteCounter(I)V

    if-nez v0, :cond_0

    .line 255
    iget v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->readNum:I

    iget v2, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeNum:I

    if-ne v0, v2, :cond_0

    .line 256
    invoke-virtual {p0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadPosition(I)V

    .line 257
    invoke-virtual {p0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWritePosition(I)V

    :cond_0
    return-void
.end method

.method public sync()V
    .locals 1

    .line 262
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueueIndex;->writeIndex:Ljava/nio/MappedByteBuffer;

    if-eqz v0, :cond_0

    .line 263
    invoke-virtual {v0}, Ljava/nio/MappedByteBuffer;->force()Ljava/nio/MappedByteBuffer;

    :cond_0
    return-void
.end method
