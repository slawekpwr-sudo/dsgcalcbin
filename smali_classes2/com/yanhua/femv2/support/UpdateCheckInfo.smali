.class public Lcom/yanhua/femv2/support/UpdateCheckInfo;
.super Lcom/yanhua/femv2/support/UpdateInfo;
.source "UpdateCheckInfo.java"


# instance fields
.field protected isHaveNewVersion:Z


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateInfo;-><init>(I)V

    return-void
.end method


# virtual methods
.method public isHaveNewVersion()Z
    .locals 1

    .line 13
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/UpdateCheckInfo;->isHaveNewVersion:Z

    return v0
.end method

.method public setHaveNewVersion(Z)V
    .locals 0

    .line 17
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UpdateCheckInfo;->isHaveNewVersion:Z

    return-void
.end method
