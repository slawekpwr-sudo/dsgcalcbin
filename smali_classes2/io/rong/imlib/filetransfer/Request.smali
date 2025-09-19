.class public abstract Lio/rong/imlib/filetransfer/Request;
.super Ljava/lang/Object;
.source "Request.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private conn:Ljava/net/HttpURLConnection;

.field protected connTimeout:I

.field protected fileName:Ljava/lang/String;

.field protected finished:I

.field protected info:Lio/rong/imlib/model/FileInfo;

.field protected listener:Lio/rong/imlib/filetransfer/OnProgressListener;

.field protected messageId:I

.field protected method:Ljava/lang/String;

.field protected mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field protected pausedPath:Ljava/lang/String;

.field protected readTimeout:I

.field protected requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

.field protected serverIp:Ljava/lang/String;

.field protected tag:Ljava/lang/Object;

.field protected terminated:Z

.field protected token:Ljava/lang/String;

.field protected url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lio/rong/imlib/filetransfer/Request;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    .line 53
    iget v0, p1, Lio/rong/imlib/filetransfer/Configuration;->connectTimeout:I

    iput v0, p0, Lio/rong/imlib/filetransfer/Request;->connTimeout:I

    .line 54
    iget p1, p1, Lio/rong/imlib/filetransfer/Configuration;->readTimeout:I

    iput p1, p0, Lio/rong/imlib/filetransfer/Request;->readTimeout:I

    .line 55
    iput-object p2, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-void
.end method

.method public constructor <init>(Lio/rong/imlib/model/FileInfo;Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;Ljava/lang/String;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    .line 59
    iput-object p4, p0, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    .line 60
    invoke-direct {p0, p1}, Lio/rong/imlib/filetransfer/Request;->setFileInfo(Lio/rong/imlib/model/FileInfo;)V

    .line 61
    iget p1, p2, Lio/rong/imlib/filetransfer/Configuration;->connectTimeout:I

    iput p1, p0, Lio/rong/imlib/filetransfer/Request;->connTimeout:I

    .line 62
    iget p1, p2, Lio/rong/imlib/filetransfer/Configuration;->readTimeout:I

    iput p1, p0, Lio/rong/imlib/filetransfer/Request;->readTimeout:I

    .line 63
    iput-object p3, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-void
.end method

.method private createConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 450
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    sget-object v0, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https for file transfer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 453
    invoke-static {}, Lio/rong/common/SSLUtils;->getSSLContext()Ljavax/net/ssl/SSLContext;

    move-result-object p1

    .line 454
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 455
    invoke-virtual {p1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_0

    .line 458
    :cond_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 459
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/net/HttpURLConnection;

    :goto_0
    return-object v0
.end method

.method private downloadInMultiSlice(JILjava/io/RandomAccessFile;)V
    .locals 19

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p4

    .line 223
    :goto_0
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v5

    cmp-long v0, v2, v5

    if-gez v0, :cond_e

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 226
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v8, v1, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    invoke-direct {v0, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 228
    :try_start_1
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0xbb8

    .line 229
    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    move/from16 v5, p3

    int-to-long v9, v5

    add-long/2addr v9, v2

    .line 232
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v11

    const-wide/16 v13, 0x1

    cmp-long v0, v9, v11

    if-ltz v0, :cond_0

    .line 233
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v9

    :cond_0
    sub-long/2addr v9, v13

    const-string v0, "Range"

    .line 237
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    new-instance v0, Ljava/io/File;

    iget-object v11, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v11}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 240
    new-instance v11, Ljava/io/RandomAccessFile;

    const-string v12, "rwd"

    invoke-direct {v11, v0, v12}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 242
    :try_start_2
    invoke-virtual {v11, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 243
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0xc8

    if-lt v0, v4, :cond_6

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0x12c

    if-lt v0, v4, :cond_1

    goto/16 :goto_3

    .line 246
    :cond_1
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0xce

    if-ne v0, v4, :cond_7

    .line 247
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 251
    iget-object v12, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v12}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v15

    .line 252
    iget-object v12, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v12}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v17

    const/4 v12, 0x0

    .line 257
    :goto_1
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v13

    const/4 v14, -0x1

    if-eq v13, v14, :cond_7

    .line 259
    invoke-virtual {v11, v4, v7, v13}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v13, v13

    add-long/2addr v2, v13

    .line 261
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6, v2, v3}, Lio/rong/imlib/model/FileInfo;->setFinished(J)V

    add-long v17, v17, v13

    const-wide/16 v13, 0x2710

    mul-long v13, v13, v17

    .line 264
    div-long/2addr v13, v15

    long-to-int v6, v13

    if-ge v12, v6, :cond_2

    move v12, v6

    .line 268
    :cond_2
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v6, v12}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    .line 271
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v6

    const/4 v13, 0x1

    if-nez v6, :cond_5

    .line 278
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/FileInfo;->isStop()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 279
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0, v7}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 280
    invoke-direct/range {p0 .. p0}, Lio/rong/imlib/filetransfer/Request;->getSaveJsonString()Ljava/lang/String;

    move-result-object v0

    .line 281
    iget-object v2, v1, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {v0, v2}, Lio/rong/common/FileUtils;->saveFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v0

    iget-object v2, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v2

    invoke-virtual {v0, v2, v7}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_3

    .line 302
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 308
    :cond_3
    :try_start_3
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 311
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void

    .line 285
    :cond_4
    :try_start_4
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6, v13}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 286
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/FileInfo;->setStop(Z)V

    .line 287
    invoke-direct/range {p0 .. p0}, Lio/rong/imlib/filetransfer/Request;->getSaveJsonString()Ljava/lang/String;

    move-result-object v6

    .line 288
    iget-object v14, v1, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {v6, v14}, Lio/rong/common/FileUtils;->saveFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v6

    iget-object v14, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v14}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v14

    invoke-virtual {v6, v14, v13}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    goto :goto_1

    .line 272
    :cond_5
    sget-object v0, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendRequest post terminated.tag:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iput-boolean v13, v1, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    .line 274
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object v2, v1, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-interface {v0, v2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onCanceled(Ljava/lang/Object;)V

    .line 275
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    .line 244
    :cond_6
    :goto_3
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 v4, 0x7532

    invoke-interface {v0, v4}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V

    .line 245
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v0

    iget-object v4, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v4}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v4

    invoke-virtual {v0, v4, v7}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_7
    if-eqz v8, :cond_8

    .line 302
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 308
    :cond_8
    :try_start_5
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v4, v0

    .line 311
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 315
    :goto_4
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v12

    const-wide/16 v14, 0x1

    sub-long/2addr v12, v14

    cmp-long v0, v9, v12

    if-nez v0, :cond_9

    .line 316
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0, v7}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 317
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object v4, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v4}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lio/rong/imlib/filetransfer/RequestCallBack;->onComplete(Ljava/lang/String;)V

    .line 318
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/common/FileUtils;->removeFile(Ljava/lang/String;)V

    .line 319
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v0

    iget-object v4, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v4}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v4

    invoke-virtual {v0, v4}, Lio/rong/imlib/filetransfer/FileTransferClient;->removeFromFileDownloadMap(I)V

    :cond_9
    move-object v4, v11

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_6

    :catch_2
    move-exception v0

    move-object v5, v8

    move-object v4, v11

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v11, v4

    goto :goto_6

    :catch_3
    move-exception v0

    move-object v5, v8

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object v11, v4

    move-object v8, v5

    goto :goto_6

    :catch_4
    move-exception v0

    .line 294
    :goto_5
    :try_start_6
    iget-boolean v2, v1, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    if-nez v2, :cond_a

    .line 295
    iget-object v2, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 v3, 0x7532

    invoke-interface {v2, v3}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V

    .line 296
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v3}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v3

    invoke-virtual {v2, v3, v7}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    .line 298
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v5, :cond_b

    .line 302
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b
    if-eqz v4, :cond_e

    .line 308
    :try_start_7
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_8

    :catch_5
    move-exception v0

    move-object v2, v0

    .line 311
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_8

    :goto_6
    if-eqz v8, :cond_c

    .line 302
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_c
    if-eqz v11, :cond_d

    .line 308
    :try_start_8
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_7

    :catch_6
    move-exception v0

    move-object v3, v0

    .line 311
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 312
    :cond_d
    :goto_7
    throw v2

    :cond_e
    :goto_8
    return-void
.end method

.method private downloadInOnceSlice(JLjava/io/RandomAccessFile;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    new-instance p3, Ljava/net/URL;

    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    invoke-direct {p3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 326
    invoke-virtual {p3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p3

    check-cast p3, Ljava/net/HttpURLConnection;

    iput-object p3, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    .line 327
    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 328
    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const/16 v0, 0xbb8

    invoke-virtual {p3, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 331
    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v1}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Range"

    invoke-virtual {p3, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    new-instance p3, Ljava/io/File;

    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 334
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rwd"

    invoke-direct {v0, p3, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 336
    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 337
    iget p1, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    int-to-long p1, p1

    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p3}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v1

    add-long/2addr p1, v1

    long-to-int p2, p1

    iput p2, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    .line 339
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/4 p2, 0x0

    const/16 p3, 0xc8

    if-lt p1, p3, :cond_5

    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p3, 0x12c

    if-lt p1, p3, :cond_0

    goto/16 :goto_1

    .line 342
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p3, 0xce

    if-ne p1, p3, :cond_6

    .line 343
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    const/16 p3, 0x1000

    new-array p3, p3, [B

    .line 347
    iget-object v1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v1}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v1

    .line 348
    iget-object v3, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v3}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 353
    :goto_0
    invoke-virtual {p1, p3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_4

    .line 355
    invoke-virtual {v0, p3, p2, v6}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 356
    iget v7, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    add-int/2addr v7, v6

    iput v7, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    .line 357
    iget-object v7, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    iget v8, p0, Lio/rong/imlib/filetransfer/Request;->finished:I

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Lio/rong/imlib/model/FileInfo;->setFinished(J)V

    int-to-long v6, v6

    add-long/2addr v3, v6

    const-wide/16 v6, 0x2710

    mul-long v6, v6, v3

    .line 359
    div-long/2addr v6, v1

    long-to-int v7, v6

    if-ge v5, v7, :cond_1

    .line 362
    iget-object v5, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v5, v7}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    move v5, v7

    .line 365
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_3

    .line 372
    iget-object v6, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/FileInfo;->isStop()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 373
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 374
    invoke-direct {p0}, Lio/rong/imlib/filetransfer/Request;->getSaveJsonString()Ljava/lang/String;

    move-result-object p1

    .line 375
    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {p1, p3}, Lio/rong/common/FileUtils;->saveFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object p1

    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p3}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result p3

    invoke-virtual {p1, p3, p2}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    return-void

    .line 379
    :cond_2
    iget-object v6, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 380
    iget-object v6, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v6, p2}, Lio/rong/imlib/model/FileInfo;->setStop(Z)V

    .line 381
    invoke-direct {p0}, Lio/rong/imlib/filetransfer/Request;->getSaveJsonString()Ljava/lang/String;

    move-result-object v6

    .line 382
    iget-object v8, p0, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {v6, v8}, Lio/rong/common/FileUtils;->saveFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v6

    iget-object v8, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v8}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v8

    invoke-virtual {v6, v8, v7}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    goto :goto_0

    .line 366
    :cond_3
    sget-object p1, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "sendRequest post terminated.tag:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iput-boolean v7, p0, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    .line 368
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-interface {p1, p2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onCanceled(Ljava/lang/Object;)V

    .line 369
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    throw p1

    .line 387
    :cond_4
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 388
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p2}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onComplete(Ljava/lang/String;)V

    .line 389
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {p1}, Lio/rong/common/FileUtils;->removeFile(Ljava/lang/String;)V

    .line 390
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p2}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result p2

    invoke-virtual {p1, p2}, Lio/rong/imlib/filetransfer/FileTransferClient;->removeFromFileDownloadMap(I)V

    goto :goto_2

    .line 340
    :cond_5
    :goto_1
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 p3, 0x7532

    invoke-interface {p1, p3}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V

    .line 341
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object p1

    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p3}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result p3

    invoke-virtual {p1, p3, p2}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    :cond_6
    :goto_2
    return-void
.end method

.method private getFileInfoFromJsonString(Ljava/lang/String;)Lio/rong/imlib/model/FileInfo;
    .locals 4

    .line 484
    new-instance v0, Lio/rong/imlib/model/FileInfo;

    invoke-direct {v0}, Lio/rong/imlib/model/FileInfo;-><init>()V

    .line 486
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "filename"

    .line 487
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setFileName(Ljava/lang/String;)V

    const-string p1, "url"

    .line 488
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setUrl(Ljava/lang/String;)V

    const-string p1, "length"

    .line 489
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/model/FileInfo;->setLength(J)V

    const-string p1, "finish"

    .line 490
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/model/FileInfo;->setFinished(J)V

    const-string p1, "isStop"

    const/4 v2, 0x0

    .line 491
    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setStop(Z)V

    const-string p1, "isDownLoading"

    .line 492
    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 494
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private getLength()V
    .locals 7

    const/4 v0, 0x0

    .line 526
    :try_start_0
    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 527
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v0, "GET"

    .line 528
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0xbb8

    .line 529
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const-wide/16 v2, -0x1

    .line 531
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0xc8

    if-ne v0, v4, :cond_0

    const-string v0, "Content-Length"

    .line 533
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_0
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_2

    if-eqz v1, :cond_1

    .line 546
    :try_start_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 549
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void

    .line 539
    :cond_2
    :try_start_3
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/model/FileInfo;->setLength(J)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_3

    .line 546
    :try_start_4
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    goto :goto_3

    :catch_2
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 541
    :goto_1
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v1, :cond_3

    .line 546
    :try_start_6
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 549
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return-void

    :catchall_1
    move-exception v0

    :goto_3
    if-eqz v1, :cond_4

    .line 546
    :try_start_7
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_4

    :catch_4
    move-exception v1

    .line 549
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 550
    :cond_4
    :goto_4
    throw v0
.end method

.method private getSaveJsonString()Ljava/lang/String;
    .locals 4

    .line 465
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "filename"

    .line 467
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "url"

    .line 468
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "length"

    .line 469
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "finish"

    .line 470
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "isStop"

    .line 471
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->isStop()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "isDownLoading"

    .line 472
    iget-object v2, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/FileInfo;->isDownLoading()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 474
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 477
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sendRequestNotSupportResumeTransfer(Ljava/io/BufferedInputStream;Ljava/io/ByteArrayOutputStream;Ljava/io/DataOutputStream;Ljava/io/FileInputStream;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 396
    new-instance p1, Ljava/net/URL;

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 397
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    .line 398
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 399
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    iget-object p3, p0, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 400
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 401
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->connect()V

    .line 403
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p4, 0xc8

    if-lt p1, p4, :cond_5

    const/16 p4, 0x12c

    if-lt p1, p4, :cond_0

    goto/16 :goto_1

    .line 408
    :cond_0
    new-instance p1, Ljava/io/BufferedInputStream;

    iget-object p4, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p4

    invoke-direct {p1, p4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 409
    iget-object p4, p0, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p4}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result p4

    .line 412
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-array v1, v1, [B

    .line 417
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lio/rong/imlib/filetransfer/Request;->fileName:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 418
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 419
    :cond_1
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_4

    .line 420
    invoke-virtual {v0, v1, p2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v2, v6

    add-int/2addr v4, v6

    const-wide/16 v6, 0x64

    int-to-long v8, v2

    mul-long v8, v8, v6

    int-to-long v6, p4

    .line 423
    div-long/2addr v8, v6

    long-to-int v6, v8

    if-ge v5, v6, :cond_2

    .line 426
    iget-object v5, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v5, v6}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    move v5, v6

    .line 428
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v6

    if-nez v6, :cond_3

    const/high16 v6, 0x100000

    if-le v4, v6, :cond_1

    .line 436
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    invoke-virtual {v3, v4, p2, v6}, Ljava/io/FileOutputStream;->write([BII)V

    .line 437
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    const/4 v4, 0x0

    goto :goto_0

    .line 429
    :cond_3
    sget-object p1, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    const-string p2, "sendRequest terminated."

    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iput-boolean p3, p0, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    .line 431
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-interface {p1, p2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onCanceled(Ljava/lang/Object;)V

    .line 432
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    throw p1

    .line 442
    :cond_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p3

    invoke-virtual {v3, p1, p2, p3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 443
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 444
    iget-object p1, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->fileName:Ljava/lang/String;

    invoke-interface {p1, p2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onComplete(Ljava/lang/String;)V

    goto :goto_2

    .line 405
    :cond_5
    :goto_1
    iget-object p2, p0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 p3, 0x7532

    invoke-interface {p2, p3}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V

    .line 406
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "download request response code is "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "fileTransfer"

    invoke-static {p2, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private sendRequestSupportResumeTransfer(Ljava/io/RandomAccessFile;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 209
    invoke-direct {p0}, Lio/rong/imlib/filetransfer/Request;->getLength()V

    .line 210
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/filetransfer/FileTransferClient;->getDownloadEachSliceLength()I

    move-result v0

    .line 211
    iget-object v1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v1}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v3, v1

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    .line 212
    iget-object v5, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_0

    .line 213
    invoke-direct {p0, v1, v2, p1}, Lio/rong/imlib/filetransfer/Request;->downloadInOnceSlice(JLjava/io/RandomAccessFile;)V

    goto :goto_0

    .line 215
    :cond_0
    invoke-direct {p0, v1, v2, v0, p1}, Lio/rong/imlib/filetransfer/Request;->downloadInMultiSlice(JILjava/io/RandomAccessFile;)V

    :goto_0
    return-void
.end method

.method private setFileInfo(Lio/rong/imlib/model/FileInfo;)V
    .locals 3

    .line 501
    :try_start_0
    iput-object p1, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    const/4 p1, 0x0

    .line 503
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->pausedPath:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/common/FileUtils;->getStringFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 504
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 505
    invoke-direct {p0, v0}, Lio/rong/imlib/filetransfer/Request;->getFileInfoFromJsonString(Ljava/lang/String;)Lio/rong/imlib/model/FileInfo;

    move-result-object p1

    :cond_0
    if-eqz p1, :cond_1

    .line 508
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->getFinished()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/model/FileInfo;->setFinished(J)V

    .line 509
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->isDownLoading()Z

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/FileInfo;->setDownLoading(Z)V

    .line 510
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->getLength()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/model/FileInfo;->setLength(J)V

    .line 511
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/FileInfo;->setFileName(Ljava/lang/String;)V

    .line 512
    iget-object v0, p0, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {p1}, Lio/rong/imlib/model/FileInfo;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/FileInfo;->setUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 515
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract getBoundary()Ljava/lang/String;
.end method

.method public abstract getContentLength()J
.end method

.method public abstract getContentType()Ljava/lang/String;
.end method

.method public abstract getFormData()Ljava/lang/String;
.end method

.method public abstract getMimeType()Lio/rong/imlib/filetransfer/FtConst$MimeType;
.end method

.method public abstract getUploadedUrl(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public sendRequest()V
    .locals 16

    move-object/from16 v1, p0

    const/16 v2, 0x7532

    const/4 v3, 0x0

    .line 90
    :try_start_0
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    const-string v5, "POST"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 91
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->serverIp:Ljava/lang/String;

    invoke-direct {v1, v0}, Lio/rong/imlib/filetransfer/Request;->createConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    .line 92
    new-instance v5, Ljava/io/FileInputStream;

    new-instance v0, Ljava/io/File;

    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 93
    :try_start_1
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 94
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 95
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, v6}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 96
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    iget-object v7, v1, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 97
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const-string v7, "Connection"

    const-string v8, "close"

    invoke-virtual {v0, v7, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const-string v7, "Charset"

    const-string v8, "UTF-8"

    invoke-virtual {v0, v7, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const-string v7, "Content-Type"

    invoke-virtual/range {p0 .. p0}, Lio/rong/imlib/filetransfer/Request;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\r\n--"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lio/rong/imlib/filetransfer/Request;->getBoundary()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "--"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-virtual/range {p0 .. p0}, Lio/rong/imlib/filetransfer/Request;->getFormData()Ljava/lang/String;

    move-result-object v7

    .line 102
    invoke-virtual {v5}, Ljava/io/FileInputStream;->available()I

    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-gez v8, :cond_0

    .line 104
    :try_start_2
    iget-object v9, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 v10, 0x791a

    invoke-interface {v9, v10}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v6, v5

    goto/16 :goto_5

    .line 106
    :cond_0
    :goto_0
    :try_start_3
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v9, v8

    .line 107
    iget-object v8, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    const-string v10, "Content-Length"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v8, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 109
    iget-object v8, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    .line 111
    new-instance v8, Ljava/io/DataOutputStream;

    iget-object v10, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10

    invoke-direct {v8, v10}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 112
    :try_start_4
    invoke-virtual {v8, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    .line 115
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    .line 117
    iget-object v11, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v11, v6}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    const/16 v11, 0x400

    new-array v12, v11, [B

    const/4 v13, 0x1

    .line 121
    :goto_1
    invoke-virtual {v5, v12}, Ljava/io/FileInputStream;->read([B)I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_4

    .line 122
    invoke-virtual {v8, v12, v3, v14}, Ljava/io/DataOutputStream;->write([BII)V

    add-int/2addr v10, v14

    add-int/2addr v7, v14

    const-wide/16 v14, 0x64

    int-to-long v3, v10

    mul-long v3, v3, v14

    int-to-long v14, v9

    .line 125
    div-long/2addr v3, v14

    long-to-int v4, v3

    if-le v4, v13, :cond_1

    .line 128
    iget-object v3, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v3, v4}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    move v13, v4

    :cond_1
    const/high16 v3, 0x200000

    if-le v7, v3, :cond_2

    .line 131
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->flush()V

    const/4 v7, 0x0

    .line 134
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v3

    if-nez v3, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    .line 135
    :cond_3
    sget-object v0, Lio/rong/imlib/filetransfer/Request;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendRequest post terminated.tag:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iput-boolean v6, v1, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    .line 137
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    iget-object v3, v1, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    invoke-interface {v0, v3}, Lio/rong/imlib/filetransfer/RequestCallBack;->onCanceled(Ljava/lang/Object;)V

    .line 138
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    .line 141
    :cond_4
    invoke-virtual {v8, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 142
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    const/16 v3, 0x64

    invoke-interface {v0, v3}, Lio/rong/imlib/filetransfer/RequestCallBack;->onProgress(I)V

    .line 144
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 145
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->flush()V

    .line 147
    new-instance v4, Ljava/io/BufferedInputStream;

    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 148
    :try_start_5
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3, v11}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 150
    :goto_2
    :try_start_6
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    if-eq v0, v15, :cond_5

    .line 151
    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_2

    .line 153
    :cond_5
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v6, 0xc8

    if-lt v0, v6, :cond_7

    const/16 v6, 0x12c

    if-lt v0, v6, :cond_6

    goto :goto_3

    .line 157
    :cond_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imlib/filetransfer/Request;->getUploadedUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 158
    iget-object v6, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v6, v0}, Lio/rong/imlib/filetransfer/RequestCallBack;->onComplete(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 155
    :cond_7
    :goto_3
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v0, v2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto/16 :goto_14

    :catch_1
    move-exception v0

    move-object v6, v5

    move-object v5, v3

    const/4 v3, 0x0

    goto/16 :goto_f

    :catchall_1
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    goto/16 :goto_14

    :catch_2
    move-exception v0

    move-object v6, v5

    const/4 v3, 0x0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_14

    :catch_3
    move-exception v0

    move-object v6, v5

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_4
    const/4 v5, 0x0

    goto/16 :goto_f

    :catchall_3
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_c

    :catch_4
    move-exception v0

    move-object v6, v5

    const/4 v3, 0x0

    :goto_5
    const/4 v4, 0x0

    const/4 v5, 0x0

    goto/16 :goto_e

    .line 160
    :cond_8
    :try_start_7
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    const-string v3, "GET"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 161
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/imlib/filetransfer/FileTransferClient;->checkSupportResumeTransfer(Ljava/lang/String;)Z

    move-result v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-nez v3, :cond_9

    const/4 v4, 0x0

    .line 163
    :try_start_8
    invoke-direct {v1, v4, v4, v4, v4}, Lio/rong/imlib/filetransfer/Request;->sendRequestNotSupportResumeTransfer(Ljava/io/BufferedInputStream;Ljava/io/ByteArrayOutputStream;Ljava/io/DataOutputStream;Ljava/io/FileInputStream;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object v2, v0

    move-object v3, v4

    move-object v5, v3

    move-object v8, v5

    goto/16 :goto_14

    :catch_5
    move-exception v0

    move-object v5, v4

    move-object v6, v5

    move-object v8, v6

    goto :goto_f

    :cond_9
    const/4 v4, 0x0

    .line 165
    :try_start_9
    invoke-direct {v1, v4}, Lio/rong/imlib/filetransfer/Request;->sendRequestSupportResumeTransfer(Ljava/io/RandomAccessFile;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_6

    :catch_6
    move-exception v0

    goto :goto_d

    :cond_a
    :goto_6
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    :goto_7
    if-eqz v3, :cond_b

    .line 179
    :try_start_a
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    goto :goto_8

    :catch_7
    move-exception v0

    goto :goto_9

    :cond_b
    :goto_8
    if-eqz v4, :cond_c

    .line 182
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    :cond_c
    if-eqz v8, :cond_d

    .line 185
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->close()V

    :cond_d
    if-eqz v5, :cond_e

    .line 188
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7

    goto :goto_a

    .line 191
    :goto_9
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 193
    :cond_e
    :goto_a
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_14

    .line 194
    :goto_b
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v2, 0x0

    .line 195
    iput-object v2, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    goto :goto_13

    :catchall_5
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    const/4 v8, 0x0

    goto :goto_14

    :catch_8
    move-exception v0

    const/4 v3, 0x0

    :goto_d
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_e
    const/4 v8, 0x0

    .line 169
    :goto_f
    :try_start_b
    iget-boolean v7, v1, Lio/rong/imlib/filetransfer/Request;->terminated:Z

    if-nez v7, :cond_f

    .line 170
    iget-object v7, v1, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    invoke-interface {v7, v2}, Lio/rong/imlib/filetransfer/RequestCallBack;->onError(I)V

    if-eqz v3, :cond_f

    .line 172
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imlib/filetransfer/Request;->info:Lio/rong/imlib/model/FileInfo;

    invoke-virtual {v3}, Lio/rong/imlib/model/FileInfo;->getMessageId()I

    move-result v3

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lio/rong/imlib/filetransfer/FileTransferClient;->addToFileDownloadMap(IZ)V

    .line 175
    :cond_f
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    if-eqz v5, :cond_10

    .line 179
    :try_start_c
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V

    goto :goto_10

    :catch_9
    move-exception v0

    goto :goto_11

    :cond_10
    :goto_10
    if-eqz v4, :cond_11

    .line 182
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    :cond_11
    if-eqz v8, :cond_12

    .line 185
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->close()V

    :cond_12
    if-eqz v6, :cond_13

    .line 188
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_9

    goto :goto_12

    .line 191
    :goto_11
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 193
    :cond_13
    :goto_12
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_14

    goto :goto_b

    :cond_14
    :goto_13
    return-void

    :catchall_6
    move-exception v0

    move-object v2, v0

    move-object v3, v5

    move-object v5, v6

    :goto_14
    if-eqz v3, :cond_15

    .line 179
    :try_start_d
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    goto :goto_15

    :catch_a
    move-exception v0

    goto :goto_16

    :cond_15
    :goto_15
    if-eqz v4, :cond_16

    .line 182
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    :cond_16
    if-eqz v8, :cond_17

    .line 185
    invoke-virtual {v8}, Ljava/io/DataOutputStream;->close()V

    :cond_17
    if-eqz v5, :cond_18

    .line 188
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_a

    goto :goto_17

    .line 191
    :goto_16
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 193
    :cond_18
    :goto_17
    iget-object v0, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_19

    .line 194
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v3, 0x0

    .line 195
    iput-object v3, v1, Lio/rong/imlib/filetransfer/Request;->conn:Ljava/net/HttpURLConnection;

    .line 204
    :cond_19
    throw v2
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    return-void
.end method
