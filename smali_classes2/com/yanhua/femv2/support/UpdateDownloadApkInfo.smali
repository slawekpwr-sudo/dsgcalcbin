.class public Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;
.super Lcom/yanhua/femv2/support/UpdateDownloadInfo;
.source "UpdateDownloadApkInfo.java"


# instance fields
.field private saveApkFilePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x10

    .line 10
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateDownloadInfo;-><init>(I)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateDownloadInfo;-><init>(I)V

    .line 18
    iput-object p2, p0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->saveApkFilePath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getSaveApkFilePath()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->saveApkFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public setSaveApkFilePath(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->saveApkFilePath:Ljava/lang/String;

    return-void
.end method
