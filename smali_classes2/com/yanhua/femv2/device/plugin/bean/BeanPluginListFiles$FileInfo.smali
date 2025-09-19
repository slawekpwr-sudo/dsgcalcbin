.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;
.super Ljava/lang/Object;
.source "BeanPluginListFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileInfo"
.end annotation


# instance fields
.field public file:Ljava/lang/String;

.field public filesize:J

.field public isdir:I

.field public lastModified:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->file:Ljava/lang/String;

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->isdir:I

    const-wide/16 v0, 0x0

    .line 24
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->filesize:J

    .line 25
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->lastModified:J

    return-void
.end method
