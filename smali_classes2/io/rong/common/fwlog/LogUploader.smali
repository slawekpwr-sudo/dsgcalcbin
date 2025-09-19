.class Lio/rong/common/fwlog/LogUploader;
.super Ljava/lang/Object;
.source "LogUploader.java"


# static fields
.field private static final BOUNDARY:Ljava/lang/String; = "03297e90-eed0-4cec-b18b-92d2574b9331"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-static/range {p0 .. p6}, Lio/rong/common/fwlog/LogUploader;->uploadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static updateExistZipFile()V
    .locals 15

    const-string v0, "_"

    const/16 v1, 0x200

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 142
    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/common/fwlog/LogEntity;->getLogDir()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 143
    new-instance v5, Lio/rong/common/fwlog/LogUploader$2;

    invoke-direct {v5}, Lio/rong/common/fwlog/LogUploader$2;-><init>()V

    invoke-virtual {v4, v5}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v4

    .line 149
    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_1

    aget-object v7, v4, v6

    .line 150
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 151
    invoke-virtual {v8, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 152
    invoke-virtual {v8, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v10, v3

    const-string v11, "."

    invoke-virtual {v8, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v8, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 153
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 154
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v10

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v10

    invoke-virtual {v10}, Lio/rong/common/fwlog/LogEntity;->getOutDateTime()J

    move-result-wide v10

    cmp-long v14, v12, v10

    if-lez v14, :cond_0

    .line 155
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    const-string v10, "G-drop_log-E"

    const-string v11, "start|end|size"

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/Object;

    aput-object v9, v12, v2

    aput-object v8, v12, v3

    .line 157
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v12, v8

    .line 156
    invoke-static {v8, v1, v10, v11, v12}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    new-array v4, v3, [Ljava/lang/Object;

    .line 161
    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    const-string v2, "G-crash-E"

    const-string v5, "stacks"

    invoke-static {v3, v1, v2, v5, v4}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 162
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public static upload()V
    .locals 2

    .line 28
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    new-instance v1, Lio/rong/common/fwlog/LogUploader$1;

    invoke-direct {v1}, Lio/rong/common/fwlog/LogUploader$1;-><init>()V

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogEntity;->handleUploadCacheList(Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;)V

    .line 63
    invoke-static {}, Lio/rong/common/fwlog/LogUploader;->updateExistZipFile()V

    return-void
.end method

.method private static uploadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "FwLog"

    const-string v0, "uploadFile begin."

    .line 78
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    new-instance v4, Ljava/io/File;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/16 v7, 0x200

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 82
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v12

    invoke-virtual {v12}, Lio/rong/common/fwlog/LogEntity;->getUploadUrl()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v0, 0x3a98

    .line 84
    :try_start_1
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x1388

    .line 85
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 86
    invoke-virtual {v12, v10}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 87
    invoke-virtual {v12, v10}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 88
    invoke-virtual {v12, v9}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v0, "POST"

    .line 89
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v0, "RC-App-Key"

    move-object/from16 v11, p4

    .line 90
    invoke-virtual {v12, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RC-User-Token"

    goto :goto_0

    :cond_0
    const-string v0, "RC-User-ID"

    :goto_0
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1

    move-object/from16 v11, p6

    goto :goto_1

    :cond_1
    move-object/from16 v11, p5

    :goto_1
    invoke-virtual {v12, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RC-SDK-Version"

    move-object/from16 v11, p3

    .line 92
    invoke-virtual {v12, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RC-Platform"

    const-string v11, "Android"

    .line 93
    invoke-virtual {v12, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RC-Start-Time"

    .line 94
    invoke-virtual {v12, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RC-End-Time"

    .line 95
    invoke-virtual {v12, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Content-Type"

    const-string v11, "multipart/form-data; boundary=03297e90-eed0-4cec-b18b-92d2574b9331"

    .line 96
    invoke-virtual {v12, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11

    invoke-direct {v0, v11}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-string v11, "--03297e90-eed0-4cec-b18b-92d2574b9331\r\n"

    .line 100
    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const-string v11, "Content-Disposition: form-data; name=\"fileLog\"; filename=\"fileLog.gz\"\r\n"

    .line 101
    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const-string v11, "Content-Type: application/octet-stream\r\n\r\n"

    .line 102
    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 103
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v13, 0x400

    new-array v13, v13, [B

    .line 106
    :goto_2
    invoke-virtual {v11, v13}, Ljava/io/FileInputStream;->read([B)I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_2

    .line 107
    invoke-virtual {v0, v13, v9, v14}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_2

    :cond_2
    const-string v11, "\r\n--03297e90-eed0-4cec-b18b-92d2574b9331--\r\n"

    .line 109
    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 111
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 113
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 114
    new-instance v11, Ljava/io/BufferedReader;

    new-instance v13, Ljava/io/InputStreamReader;

    invoke-direct {v13, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v11, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    :goto_3
    invoke-virtual {v11}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 118
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 120
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "\"code\":0"

    .line 121
    invoke-virtual {v0, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 122
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "response = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "G-upload_log-S"

    const-string v11, "start|end|size"

    new-array v13, v5, [Ljava/lang/Object;

    aput-object v1, v13, v9

    aput-object v2, v13, v10

    .line 123
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    aput-object v14, v13, v8

    invoke-static {v6, v7, v0, v11, v13}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto :goto_4

    .line 126
    :cond_4
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    const-string v13, "G-upload_log-E"

    const-string v14, "code|body|start|end|size"

    const/4 v15, 0x5

    new-array v15, v15, [Ljava/lang/Object;

    .line 127
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v15, v9

    aput-object v0, v15, v10

    aput-object v1, v15, v8

    aput-object v2, v15, v5

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v15, v6

    invoke-static {v8, v7, v13, v14, v15}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_4
    if-eqz v12, :cond_5

    .line 134
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6

    :catchall_0
    move-exception v0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v11, v12

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v12, v11

    goto :goto_7

    :catch_1
    move-exception v0

    :goto_5
    :try_start_2
    const-string v12, "G-upload_log-F"

    const-string v13, "start|end|size|stacks"

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v1, v6, v9

    aput-object v2, v6, v10

    .line 130
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v6, v8

    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v5

    invoke-static {v10, v7, v12, v13, v6}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v11, :cond_5

    .line 134
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    :goto_6
    const-string v0, "uploadFile end."

    .line 137
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :goto_7
    if-eqz v12, :cond_6

    .line 134
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    throw v0
.end method
