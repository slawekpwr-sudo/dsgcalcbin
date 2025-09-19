.class public Lio/rong/imlib/model/FileInfo;
.super Ljava/lang/Object;
.source "FileInfo.java"


# instance fields
.field private fileName:Ljava/lang/String;

.field private finished:J

.field private isDownLoading:Z

.field private isStop:Z

.field private length:J

.field private messageId:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isStop:Z

    .line 13
    iput-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isDownLoading:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isStop:Z

    .line 13
    iput-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isDownLoading:Z

    .line 19
    iput-object p1, p0, Lio/rong/imlib/model/FileInfo;->fileName:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lio/rong/imlib/model/FileInfo;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lio/rong/imlib/model/FileInfo;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getFinished()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lio/rong/imlib/model/FileInfo;->finished:J

    return-wide v0
.end method

.method public getLength()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lio/rong/imlib/model/FileInfo;->length:J

    return-wide v0
.end method

.method public getMessageId()I
    .locals 1

    .line 76
    iget v0, p0, Lio/rong/imlib/model/FileInfo;->messageId:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lio/rong/imlib/model/FileInfo;->url:Ljava/lang/String;

    return-object v0
.end method

.method public isDownLoading()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isDownLoading:Z

    return v0
.end method

.method public isStop()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lio/rong/imlib/model/FileInfo;->isStop:Z

    return v0
.end method

.method public setDownLoading(Z)V
    .locals 0

    .line 68
    iput-boolean p1, p0, Lio/rong/imlib/model/FileInfo;->isDownLoading:Z

    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lio/rong/imlib/model/FileInfo;->fileName:Ljava/lang/String;

    return-void
.end method

.method public setFinished(J)V
    .locals 0

    .line 36
    iput-wide p1, p0, Lio/rong/imlib/model/FileInfo;->finished:J

    return-void
.end method

.method public setLength(J)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lio/rong/imlib/model/FileInfo;->length:J

    return-void
.end method

.method public setMessageId(I)V
    .locals 0

    .line 72
    iput p1, p0, Lio/rong/imlib/model/FileInfo;->messageId:I

    return-void
.end method

.method public setStop(Z)V
    .locals 0

    .line 60
    iput-boolean p1, p0, Lio/rong/imlib/model/FileInfo;->isStop:Z

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lio/rong/imlib/model/FileInfo;->url:Ljava/lang/String;

    return-void
.end method
