.class Lio/rong/imlib/NativeClient$30;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/filetransfer/RequestCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->downloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

.field final synthetic val$finalRemoteUrl:Ljava/lang/String;

.field final synthetic val$message:Lio/rong/imlib/model/Message;

.field final synthetic val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field final synthetic val$start:Ljava/util/Date;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Ljava/util/Date;Lio/rong/imlib/filetransfer/FtConst$MimeType;Ljava/lang/String;Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 2440
    iput-object p1, p0, Lio/rong/imlib/NativeClient$30;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$30;->val$start:Ljava/util/Date;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$30;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    iput-object p4, p0, Lio/rong/imlib/NativeClient$30;->val$finalRemoteUrl:Ljava/lang/String;

    iput-object p5, p0, Lio/rong/imlib/NativeClient$30;->val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

    iput-object p6, p0, Lio/rong/imlib/NativeClient$30;->val$message:Lio/rong/imlib/model/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(Ljava/lang/Object;)V
    .locals 5

    .line 2475
    new-instance p1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p1, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 2476
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object p1, p0, Lio/rong/imlib/NativeClient$30;->val$start:Ljava/util/Date;

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 p1, 0x7

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 2477
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "download"

    aput-object v4, p1, v2

    iget-object v2, p0, Lio/rong/imlib/NativeClient$30;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2478
    invoke-virtual {v2}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, p1, v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, p1, v4

    const/4 v2, 0x3

    aput-object v3, p1, v2

    iget-object v2, p0, Lio/rong/imlib/NativeClient$30;->val$finalRemoteUrl:Ljava/lang/String;

    const/4 v4, 0x4

    aput-object v2, p1, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, p1, v1

    const/4 v0, 0x6

    aput-object v3, p1, v0

    const/16 v0, 0x100

    const-string v2, "L-media-S"

    const-string v3, "type|media_type|user_stop|size|url|duration|code"

    .line 2477
    invoke-static {v1, v0, v2, v3, p1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2479
    iget-object p1, p0, Lio/rong/imlib/NativeClient$30;->val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

    invoke-interface {p1}, Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;->onCanceled()V

    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
    .locals 8

    .line 2453
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 2454
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lio/rong/imlib/NativeClient$30;->val$start:Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 2455
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2456
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "download"

    aput-object v6, v4, v5

    .line 2457
    iget-object v6, p0, Lio/rong/imlib/NativeClient$30;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2458
    invoke-virtual {v6}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v4, v7

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v4, v7

    const-wide/16 v6, 0x400

    div-long/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v4, v3

    iget-object v2, p0, Lio/rong/imlib/NativeClient$30;->val$finalRemoteUrl:Ljava/lang/String;

    const/4 v3, 0x4

    aput-object v2, v4, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v4, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v4, v2

    const/16 v0, 0x100

    const-string v2, "L-media-S"

    const-string v3, "type|media_type|user_stop|size|url|duration|code"

    .line 2457
    invoke-static {v1, v0, v2, v3, v4}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "downloadMediaMessage onComplete url ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2460
    iget-object v0, p0, Lio/rong/imlib/NativeClient$30;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/MediaMessageContent;

    .line 2461
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/message/MediaMessageContent;->setLocalPath(Landroid/net/Uri;)V

    .line 2462
    iget-object p1, p0, Lio/rong/imlib/NativeClient$30;->val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$30;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p1, v1}, Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;->onSuccess(Ljava/lang/Object;)V

    .line 2463
    invoke-virtual {v0}, Lio/rong/message/MediaMessageContent;->encode()[B

    move-result-object p1

    .line 2464
    iget-object v0, p0, Lio/rong/imlib/NativeClient$30;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/NativeClient$30;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    const-string v2, ""

    invoke-virtual {v0, v1, p1, v2}, Lio/rong/imlib/NativeObject;->SetMessageContent(I[BLjava/lang/String;)Z

    return-void
.end method

.method public onError(I)V
    .locals 6

    .line 2443
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 2444
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lio/rong/imlib/NativeClient$30;->val$start:Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "download"

    aput-object v4, v2, v3

    .line 2445
    iget-object v4, p0, Lio/rong/imlib/NativeClient$30;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2446
    invoke-virtual {v4}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v2, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v2, v4

    iget-object v3, p0, Lio/rong/imlib/NativeClient$30;->val$finalRemoteUrl:Ljava/lang/String;

    const/4 v4, 0x4

    aput-object v3, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v2, v1

    const/16 v0, 0x100

    const-string v1, "L-media-S"

    const-string v3, "type|media_type|user_stop|size|url|duration|code"

    .line 2445
    invoke-static {v5, v0, v1, v3, v2}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "downloadMediaMessage onError code ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2448
    iget-object v0, p0, Lio/rong/imlib/NativeClient$30;->val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;->onError(I)V

    return-void
.end method

.method public onProgress(I)V
    .locals 2

    .line 2469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "download onProgress "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    iget-object v0, p0, Lio/rong/imlib/NativeClient$30;->val$callback:Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;->onProgress(I)V

    return-void
.end method
