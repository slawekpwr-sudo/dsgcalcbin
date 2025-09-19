.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;
.super Ljava/lang/Object;
.source "BeanPluginSearchFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileInfo"
.end annotation


# instance fields
.field public filePath:Ljava/lang/String;

.field public fileSize:J

.field public lastModifyTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 28
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->filePath:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 29
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->fileSize:J

    .line 30
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->lastModifyTime:J

    return-void
.end method
