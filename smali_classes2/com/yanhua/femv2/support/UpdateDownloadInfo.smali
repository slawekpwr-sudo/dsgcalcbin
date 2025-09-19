.class public Lcom/yanhua/femv2/support/UpdateDownloadInfo;
.super Lcom/yanhua/femv2/support/UpdateInfo;
.source "UpdateDownloadInfo.java"


# instance fields
.field protected isFinished:Z

.field protected percent:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    const/4 p1, 0x0

    .line 12
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->percent:I

    .line 13
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->isFinished:Z

    return-void
.end method


# virtual methods
.method public getPercent()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->percent:I

    return v0
.end method

.method public isFinished()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->isFinished:Z

    return v0
.end method

.method public setFinished(Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->isFinished:Z

    return-void
.end method

.method public setPercent(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadInfo;->percent:I

    return-void
.end method
