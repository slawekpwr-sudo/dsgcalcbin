.class public Lcom/yanhua/femv2/support/UpdateDownloadResInfo;
.super Lcom/yanhua/femv2/support/UpdateInfo;
.source "UpdateDownloadResInfo.java"


# static fields
.field public static final STATUS_COMPLETED:I = 0x0

.field public static final STATUS_ERROR:I = 0x2

.field public static final STATUS_LOADING:I = 0x1

.field public static final STATUS_SINGLE_END:I = 0xb

.field public static final STATUS_SINGLE_ERR:I = 0xc

.field public static final STATUS_SINGLE_START:I = 0xa

.field public static final STATUS_UNZIP_ERR:I = 0x15

.field public static final STATUS_UNZIP_OK:I = 0x14


# instance fields
.field private loadedSize:J

.field private loadingFile:Ljava/lang/String;

.field private loadingFileIndex:I

.field private loadingFileLoadedSize:J

.field private loadingFileTotalSize:J

.field private loadingPercent:I

.field private message:Ljava/lang/String;

.field private status:I

.field private totalFileCount:I

.field private totalPercent:I

.field private totalSize:J


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x11

    .line 41
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    .line 42
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->init()V

    return-void
.end method


# virtual methods
.method public getLoadedSize()J
    .locals 2

    .line 95
    iget-wide v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadedSize:J

    return-wide v0
.end method

.method public getLoadingFile()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFile:Ljava/lang/String;

    return-object v0
.end method

.method public getLoadingFileIndex()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileIndex:I

    return v0
.end method

.method public getLoadingFileLoadedSize()J
    .locals 2

    .line 123
    iget-wide v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileLoadedSize:J

    return-wide v0
.end method

.method public getLoadingFileTotalSize()J
    .locals 2

    .line 115
    iget-wide v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileTotalSize:J

    return-wide v0
.end method

.method public getLoadingPercent()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingPercent:I

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->status:I

    return v0
.end method

.method public getTotalFileCount()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalFileCount:I

    return v0
.end method

.method public getTotalPercent()I
    .locals 1

    .line 71
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalPercent:I

    return v0
.end method

.method public getTotalSize()J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalSize:J

    return-wide v0
.end method

.method public init()V
    .locals 3

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalFileCount:I

    iput v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileIndex:I

    const-wide/16 v1, 0x0

    .line 47
    iput-wide v1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalSize:J

    iput-wide v1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadedSize:J

    .line 48
    iput-wide v1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileLoadedSize:J

    iput-wide v1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileTotalSize:J

    const/4 v1, -0x1

    .line 49
    iput v1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->status:I

    .line 50
    iput v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalPercent:I

    iput v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingPercent:I

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->message:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFile:Ljava/lang/String;

    return-void
.end method

.method public setLoadedSize(I)V
    .locals 2

    int-to-long v0, p1

    .line 99
    iput-wide v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadedSize:J

    return-void
.end method

.method public setLoadedSize(J)V
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadedSize:J

    return-void
.end method

.method public setLoadingFile(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFile:Ljava/lang/String;

    return-void
.end method

.method public setLoadingFileIndex(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileIndex:I

    return-void
.end method

.method public setLoadingFileLoadedSize(J)V
    .locals 0

    .line 127
    iput-wide p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileLoadedSize:J

    return-void
.end method

.method public setLoadingFileTotalSize(J)V
    .locals 0

    .line 119
    iput-wide p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingFileTotalSize:J

    return-void
.end method

.method public setLoadingPercent(I)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->loadingPercent:I

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->message:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 135
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->status:I

    return-void
.end method

.method public setTotalFileCount(I)V
    .locals 0

    .line 91
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalFileCount:I

    return-void
.end method

.method public setTotalPercent(I)V
    .locals 0

    .line 75
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalPercent:I

    return-void
.end method

.method public setTotalSize(J)V
    .locals 0

    .line 59
    iput-wide p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->totalSize:J

    return-void
.end method
