.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;
.super Ljava/lang/Object;
.source "BeanPluginSearchFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Req"
.end annotation


# instance fields
.field public fileName:Ljava/lang/String;

.field public fileSize:J

.field public fileType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileName:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileType:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileSize:J

    return-void
.end method
