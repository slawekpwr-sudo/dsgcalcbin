.class public Lcom/yanhua/femv2/device/business/DeviceFileReader;
.super Ljava/lang/Object;
.source "DeviceFileReader.java"


# static fields
.field public static final LENGTH_ENCRYPT_TYPE:I = 0x2

.field public static final LENGTH_FILE_MD5:I = 0x10

.field public static final LENGTH_FILE_NAME:I = 0x20

.field public static final LENGTH_FILE_SIZE:I = 0x4

.field public static final LENGTH_FILE_TYPE:I = 0x2

.field public static final TAG:Ljava/lang/String; = "DeviceFileReader"


# instance fields
.field public bFileData:[B

.field public bFileName:[B

.field private count:I

.field private fileWriter:Ljava/io/RandomAccessFile;

.field private index:I

.field public mEncryptType:S

.field public mFileName:Ljava/lang/String;

.field public mFilePath:Ljava/lang/String;

.field public mFileSize:I

.field public mFileType:S

.field public md5:[B

.field public percent:F

.field public showPercent:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deleteFile()V
    .locals 3

    .line 135
    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 137
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteFile e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DeviceFileReader"

    invoke-static {v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public finish()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    .line 121
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->count:I

    return v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->index:I

    return v0
.end method

.method public prepare()Z
    .locals 3

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 60
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 65
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 68
    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 70
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 73
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 74
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v2, "rwd"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "prepare 78 e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DeviceFileReader"

    invoke-static {v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public setCount(I)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->count:I

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->index:I

    return-void
.end method

.method public write(I[BII)Z
    .locals 6

    const/4 v0, 0x1

    const-string v1, "DeviceFileReader"

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    if-ltz p3, :cond_3

    if-ltz p4, :cond_3

    add-int v3, p4, p3

    .line 95
    array-length v4, p2

    if-le v3, v4, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    if-nez v3, :cond_1

    if-nez p1, :cond_1

    .line 100
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 102
    :cond_1
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    if-eqz v3, :cond_2

    int-to-long v4, p1

    .line 104
    :try_start_0
    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 105
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->fileWriter:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, p2, p3, p4}, Ljava/io/RandomAccessFile;->write([BII)V

    add-int/2addr p1, p4

    sub-int/2addr p1, p3

    mul-int/lit8 p1, p1, 0x64

    .line 107
    iget p2, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    div-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->percent:F
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception p1

    .line 110
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "write 100 e: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    return v2

    .line 96
    :cond_3
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " write null return: offset"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",len "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p4, p3

    array-length p2, p2

    if-le p4, p2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method
