.class public Lcom/yanhua/femv2/device/business/DeviceFileWriter;
.super Ljava/lang/Object;
.source "DeviceFileWriter.java"


# instance fields
.field public bFileData:Ljava/nio/ByteBuffer;

.field public bFileName:[B

.field private count:I

.field private index:I

.field private mFile:Ljava/io/RandomAccessFile;

.field public mFilePath:Ljava/lang/String;

.field public mFileSize:J

.field public mReadCount:I

.field public md5:[B

.field public percent:F

.field public showPercent:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    .line 58
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 59
    iput-wide v1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 60
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mReadCount:I

    return-void
.end method


# virtual methods
.method public fileMD5()[B
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method public finish()V
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    .line 103
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 105
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    :cond_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->count:I

    return v0
.end method

.method public getIndex()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->index:I

    return v0
.end method

.method public prepare()Z
    .locals 4

    const/4 v0, 0x0

    .line 67
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    .line 72
    :cond_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    .line 73
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    return v0
.end method

.method public read(I[BI)I
    .locals 6

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 86
    iget v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mReadCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mReadCount:I

    int-to-long v2, p1

    .line 88
    :try_start_0
    invoke-virtual {v0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    add-int/2addr p1, p3

    mul-int/lit8 p1, p1, 0x64

    int-to-long v2, p1

    .line 90
    iget-wide v4, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    div-long/2addr v2, v4

    long-to-float p1, v2

    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->percent:F

    .line 92
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFile:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, p2, v1, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    :cond_0
    return v1
.end method

.method public setCount(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->count:I

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->index:I

    return-void
.end method
