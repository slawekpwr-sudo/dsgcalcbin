.class public Lcom/yanhua/femv2/support/UpdateCheckApkInfo;
.super Lcom/yanhua/femv2/support/UpdateInfo;
.source "UpdateCheckApkInfo.java"


# instance fields
.field private buildBuildVersion:I

.field private buildShortcutUrl:Ljava/lang/String;

.field private buildUpdateDescription:Ljava/lang/String;

.field private buildVersion:Ljava/lang/String;

.field private buildVersionNo:Ljava/lang/String;

.field private downloadUrl:Ljava/lang/String;

.field private haveNewVersion:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    const/4 p1, 0x0

    .line 19
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersion:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->downloadUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersion:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersionNo:Ljava/lang/String;

    .line 28
    iput p3, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildBuildVersion:I

    .line 29
    iput-object p4, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildUpdateDescription:Ljava/lang/String;

    .line 30
    iput-object p5, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildShortcutUrl:Ljava/lang/String;

    .line 31
    iput-object p6, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->downloadUrl:Ljava/lang/String;

    .line 32
    iput-boolean p7, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->haveNewVersion:Z

    return-void
.end method


# virtual methods
.method public getBuildBuildVersion()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildBuildVersion:I

    return v0
.end method

.method public getBuildShortcutUrl()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildShortcutUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getBuildUpdateDescription()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildUpdateDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getBuildVersion()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getBuildVersionNo()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersionNo:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadUrl()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public isHaveNewVersion()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->haveNewVersion:Z

    return v0
.end method

.method public setBuildBuildVersion(I)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildBuildVersion:I

    return-void
.end method

.method public setBuildShortcutUrl(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildShortcutUrl:Ljava/lang/String;

    return-void
.end method

.method public setBuildUpdateDescription(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildUpdateDescription:Ljava/lang/String;

    return-void
.end method

.method public setBuildVersion(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersion:Ljava/lang/String;

    return-void
.end method

.method public setBuildVersionNo(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersionNo:Ljava/lang/String;

    return-void
.end method

.method public setDownloadUrl(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->downloadUrl:Ljava/lang/String;

    return-void
.end method

.method public setHaveNewVersion(Z)V
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->haveNewVersion:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 103
    sget-object v0, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersion:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildVersionNo:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildBuildVersion:I

    .line 106
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildUpdateDescription:Ljava/lang/String;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->buildShortcutUrl:Ljava/lang/String;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->downloadUrl:Ljava/lang/String;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->haveNewVersion:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    const-string v2, "buildVersion:%s\nbuildVersionNo:%s\nbuildBuildVersion:%d\nbuildUpdateDescription:%s\nbuildShortcutUrl:%s\ndownloadUrl:%s\nhaveNewVersion:%s\n"

    .line 103
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
