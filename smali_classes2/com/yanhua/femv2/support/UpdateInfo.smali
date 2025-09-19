.class public Lcom/yanhua/femv2/support/UpdateInfo;
.super Ljava/lang/Object;
.source "UpdateInfo.java"


# static fields
.field public static final RESULT_ERROR:I = -0x1

.field public static final RESULT_ERROR_APK_VER:I = -0x2

.field public static final RESULT_OK:I = 0x0

.field public static final UPDATE_TYPE_APK_CHECK:I = 0x0

.field public static final UPDATE_TYPE_APK_LOAD:I = 0x10

.field public static final UPDATE_TYPE_RES_CHECK:I = 0x1

.field public static final UPDATE_TYPE_RES_LOAD:I = 0x11

.field public static final VERSION_ERR:Ljava/lang/String; = "needUpdateApp"


# instance fields
.field protected errorMessage:Ljava/lang/String;

.field protected errorNumber:I

.field mainVersion:Ljava/lang/String;

.field resVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field totalFiles:I

.field protected updateType:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->updateType:I

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorNumber:I

    const-string p1, ""

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorMessage:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getErrorMessage()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorNumber()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorNumber:I

    return v0
.end method

.method public getUpdateType()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/yanhua/femv2/support/UpdateInfo;->updateType:I

    return v0
.end method

.method public setErrorMessage(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public setErrorNumber(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->errorNumber:I

    return-void
.end method

.method public setUpdateType(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/yanhua/femv2/support/UpdateInfo;->updateType:I

    return-void
.end method
