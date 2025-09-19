.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;
.super Ljava/lang/Object;
.source "BeanPluginSaveFileInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SaveFileInfo"
.end annotation


# instance fields
.field public filePath:Ljava/lang/String;

.field public fileSize:J

.field public fileType:Ljava/lang/String;

.field public index:I

.field public pathType:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->index:I

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->pathType:I

    const-string v0, ""

    .line 30
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->filePath:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->fileType:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->fileSize:J

    return-void
.end method
