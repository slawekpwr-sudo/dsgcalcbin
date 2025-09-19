.class public Lio/rong/imlib/filetransfer/FileTransferClient;
.super Ljava/lang/Object;
.source "FileTransferClient.java"


# static fields
.field private static sInstance:Lio/rong/imlib/filetransfer/FileTransferClient;


# instance fields
.field private configuration:Lio/rong/imlib/filetransfer/Configuration;

.field private dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

.field private downloadMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mediaPath:Ljava/lang/String;

.field private serviceType:Lio/rong/imlib/filetransfer/FtConst$ServiceType;


# direct methods
.method private constructor <init>(Lio/rong/imlib/filetransfer/Configuration;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    sget-object v0, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->QI_NIU:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    iput-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->serviceType:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    .line 25
    iput-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->configuration:Lio/rong/imlib/filetransfer/Configuration;

    .line 26
    new-instance p1, Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-direct {p1}, Lio/rong/imlib/filetransfer/CallDispatcher;-><init>()V

    iput-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    return-void
.end method

.method public static checkSupportResumeTransfer(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 130
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v0, "GET"

    .line 132
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v0, "Range"

    const-string v1, "bytes=0-1"

    .line 133
    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_0

    .line 139
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    const/4 p0, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_0
    move-exception p0

    move-object v2, v0

    move-object v0, p0

    move-object p0, v2

    goto :goto_2

    :catch_1
    move-exception p0

    move-object v2, v0

    move-object v0, p0

    move-object p0, v2

    .line 135
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 139
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0

    :catchall_1
    move-exception v0

    :goto_2
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 140
    :cond_2
    throw v0
.end method

.method public static getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;
    .locals 1

    .line 49
    sget-object v0, Lio/rong/imlib/filetransfer/FileTransferClient;->sInstance:Lio/rong/imlib/filetransfer/FileTransferClient;

    return-object v0
.end method

.method public static init(Lio/rong/imlib/filetransfer/Configuration;)V
    .locals 1

    .line 30
    sget-object v0, Lio/rong/imlib/filetransfer/FileTransferClient;->sInstance:Lio/rong/imlib/filetransfer/FileTransferClient;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Lio/rong/imlib/filetransfer/FileTransferClient;

    invoke-direct {v0, p0}, Lio/rong/imlib/filetransfer/FileTransferClient;-><init>(Lio/rong/imlib/filetransfer/Configuration;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FileTransferClient;->sInstance:Lio/rong/imlib/filetransfer/FileTransferClient;

    :cond_0
    return-void
.end method


# virtual methods
.method public addToFileDownloadMap(IZ)V
    .locals 1

    .line 162
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lio/rong/common/FileUtils;->getTempFileMD5(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    .line 163
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public cancel(ILio/rong/imlib/filetransfer/CancelCallback;)V
    .locals 1

    if-lez p1, :cond_0

    .line 95
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/filetransfer/CallDispatcher;->cancel(Ljava/lang/Object;Lio/rong/imlib/filetransfer/CancelCallback;)V

    :cond_0
    return-void
.end method

.method public cancelAll()V
    .locals 1

    .line 106
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-virtual {v0}, Lio/rong/imlib/filetransfer/CallDispatcher;->cancelAll()V

    .line 107
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 108
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_0
    return-void
.end method

.method public download(ILjava/lang/String;Lio/rong/imlib/filetransfer/RequestOption;)V
    .locals 5

    .line 73
    new-instance v0, Lio/rong/imlib/model/FileInfo;

    const-string v1, ""

    invoke-direct {v0, v1, p2}, Lio/rong/imlib/model/FileInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/FileInfo;->setFileName(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 75
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/FileInfo;->setStop(Z)V

    .line 76
    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getMessageId()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/FileInfo;->setMessageId(I)V

    .line 77
    iget-object v1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lio/rong/common/FileUtils;->getTempFilePath(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 78
    iget-object v2, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->serviceType:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    sget-object v3, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->QI_NIU:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    if-ne v2, v3, :cond_0

    .line 79
    new-instance v2, Lio/rong/imlib/filetransfer/QiniuRequest;

    iget-object v3, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->configuration:Lio/rong/imlib/filetransfer/Configuration;

    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4, v1}, Lio/rong/imlib/filetransfer/QiniuRequest;-><init>(Lio/rong/imlib/model/FileInfo;Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;Ljava/lang/String;)V

    goto :goto_0

    .line 81
    :cond_0
    new-instance v2, Lio/rong/imlib/filetransfer/PrivateRequest;

    iget-object v3, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->configuration:Lio/rong/imlib/filetransfer/Configuration;

    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4, v1}, Lio/rong/imlib/filetransfer/PrivateRequest;-><init>(Lio/rong/imlib/model/FileInfo;Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;Ljava/lang/String;)V

    .line 83
    :goto_0
    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getMimeType()Lio/rong/imlib/filetransfer/FtConst$MimeType;

    move-result-object v0

    iput-object v0, v2, Lio/rong/imlib/filetransfer/Request;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const-string v0, "GET"

    .line 84
    iput-object v0, v2, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    .line 85
    iput-object p2, v2, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    .line 86
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v2, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    .line 87
    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getFileName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lio/rong/imlib/filetransfer/Request;->fileName:Ljava/lang/String;

    .line 88
    invoke-virtual {p3}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object p1

    iput-object p1, v2, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    .line 89
    iget-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-static {p1, v2}, Lio/rong/imlib/filetransfer/Call;->create(Lio/rong/imlib/filetransfer/CallDispatcher;Lio/rong/imlib/filetransfer/Request;)Lio/rong/imlib/filetransfer/Call;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Lio/rong/imlib/filetransfer/Call;->enqueue()V

    return-void
.end method

.method public getDownloadEachSliceLength()I
    .locals 4

    .line 148
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 149
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 150
    iget-object v1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    .line 151
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rc_resume_file_transfer_size_each_slice"

    const-string v3, "integer"

    .line 150
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDownloadingFromMap(Landroid/content/Context;I)Z
    .locals 0

    .line 186
    invoke-static {p1, p2}, Lio/rong/common/FileUtils;->getTempFileMD5(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    .line 187
    iget-object p2, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 188
    iget-object p2, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getMediaPath()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mediaPath:Ljava/lang/String;

    return-object v0
.end method

.method public pause(ILio/rong/imlib/filetransfer/PauseCallback;)V
    .locals 1

    if-lez p1, :cond_0

    .line 101
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/filetransfer/CallDispatcher;->pause(Ljava/lang/Object;Lio/rong/imlib/filetransfer/PauseCallback;)V

    :cond_0
    return-void
.end method

.method public removeFromFileDownloadMap(I)V
    .locals 1

    .line 172
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lio/rong/common/FileUtils;->getTempFileMD5(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    .line 173
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->downloadMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 174
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setMediaPath(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->mediaPath:Ljava/lang/String;

    return-void
.end method

.method public setServiceType(Lio/rong/imlib/filetransfer/FtConst$ServiceType;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->serviceType:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    return-void
.end method

.method public upload(ILjava/lang/String;Ljava/lang/String;Lio/rong/imlib/filetransfer/RequestOption;)V
    .locals 3

    .line 54
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->serviceType:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->QI_NIU:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    if-ne v0, v1, :cond_0

    .line 55
    new-instance v0, Lio/rong/imlib/filetransfer/QiniuRequest;

    iget-object v1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->configuration:Lio/rong/imlib/filetransfer/Configuration;

    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/rong/imlib/filetransfer/QiniuRequest;-><init>(Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;)V

    goto :goto_0

    .line 57
    :cond_0
    new-instance v0, Lio/rong/imlib/filetransfer/PrivateRequest;

    iget-object v1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->configuration:Lio/rong/imlib/filetransfer/Configuration;

    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/rong/imlib/filetransfer/PrivateRequest;-><init>(Lio/rong/imlib/filetransfer/Configuration;Lio/rong/imlib/filetransfer/RequestCallBack;)V

    .line 59
    :goto_0
    iput-object p3, v0, Lio/rong/imlib/filetransfer/Request;->token:Ljava/lang/String;

    .line 60
    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getMimeType()Lio/rong/imlib/filetransfer/FtConst$MimeType;

    move-result-object p3

    iput-object p3, v0, Lio/rong/imlib/filetransfer/Request;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const-string p3, "POST"

    .line 61
    iput-object p3, v0, Lio/rong/imlib/filetransfer/Request;->method:Ljava/lang/String;

    .line 62
    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getServerIp()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lio/rong/imlib/filetransfer/Request;->serverIp:Ljava/lang/String;

    .line 63
    iput-object p2, v0, Lio/rong/imlib/filetransfer/Request;->url:Ljava/lang/String;

    .line 64
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lio/rong/imlib/filetransfer/Request;->tag:Ljava/lang/Object;

    .line 65
    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getFileName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lio/rong/imlib/filetransfer/Request;->fileName:Ljava/lang/String;

    .line 66
    invoke-virtual {p4}, Lio/rong/imlib/filetransfer/RequestOption;->getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;

    move-result-object p1

    iput-object p1, v0, Lio/rong/imlib/filetransfer/Request;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    .line 67
    iget-object p1, p0, Lio/rong/imlib/filetransfer/FileTransferClient;->dispatcher:Lio/rong/imlib/filetransfer/CallDispatcher;

    invoke-static {p1, v0}, Lio/rong/imlib/filetransfer/Call;->create(Lio/rong/imlib/filetransfer/CallDispatcher;Lio/rong/imlib/filetransfer/Request;)Lio/rong/imlib/filetransfer/Call;

    move-result-object p1

    .line 68
    invoke-virtual {p1}, Lio/rong/imlib/filetransfer/Call;->enqueue()V

    return-void
.end method
