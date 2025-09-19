.class public Lio/rong/imlib/filetransfer/RequestOption;
.super Ljava/lang/Object;
.source "RequestOption.java"


# instance fields
.field private end:I

.field private fileName:Ljava/lang/String;

.field private messageId:I

.field private mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field private requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

.field private serverIp:Ljava/lang/String;

.field private start:I


# direct methods
.method public constructor <init>(IILio/rong/imlib/filetransfer/FtConst$MimeType;Ljava/lang/String;Lio/rong/imlib/filetransfer/RequestCallBack;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lio/rong/imlib/filetransfer/RequestOption;->start:I

    .line 43
    iput p2, p0, Lio/rong/imlib/filetransfer/RequestOption;->end:I

    .line 44
    iput-object p3, p0, Lio/rong/imlib/filetransfer/RequestOption;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 45
    iput-object p4, p0, Lio/rong/imlib/filetransfer/RequestOption;->serverIp:Ljava/lang/String;

    .line 46
    iput-object p5, p0, Lio/rong/imlib/filetransfer/RequestOption;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lio/rong/imlib/filetransfer/FtConst$MimeType;ILio/rong/imlib/filetransfer/RequestCallBack;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lio/rong/imlib/filetransfer/RequestOption;->fileName:Ljava/lang/String;

    .line 29
    iput-object p2, p0, Lio/rong/imlib/filetransfer/RequestOption;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 30
    iput-object p4, p0, Lio/rong/imlib/filetransfer/RequestOption;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    .line 31
    iput p3, p0, Lio/rong/imlib/filetransfer/RequestOption;->messageId:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lio/rong/imlib/filetransfer/FtConst$MimeType;Lio/rong/imlib/filetransfer/RequestCallBack;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lio/rong/imlib/filetransfer/RequestOption;->fileName:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lio/rong/imlib/filetransfer/RequestOption;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 24
    iput-object p3, p0, Lio/rong/imlib/filetransfer/RequestOption;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lio/rong/imlib/filetransfer/FtConst$MimeType;Ljava/lang/String;Lio/rong/imlib/filetransfer/RequestCallBack;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lio/rong/imlib/filetransfer/RequestOption;->fileName:Ljava/lang/String;

    .line 36
    iput-object p2, p0, Lio/rong/imlib/filetransfer/RequestOption;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 37
    iput-object p3, p0, Lio/rong/imlib/filetransfer/RequestOption;->serverIp:Ljava/lang/String;

    .line 38
    iput-object p4, p0, Lio/rong/imlib/filetransfer/RequestOption;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-void
.end method


# virtual methods
.method public getEnd()I
    .locals 1

    .line 54
    iget v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->end:I

    return v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageId()I
    .locals 1

    .line 74
    iget v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->messageId:I

    return v0
.end method

.method public getMimeType()Lio/rong/imlib/filetransfer/FtConst$MimeType;
    .locals 1

    .line 58
    iget-object v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    return-object v0
.end method

.method public getRequestCallBack()Lio/rong/imlib/filetransfer/RequestCallBack;
    .locals 1

    .line 66
    iget-object v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->requestCallBack:Lio/rong/imlib/filetransfer/RequestCallBack;

    return-object v0
.end method

.method public getServerIp()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->serverIp:Ljava/lang/String;

    return-object v0
.end method

.method public getStart()I
    .locals 1

    .line 50
    iget v0, p0, Lio/rong/imlib/filetransfer/RequestOption;->start:I

    return v0
.end method
